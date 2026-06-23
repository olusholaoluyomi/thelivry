import 'package:flutter/material.dart';
import 'package:thelivry_mobile_app/widgets/button/index.dart';

class PaymentSuccessful extends StatelessWidget {
  const PaymentSuccessful({super.key, this.onProceed});

  final VoidCallback? onProceed;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisSize: MainAxisSize.min,
        spacing: 24,
        children: [
          Text(
            'Payment Successful',
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.w700,
                  color: const Color(0xFF1A1A1A),
                ),
          ),
          Center(
            child: Image.asset(
              'assets/images/Frame_smiley.png',
              width: 80,
              height: 80,
              fit: BoxFit.contain,
            ),
          ),
          Text(
            'Great Job!!!',
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w700,
                  color: const Color(0xFF1A1A1A),
                ),
          ),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 18),
            decoration: BoxDecoration(
              color: const Color(0xFFF1F2F1),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Text(
              'Customer accepted your offer',
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    color: const Color(0xFF4B4E4B),
                    fontWeight: FontWeight.w600,
                  ),
            ),
          ),
          Button(
            text: 'Enroute to First Stop',
            onPressed: onProceed,
          ),
        ],
      ),
    );
  }
}
