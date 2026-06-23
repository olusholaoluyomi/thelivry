import 'package:flutter/material.dart';
import 'package:hugeicons/hugeicons.dart';
import 'package:thelivry_mobile_app/generated/offer/subscriptions.gql.dart';
import 'package:thelivry_mobile_app/generated/schema.graphql.dart';
import 'package:thelivry_mobile_app/utils/currency_format.dart';
import 'package:thelivry_mobile_app/widgets/delivery/custom_action_button.dart';

class RiderCard extends StatelessWidget {
  final Subscription$OfferChangeByDelivery$offerChangeByDelivery$offer offer;
  final bool showActions;
  final bool newOffer;
  final Widget? actions;
  final VoidCallback? onAccept;
  final VoidCallback? onOffer;
  final VoidCallback? onReject;
  final VoidCallback? onPayment;
  final String? label;

  const RiderCard({
    super.key,
    this.showActions = true,
    this.actions,
    this.onAccept,
    this.onOffer,
    this.onReject,
    this.onPayment,
    this.label,
    this.newOffer = false,
    required this.offer,
  });

  static String _initial(String v) {
    final trimmed = v.trim();
    if (trimmed.isEmpty) return '';
    return trimmed.substring(0, 1).toUpperCase();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFE5E6E5)),
      ),
      child: Column(
        spacing: 10,
        children: [
          Row(
            spacing: 12,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              CircleAvatar(
                radius: 24,
                backgroundColor: Color(0xFFF5F5F5),
                child: Text(
                  '${_initial(offer.partner.firstName)}${_initial(offer.partner.lastName)}',
                  style: Theme.of(context).textTheme.bodySmall,
                ),
              ),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  spacing: 6,
                  children: [
                    Row(
                      spacing: 6,
                      children: [
                        Text(
                          '${offer.partner.firstName} ${offer.partner.lastName}',
                          style: TextStyle(
                            fontWeight: FontWeight.w600,
                            fontSize: 16,
                            color: Color(0xFF1A1A1A),
                          ),
                        ),
                        HugeIcon(
                          icon: HugeIcons.strokeRoundedScooter02,
                          color: Color(0xFF76BC76),
                          size: 18,
                        ),
                      ],
                    ),
                    Row(
                      spacing: 6,
                      children: [
                        Text(
                          '10 Deliveries sent',
                          style: TextStyle(
                            color: Color(0xFF7D827D),
                          ),
                        ),
                        Icon(
                          Icons.star,
                          color: Color(0xFFFDC500),
                          size: 16,
                        ),
                        Text(
                          '4.2',
                          style: TextStyle(color: Color(0xFF7D827D)),
                        )
                      ],
                    )
                  ],
                ),
              ),
              Column(
                spacing: 4,
                children: [
                  if (newOffer)
                    Container(
                      padding: const EdgeInsets.symmetric(
                        vertical: 4,
                        horizontal: 8,
                      ),
                      decoration: BoxDecoration(
                        color: Color(0x0FFF3B30),
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: Text(
                        "New Offer",
                        style: TextStyle(
                          color: Color(0xFFFF3B30),
                          fontWeight: FontWeight.w500,
                          fontSize: 12,
                        ),
                      ),
                    ),
                  Text(
                    formatAmount(offer.amount),
                    style: Theme.of(context).textTheme.titleSmall?.copyWith(
                          fontWeight: FontWeight.w500,
                          color: const Color(0xFF1A1A1A),
                        ),
                  ),
                ],
              )
            ],
          ),
          if (showActions)
            actions ??
                Column(
                  spacing: 8,
                  children: [
                    if (offer.partnerStatus == Enum$OfferStatus.Accepted &&
                        offer.userStatus == Enum$OfferStatus.Pending)
                      Row(
                        spacing: 8,
                        children: [
                          // if (offer.partnerStatus !=
                          //         Enum$OfferStatus.Accepted ||
                          //     offer.userStatus != Enum$OfferStatus.Accepted)
                          Expanded(
                            child: CustomActionButton(
                              text: "Offer Your Price",
                              variant: ButtonVariant.gray,
                              onTap: onOffer,
                            ),
                          ),
                          Expanded(
                            child: CustomActionButton(
                              text: "Reject Offer",
                              variant: ButtonVariant.red,
                              onTap: onReject,
                            ),
                          ),
                        ],
                      ),
                    if (offer.userStatus == Enum$OfferStatus.Pending)
                      SizedBox(
                        width: double.infinity,
                        child: CustomActionButton(
                          text: "Accept Offer",
                          variant: ButtonVariant.green,
                          onTap: onAccept,
                        ),
                      ),
                    if ((offer.userStatus == Enum$OfferStatus.Accepted &&
                        offer.partnerStatus == Enum$OfferStatus.Accepted))
                      SizedBox(
                        width: double.infinity,
                        child: CustomActionButton(
                          text: "Make payment",
                          variant: ButtonVariant.green,
                          onTap: onPayment,
                        ),
                      ),
                  ],
                ),
        ],
      ),
    );
  }
}
