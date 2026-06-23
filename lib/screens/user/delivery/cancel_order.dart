import 'package:flutter/material.dart';
import 'package:thelivry_mobile_app/widgets/button/index.dart';

class CancelOrder extends StatelessWidget {
  const CancelOrder({super.key});

  @override
  Widget build(BuildContext context) {
    final double maxHeight = MediaQuery.of(context).size.height * 0.5;

    return ConstrainedBox(
      constraints: BoxConstraints(
        maxHeight: maxHeight, // dialog will take up to half screen height
      ),
      child: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(18.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisSize: MainAxisSize.min, // lets content dictate height
            children: [
              const SizedBox(height: 10),
              Image.asset('assets/images/Frame_x.png'),
              const SizedBox(height: 10),
              const Text(
                'Cancel this delivery request?',
                style: TextStyle(
                    fontWeight: FontWeight.w500,
                    fontSize: 20,
                    height: 1.2,
                    letterSpacing: -0.002,
                    color: Color(0xFF1A1A1A)),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 10),
              const Text(
                'You\'re just a few steps away from getting your delivery on the road. If you cancel now, all progress will be lost.',
                textAlign: TextAlign.center,
                style: TextStyle(
                    fontWeight: FontWeight.w400,
                    fontSize: 14,
                    height: 1.4,
                    letterSpacing: -0.002,
                    color: Color(0xFF7D827D)),
              ),
              const SizedBox(height: 20),
              Button(
                text: 'Keep Going',
                onPressed: () {
                  Navigator.pop(context);
                },
              ),
              const SizedBox(height: 10),
              Button(
                text: 'Cancel Order',
                variant: Variant.red,
                type: Type.outline,
                onPressed: () {},
              ),
            ],
          ),
        ),
      ),
    );
  }
}
