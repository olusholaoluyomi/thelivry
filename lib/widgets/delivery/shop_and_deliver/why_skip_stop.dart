import 'package:flutter/material.dart';
import 'package:thelivry_mobile_app/widgets/button/index.dart';

import 'package:thelivry_mobile_app/widgets/delivery/shop_and_deliver/decline_radio_option_card.dart';

class WhySkipStop extends StatelessWidget {
  const WhySkipStop({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.only(top: 24, left: 20, right: 20, bottom: 48),
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            const SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Expanded(
                  child: Text(
                    "Why do you want to skip?",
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
            const SizedBox(height: 30),
            DeclineRadioOptionCard(),
            SizedBox(
              height: 30,
            ),
            Button(
              text: 'Done',
              variant: Variant.white,
              type: Type.outline,
              onPressed: () {},
            ),
            SizedBox(
              height: 10,
            ),
            Button(
              text: 'Cancel',
              onPressed: () {
                Navigator.of(context).pop();
              },
            ),
          ],
        ),
      ),
    );
  }
}
