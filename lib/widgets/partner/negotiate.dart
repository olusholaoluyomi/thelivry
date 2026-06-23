import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:percent_indicator/circular_percent_indicator.dart';
import 'package:thelivry_mobile_app/generated/offer/mutations.gql.dart';
import 'package:thelivry_mobile_app/generated/offer/queries.gql.dart';
import 'package:thelivry_mobile_app/generated/schema.graphql.dart';
import 'package:thelivry_mobile_app/graphql/client.dart';
import 'package:thelivry_mobile_app/widgets/button/index.dart';

class PartnerNegotiate extends ConsumerStatefulWidget {
  final Query$GetPartnerOfferByDelivery$getPartnerOfferByDelivery? offer;
  final String deliveryId;
  final void Function(Mutation$CreateOffer$createOffer offer) onCreateOffer;
  const PartnerNegotiate({
    super.key,
    this.offer,
    required this.onCreateOffer,
    required this.deliveryId,
  });

  @override
  ConsumerState<PartnerNegotiate> createState() => _PartnerNegotiateState();
}

class _PartnerNegotiateState extends ConsumerState<PartnerNegotiate> {
  String _amount = '';
  bool _isLoading = false;

  void _handleOffer() async {
    if (_amount.trim() != '') {
      setState(() {
        _isLoading = true;
      });
      if (widget.offer == null) {
        final res = await client.mutate$CreateOffer(
          Options$Mutation$CreateOffer(
            variables: Variables$Mutation$CreateOffer(
              createOfferInput: Input$CreateOfferInput(
                amount: _amount,
                delivery: widget.deliveryId,
              ),
            ),
          ),
        );
        setState(() {
          _isLoading = false;
        });

        if (!res.hasException) {
          widget.onCreateOffer(res.parsedData!.createOffer);
          // if (mounted) Navigator.of(context).pop();
        }
      } else {
        final res = await client.mutate$UpdateOfferPricePartner(
          Options$Mutation$UpdateOfferPricePartner(
            variables: Variables$Mutation$UpdateOfferPricePartner(
              price: _amount,
              updateOfferPricePartnerId: widget.offer?.id ?? '',
            ),
          ),
        );
        setState(() {
          _isLoading = false;
        });

        if (!res.hasException) {
          if (mounted) Navigator.of(context).pop();
        }
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        spacing: 20,
        children: [
          Text(
            'Offer your price to customer',
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.titleSmall?.copyWith(
                  fontWeight: FontWeight.w500,
                  color: const Color(0xFF1A1A1A),
                ),
          ),
          Column(
            spacing: 16,
            children: [
              Column(
                spacing: 12,
                children: [
                  // if (!_newOffer)
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Text(
                        widget.offer == null
                            ? 'Enter your price offer'
                            : 'Update your offer',
                        style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                              color: const Color(0xFF2A2C2A),
                              fontWeight: FontWeight.w600,
                            ),
                      ),
                      CircularPercentIndicator(
                        radius: 16.0,
                        lineWidth: 3.0,
                        percent: 25 / 60,
                        center: const Text(
                          '0:25',
                          style: TextStyle(
                            fontSize: 10,
                            color: Colors.green,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        progressColor: Colors.green,
                        backgroundColor: Colors.green.withValues(alpha: 0.2),
                        circularStrokeCap: CircularStrokeCap.round,
                      ),
                    ],
                  ),
                  // if (_offerSent && !_newOffer) ...[
                  //   Container(
                  //     width: double.infinity,
                  //     padding: const EdgeInsets.all(16),
                  //     decoration: BoxDecoration(
                  //       color: Colors.green.withValues(alpha: 0.08),
                  //       borderRadius: BorderRadius.circular(12),
                  //     ),
                  //     child: const Center(
                  //       child: Text(
                  //         '₦3,100',
                  //         style: TextStyle(
                  //           fontSize: 24,
                  //           fontWeight: FontWeight.w700,
                  //           color: Color(0xFF1A1A1A),
                  //         ),
                  //       ),
                  //     ),
                  //   ),
                  //   Container(
                  //     width: double.infinity,
                  //     padding: const EdgeInsets.symmetric(
                  //         horizontal: 16, vertical: 12),
                  //     decoration: BoxDecoration(
                  //       color: const Color(0xFFF0F1F0),
                  //       borderRadius: BorderRadius.circular(12),
                  //     ),
                  //     child: Text(
                  //       'Waiting to see if customer will accept new offer or send you a counter offer, this won’t take long.',
                  //       textAlign: TextAlign.center,
                  //       style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                  //             color: Color(0xFF7D827D),
                  //           ),
                  //     ),
                  //   )
                  // ],
                  // if (!_offerSent && !_newOffer)
                  TextField(
                    keyboardType:
                        const TextInputType.numberWithOptions(decimal: false),
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.w700,
                      color: Color(0xFF1A1A1A),
                    ),
                    onChanged: (value) {
                      _amount = value;
                    },
                    decoration: InputDecoration(
                      hintText: '2,900 - 3,200',
                      hintStyle: const TextStyle(
                        color: Color(0xFFA7AAA7),
                        fontSize: 24,
                        fontWeight: FontWeight.w700,
                      ),
                      filled: true,
                      fillColor: const Color(0xFFF6F7F6),
                      contentPadding: const EdgeInsets.symmetric(
                          horizontal: 16, vertical: 16),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(16),
                        borderSide: BorderSide.none,
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(16),
                        borderSide: BorderSide.none,
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(16),
                        borderSide: BorderSide.none,
                      ),
                    ),
                  ),
                  // if (_newOffer) ...[
                  // Button(
                  //   text: "Accept Offer",
                  //   onPressed: () {
                  //     ref.read(isPartnerNegotiating.notifier).set(false);
                  //   },
                  // ),
                  //   Button(
                  //     text: "Send Counter Offer",
                  //     type: Type.outline,
                  //     side: BorderSide(color: Color(0x00FFFFFF)),
                  //     onPressed: () {
                  //       setState(() {
                  //         _newOffer = false;
                  //         _offerSent = false;
                  //       });
                  //     },
                  //   ),
                  //   CircularPercentIndicator(
                  //     radius: 16.0,
                  //     lineWidth: 3.0,
                  //     percent: 25 / 60,
                  //     center: const Text(
                  //       '0:25',
                  //       style: TextStyle(
                  //         fontSize: 10,
                  //         color: Colors.green,
                  //         fontWeight: FontWeight.w600,
                  //       ),
                  //     ),
                  //     progressColor: Colors.green,
                  //     backgroundColor: Colors.green.withValues(alpha: 0.2),
                  //     circularStrokeCap: CircularStrokeCap.round,
                  //   ),
                  // ]
                ],
              ),
              Button(
                text: widget.offer == null ? 'Send Offer' : "update offer",
                loading: _isLoading,
                disabled: _isLoading,
                onPressed: () {
                  _handleOffer();
                },
              ),
            ],
          )
        ],
      ),
    );
  }
}
