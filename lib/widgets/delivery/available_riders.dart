import 'package:flutter/material.dart';
import 'package:thelivry_mobile_app/generated/delivery/mutations.gql.dart';
import 'package:thelivry_mobile_app/generated/delivery/queries.gql.dart';
import 'package:thelivry_mobile_app/generated/offer/queries.gql.dart';
import 'package:thelivry_mobile_app/generated/offer/subscriptions.gql.dart';
import 'package:thelivry_mobile_app/generated/schema.graphql.dart';
import 'package:thelivry_mobile_app/graphql/client.dart';
import 'package:thelivry_mobile_app/screens/user/delivery/confirm_payment.dart';
import 'package:thelivry_mobile_app/screens/user/delivery/decline_offer.dart';
import 'package:thelivry_mobile_app/screens/user/delivery/successful_payment.dart';
import 'package:thelivry_mobile_app/widgets/delivery/accept_offer.dart';
import 'package:thelivry_mobile_app/widgets/delivery/package_delivery/offer_price.dart';
import 'package:thelivry_mobile_app/widgets/delivery/delivery_payment.dart';
import 'package:thelivry_mobile_app/widgets/delivery/rider_card.dart';

class AvailableRiders extends StatelessWidget {
  final List<Subscription$OfferChangeByDelivery$offerChangeByDelivery$offer>
      offers;
  final Query$GetDelivery$getDelivery delivery;
  const AvailableRiders({
    super.key,
    required this.offers,
    required this.delivery,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      spacing: 20,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Expanded(
              child: Text(
                "Available riders",
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Color(0xFF008000),
                  fontWeight: FontWeight.w500,
                  fontSize: 18,
                  height: 1.2,
                  letterSpacing: -0.002,
                ),
              ),
            ),
          ],
        ),
        Column(
          spacing: 10,
          children: offers.map((el) {
            return RiderCard(
              key: Key(el.id),
              offer: el,
              onAccept: () {
                showModalBottomSheet(
                  isScrollControlled: true,
                  backgroundColor: Colors.white,
                  context: context,
                  builder: (_) => AcceptOffer(offer: el),
                );
              },
              onPayment: () {
                showModalBottomSheet(
                  isScrollControlled: true,
                  backgroundColor: Colors.white,
                  context: context,
                  isDismissible: false,
                  enableDrag: false,
                  builder: (_) => DeliveryPayment(
                    offer: el,
                    delivery: delivery,
                    onPaid: () async {
                      if (!context.mounted) return;

                      // client.mutate$UpdateDelivery(
                      //   Options$Mutation$UpdateDelivery(
                      //     variables: Variables$Mutation$UpdateDelivery(
                      //       updateDeliveryInput: Input$UpdateDeliveryInput(
                      //         id: delivery.id,
                      //         status: Enum$DeliveryStatus.Assigned,
                      //       ),
                      //     ),
                      //   ),
                      // );

                      // 1) Close the payment sheet
                      Navigator.of(context).pop();

                      // 2) After the sheet is closed, open ConfirmPayment
                      WidgetsBinding.instance.addPostFrameCallback((_) async {
                        if (!context.mounted) return;

                        final res = await Navigator.of(context)
                            .push<Query$GetDelivery$getDelivery>(
                          MaterialPageRoute(
                            builder: (_) => ConfirmPayment(delivery: delivery),
                            fullscreenDialog: true,
                          ),
                        );

                        if (!context.mounted) return;

                        // 3) On ConfirmPayment pop, open success sheet
                        if (res != null) {
                          showModalBottomSheet(
                            context: context,
                            isScrollControlled: true,
                            backgroundColor: Colors.white,
                            builder: (_) => PaymentSuccessful(),
                          );
                        }
                      });
                    },
                  ),
                );
              },
              onReject: () {
                showModalBottomSheet(
                  isScrollControlled: true,
                  backgroundColor: Colors.white,
                  context: context,
                  builder: (_) => DeclineOffer(offer: el),
                );
              },
              onOffer: () {
                showModalBottomSheet(
                  isScrollControlled: true,
                  backgroundColor: Colors.white,
                  context: context,
                  builder: (_) => OfferPrice(offer: el),
                );
              },
            );
          }).toList(),
        ),
      ],
    );
  }
}
