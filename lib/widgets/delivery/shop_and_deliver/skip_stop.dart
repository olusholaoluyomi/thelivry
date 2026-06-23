import 'package:flutter/material.dart';
import 'package:thelivry_mobile_app/widgets/delivery/shop_and_deliver/why_skip_stop.dart';
import 'package:thelivry_mobile_app/widgets/button/index.dart';

class SkipStop extends StatefulWidget {
  const SkipStop({super.key});

  @override
  State<SkipStop> createState() => _SkipStopState();
}

class _SkipStopState extends State<SkipStop> {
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
            // Image.asset('assets/images/Frame 427319896.png'),
            SizedBox(
              height: 20,
            ),
            Text(
              'Skip First Stop Pickup?',
              style: TextStyle(
                  fontWeight: FontWeight.w500,
                  fontSize: 20,
                  height: 1.2,
                  letterSpacing: -0.002,
                  color: Color(0xFF1A1A1A)),
            ),
            SizedBox(height: 10),
            Text(
              'Are you sure you want to skip this stop?Please note: this action is final and the delivery fee won’t be refunded.',
              textAlign: TextAlign.center,
              style: TextStyle(
                  fontWeight: FontWeight.w400,
                  fontSize: 14,
                  height: 1.4,
                  letterSpacing: -0.002,
                  color: Color(0xFF7D827D)),
            ),
            SizedBox(height: 30),
            Button(
              text: 'Yes, Skip this stop',
              variant: Variant.white,
              type: Type.outline,
              onPressed: () {
                Navigator.of(context).pop();
                showModalBottomSheet(
                  backgroundColor: Colors.white,
                  isScrollControlled: true,
                  context: context,
                  builder: (_) => WhySkipStop(),
                );
              },
            ),
            SizedBox(
              height: 10,
            ),
            Button(
              text: 'keep Going',
              onPressed: () {},
            ),
            SizedBox(
              height: 10,
            ),
          ],
        ),
      ),
    );
  }
}
