import 'package:flutter/material.dart';
import 'package:thelivry_mobile_app/generated/offer/mutations.gql.dart';
import 'package:thelivry_mobile_app/generated/offer/subscriptions.gql.dart';
import 'package:thelivry_mobile_app/graphql/client.dart';
import 'package:thelivry_mobile_app/widgets/button/index.dart';
import 'package:thelivry_mobile_app/widgets/delivery/radio_options_card.dart';
import 'package:thelivry_mobile_app/widgets/delivery/rider_card.dart';

class DeclineOffer extends StatefulWidget {
  final Subscription$OfferChangeByDelivery$offerChangeByDelivery$offer offer;
  const DeclineOffer({super.key, required this.offer});

  @override
  State<DeclineOffer> createState() => _DeclineOfferState();
}

class _DeclineOfferState extends State<DeclineOffer> {
  bool _isloading = false;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.only(top: 24, left: 20, right: 20, bottom: 48),
      child: SingleChildScrollView(
        child: Column(
          spacing: 30,
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Expanded(
                  child: Text(
                    "Decline offer",
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontWeight: FontWeight.w500,
                      fontSize: 20,
                      height: 1.2,
                      letterSpacing: -0.002,
                    ),
                  ),
                ),
                GestureDetector(
                  onTap: () => Navigator.pop(context),
                  child: const Icon(Icons.close, size: 20),
                ),
              ],
            ),

            /// Rider card
            RiderCard(
              label: 'New offer',
              showActions: false,
              offer: widget.offer,
            ),
            Column(
              spacing: 10,
              children: [
                Text(
                  'Reasons for declining offer',
                  style: TextStyle(
                      fontWeight: FontWeight.w500,
                      fontSize: 16,
                      height: 1.4,
                      letterSpacing: -0.001),
                ),
                RadioOptionsCard(),
              ],
            ),

            Button(
              text: 'Decline and Close offer',
              type: Type.solid,
              loading: _isloading,
              disabled: _isloading,
              // variant: Variant.red,
              onPressed: () async {
                setState(() => _isloading = true);
                final res = await client.mutate$RejectOfferUser(
                  Options$Mutation$RejectOfferUser(
                    variables: Variables$Mutation$RejectOfferUser(
                      rejectOfferUserId: widget.offer.id,
                    ),
                  ),
                );
                setState(() => _isloading = false);

                if (!res.hasException) {
                  if (mounted) Navigator.of(context).pop();
                }
              },
            ),

            // Center(
            //   child: GestureDetector(
            //     onTap: () {
            //       Navigator.of(context).pop();
            //       showModalBottomSheet(
            //         backgroundColor: Colors.white,
            //         isScrollControlled: true,
            //         context: context,
            //         builder: (_) => OfferPrice(),
            //       );
            //       // Handle counter offer action
            //     },
            //     child: Text(
            //       'Coutinue with  Counter Offer',
            //       style: TextStyle(
            //         color: Color(0xFF5A5E5A),
            //         fontWeight: FontWeight.w600,
            //         fontSize: 16,
            //         height: 1.2,
            //         letterSpacing: -0.001,
            //       ),
            //     ),
            //   ),
            // ),
          ],
        ),
      ),
    );
  }
}
