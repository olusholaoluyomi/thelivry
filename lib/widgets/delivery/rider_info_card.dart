import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hugeicons/hugeicons.dart';
import 'package:iconsax_flutter/iconsax_flutter.dart';
import 'package:thelivry_mobile_app/generated/delivery/queries.gql.dart';
import 'package:thelivry_mobile_app/providers/chat.dart';
import 'package:thelivry_mobile_app/screens/chat/chat_inbox.dart';
import 'package:thelivry_mobile_app/utils/initials.dart';
import 'package:url_launcher/url_launcher.dart';

class RiderInfoCard extends ConsumerStatefulWidget {
  final bool showCall;
  final bool showMessage;
  final bool showDeliveries;
  final bool showRating;
  final String deliveriesNumOrRole;
  final double rating;
  final Query$GetDelivery$getDelivery delivery;

  const RiderInfoCard({
    super.key,
    this.showCall = true,
    this.showMessage = true,
    this.showDeliveries = true,
    this.showRating = true,
    this.deliveriesNumOrRole = "0 Deliveries",
    this.rating = 0.0,
    required this.delivery,
  });

  @override
  ConsumerState<RiderInfoCard> createState() => _RiderInfoCardState();
}

class _RiderInfoCardState extends ConsumerState<RiderInfoCard> {
  bool _isLoading = false;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFE5E6E5)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        spacing: 10,
        children: [
          CircleAvatar(
            radius: 20,
            backgroundColor: Color(0xFFF5F5F5),
            child: Text(
              '${initial(widget.delivery.acceptedOffer?.partner.firstName ?? '')}${initial(widget.delivery.acceptedOffer?.partner.lastName ?? '')}',
              style: Theme.of(context).textTheme.bodySmall,
            ),
          ),
          Expanded(
            child: Column(
              spacing: 4,
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Row(
                  spacing: 4,
                  children: [
                    Text(
                      "${widget.delivery.acceptedOffer?.partner.firstName} ${widget.delivery.acceptedOffer?.partner.lastName}",
                      style: TextStyle(
                        fontWeight: FontWeight.w500,
                        fontSize: 16,
                        height: 1.2,
                      ),
                    ),
                    const HugeIcon(
                      icon: HugeIcons.strokeRoundedScooter02,
                      size: 18,
                      color: Color(0xFF76BC76),
                    ),
                  ],
                ),
                Row(
                  children: [
                    if (widget.showDeliveries)
                      Text(
                        widget.deliveriesNumOrRole,
                        style: const TextStyle(
                          fontWeight: FontWeight.w400,
                          fontSize: 14,
                          height: 1.2,
                          letterSpacing: -0.001,
                          color: Colors.grey,
                        ),
                      ),
                    if (widget.showDeliveries && widget.showRating)
                      const SizedBox(
                          width: 8), // spacing between deliveries & rating
                    if (widget.showRating)
                      Row(
                        children: [
                          const Icon(Icons.star, color: Colors.amber, size: 16),
                          const SizedBox(width: 4),
                          Text(widget.rating.toStringAsFixed(1)),
                        ],
                      ),
                  ],
                ),
              ],
            ),
          ),
          Row(
            spacing: 12,
            children: [
              if (widget.showCall)
                Container(
                  width: 40,
                  height: 40,
                  decoration: const BoxDecoration(
                    color: Color(0xFFE7F9E7),
                    shape: BoxShape.circle,
                  ),
                  child: GestureDetector(
                    onTap: () async {
                      final Uri phoneLaunchUri = Uri(
                        scheme: 'tel',
                        path:
                            widget.delivery.acceptedOffer?.partner.phoneNumber,
                      );

                      if (!await launchUrl(phoneLaunchUri)) {
                        throw 'Could not launch phone app';
                      }
                    },
                    child: const Center(
                      child: Icon(
                        Iconsax.call,
                        color: Color(0xFF008000),
                        size: 20,
                        // icon: HugeIcons.strokeRoundedCall,
                      ),
                    ),
                  ),
                ),
              if (widget.showMessage)
                GestureDetector(
                  onTap: _isLoading
                      ? null
                      : () async {
                          setState(() => _isLoading = true);
                          final dm = await ref
                              .read(dmsProvider.notifier)
                              .ensureDm(widget.delivery.id,
                                  widget.delivery.acceptedOffer!.partner.id);
                          setState(() => _isLoading = false);

                          if (context.mounted) {
                            Navigator.of(context).push(MaterialPageRoute(
                              builder: (_) => ChatInboxScreen(dm: dm),
                            ));
                          }
                        },
                  child: Container(
                    width: 40,
                    height: 40,
                    decoration: const BoxDecoration(
                      color: Color(0xFFE7F9E7),
                      shape: BoxShape.circle,
                    ),
                    child: _isLoading
                        ? SizedBox(
                            width: 20,
                            height: 20,
                            child: CircularProgressIndicator(
                              strokeWidth: 2,
                              color: Colors.white,
                            ),
                          )
                        : Center(
                            child: Icon(
                              Iconsax.message,
                              color: Color(0xFF008000),
                              size: 20,
                            ),
                          ),
                  ),
                ),
            ],
          ),
        ],
      ),
    );
  }
}
