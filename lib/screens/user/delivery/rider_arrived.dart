import 'package:flutter/material.dart';
import 'package:thelivry_mobile_app/widgets/button/index.dart';
import 'package:thelivry_mobile_app/widgets/delivery/number_cubes.dart';
import 'package:thelivry_mobile_app/widgets/delivery/rider_info_card.dart';

class RiderArrived extends StatefulWidget {
  const RiderArrived({super.key});

  @override
  State<RiderArrived> createState() => _RiderArrivedState();
}

class _RiderArrivedState extends State<RiderArrived> {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.only(top: 24, left: 20, right: 20, bottom: 48),
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.center,
          mainAxisSize: MainAxisSize.min,
          children: [
            SizedBox(height: 10),

            /// Title and close button
            Image.asset('assets/images/phone-success.png'),
            Text(
              'Rider arrived at delivery location',
              style: TextStyle(
                  fontWeight: FontWeight.w500,
                  fontSize: 20,
                  height: 1.2,
                  letterSpacing: -0.002,
                  color: Color(0xFF1A1A1A)),
            ),
            SizedBox(
              height: 10,
            ),
            Container(
              height: 112,
              decoration: BoxDecoration(
                  border: Border.all(
                    width: 1,
                    color: Color(0xFFE5E6E5),
                  ),
                  borderRadius: BorderRadius.all(Radius.circular(8))),
              child: Padding(
                  padding: EdgeInsets.all(12),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      NumberCubes(numbers: [1, 2, 3, 4]),
                      Text(
                          'Please share this code to the rider to confirm you\'ve received your order',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                              fontWeight: FontWeight.w400,
                              fontSize: 14,
                              height: 1.4,
                              letterSpacing: -0.002,
                              color: Color(0xFF7D827D)))
                    ],
                  )),
            ),
            SizedBox(height: 10),
            // RiderInfoCard(
            //     showCall: true,
            //     showMessage: false,
            //     showRating: false,
            //     showDeliveries: true,
            //     deliveriesNumOrRole: 'Dispatcher'),
            SizedBox(height: 40),

            Button(
              text: 'Report an issue',
              onPressed: () {
                // Handle confirm action
              },
            ),

            /// Cancel button
          ],
        ),
      ),
    );
  }
}
