import 'package:flutter/material.dart';

/// Stateless widget for the "Offer Accepted" state while awaiting payment.
class OfferAccepted extends StatelessWidget {
  const OfferAccepted({super.key});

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
        spacing: 20,
        children: [
          // Circular gradient icon
          Container(
            width: 72,
            height: 72,
            decoration: const BoxDecoration(
              shape: BoxShape.circle,
              gradient: LinearGradient(
                colors: [Color(0xFF31C96A), Color(0xFF0C8A33)],
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
              ),
            ),
            child: const Center(
              child: Icon(
                Icons.payments_rounded,
                color: Colors.white,
                size: 36,
              ),
            ),
          ),
          Text('Offer Accepted',
              style: titleStyle, textAlign: TextAlign.center),
          // Info card
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 18),
            decoration: BoxDecoration(
              color: const Color(0xFFF1F2F1),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Column(
              spacing: 12,
              children: [
                Text(
                  'Awaiting Payment !!!',
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w700,
                        color: const Color(0xFF1A1A1A),
                      ),
                ),
                Text(
                  "Please hold on while the customer completes their payment.\nYou'll be notified immediately once the transaction is successful.",
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: const Color(0xFF7D827D),
                      ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
