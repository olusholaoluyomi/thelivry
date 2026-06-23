import 'package:flutter/material.dart';
import 'package:thelivry_mobile_app/widgets/button/index.dart';

/// Stateless widget for the "Offer Declined" outcome.
class OfferDeclined extends StatelessWidget {
  const OfferDeclined({
    super.key,
    this.reason = "I'm not in the mood",
    this.onSeeOthers,
  });

  /// Reason provided by the customer.
  final String reason;

  /// Callback when the user taps the CTA to see other requests.
  final VoidCallback? onSeeOthers;

  @override
  Widget build(BuildContext context) {
    final titleStyle = Theme.of(context).textTheme.titleLarge?.copyWith(
          fontWeight: FontWeight.w700,
          color: const Color(0xFF1A1A1A),
        );

    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.center,
        spacing: 24,
        children: [
          Text('offer declined',
              style: titleStyle, textAlign: TextAlign.center),
          // Emoji/image
          Image.asset(
            'assets/images/Frame_x.png',
            width: 80,
            height: 80,
            fit: BoxFit.contain,
          ),
          Column(
            spacing: 6,
            children: [
              Text(
                'Reason for declining offer',
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w600,
                      color: const Color(0xFF2A2C2A),
                    ),
              ),
              Text(
                reason,
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w700,
                      color: const Color(0xFF1A1A1A),
                    ),
              ),
            ],
          ),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 18),
            decoration: BoxDecoration(
              color: const Color(0xFFFFF3E8),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Column(
              spacing: 8,
              children: const [
                Text(
                  'Your price offer was declined by the customer.',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: Color(0xFFFF8C00),
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                Text(
                  'This delivery request is no longer available, better\nluck next time!',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: Color(0xFFFF8C00),
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
          Button(
            text: 'See Other Requests',
            onPressed: onSeeOthers,
          ),
        ],
      ),
    );
  }
}
