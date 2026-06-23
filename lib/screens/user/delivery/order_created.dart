import 'package:flutter/material.dart';
import 'package:thelivry_mobile_app/generated/delivery/queries.gql.dart';
import 'package:thelivry_mobile_app/screens/user/delivery/tracking_pd.dart';
import 'package:thelivry_mobile_app/widgets/button/index.dart';

import 'package:thelivry_mobile_app/widgets/delivery/rider_info_card.dart';

enum Screen { base, trackOrder }

class OrderCreated extends StatefulWidget {
  final Query$GetDelivery$getDelivery delivery;
  const OrderCreated({super.key, required this.delivery});

  @override
  State<OrderCreated> createState() => _OrderCreatedState();
}

class _OrderCreatedState extends State<OrderCreated> {
  Screen _screen = Screen.base;

  @override
  Widget build(BuildContext context) {
    if (_screen == Screen.trackOrder) {
      return TrackingPD(delivery: widget.delivery);
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.center,
      spacing: 20,
      children: [
        Column(
          spacing: 10,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Expanded(
                  child: Text(
                    "Order created!",
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontWeight: FontWeight.w700,
                      fontSize: 16,
                      height: 1.4,
                      letterSpacing: -0.001,
                      color: Color(0xFF008000),
                    ),
                  ),
                ),
              ],
            ),
            Text(
              '${widget.delivery.acceptedOffer?.partner.firstName} is on the way to pickup your package',
              style: TextStyle(
                fontWeight: FontWeight.w400,
                fontSize: 14,
                height: 1.2,
                letterSpacing: -0.001,
                color: Color(0xFF7D827D),
              ),
            ),
            RichText(
              textAlign: TextAlign.center,
              text: TextSpan(
                style: const TextStyle(
                  fontWeight: FontWeight.w400,
                  fontSize: 12,
                  height: 1.2,
                  letterSpacing: -0.001,
                  color: Color(0xFF7D827D),
                ),
                children: [
                  const TextSpan(text: "Arrives at pickup location in "),
                  TextSpan(
                    text: "23 minutes",
                    style: const TextStyle(
                      color: Color(0xFFFF8C00),
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
            RiderInfoCard(delivery: widget.delivery),
          ],
        ),
        Column(
          spacing: 30,
          children: [
            Button(
              onPressed: () {
                setState(() {
                  _screen = Screen.trackOrder;
                });
              },
              text: "Track Order",
            ),
            // Center(
            //   child: GestureDetector(
            //     onTap: () {},
            //     child: Text(
            //       'Report an issue',
            //       style: TextStyle(
            //         color: Color(0xFF7D827D),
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
      ],
    );
  }
}
