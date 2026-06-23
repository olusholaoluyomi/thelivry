import 'package:flutter/material.dart';
import 'package:thelivry_mobile_app/widgets/button/index.dart';

class RiderUnavailable extends StatefulWidget {
  const RiderUnavailable({super.key});

  @override
  State<RiderUnavailable> createState() => _RiderUnavailableState();
}

class _RiderUnavailableState extends State<RiderUnavailable> {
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
            SizedBox(height: 20),

            /// Title and close button
            Image.asset('assets/images/Frame_smiley.png'),
            Text(
              'No riders nearby right now',
              style: TextStyle(
                  fontWeight: FontWeight.w500,
                  fontSize: 20,
                  height: 1.2,
                  letterSpacing: -0.002,
                  color: Color(0xFF1A1A1A)),
            ),
            SizedBox(height: 10),
            Text(
              'We couldn\'t find any available riders in your area at the moment. This can happen during peak hours or in low-service zones.',
              textAlign: TextAlign.center,
              style: TextStyle(
                  fontWeight: FontWeight.w400,
                  fontSize: 14,
                  height: 1.4,
                  letterSpacing: -0.002,
                  color: Color(0xFF7D827D)),
            ),

            SizedBox(height: 10),

            /// Rider card
            Button(
              text: 'Try again',
              onPressed: () {},
            ),

            SizedBox(
              height: 10,
            ),
            Button(
              text: 'Cancel Request',
              variant: Variant.white,
              type: Type.outline,
              onPressed: () {},
            ),

            SizedBox(
              height: 10,
            ),

            /// Cancel button
          ],
        ),
      ),
    );
  }
}
