import 'package:flutter/material.dart';

class LocationInfoRow extends StatelessWidget {
  final IconData leadingIcon;
  final String pickupLabel;
  final String pickupAddress;
  final String deliveryLabel;
  final String deliveryAddress;
  final VoidCallback? onEdit;

  const LocationInfoRow({
    super.key,
    required this.leadingIcon,
    required this.pickupLabel,
    required this.pickupAddress,
    required this.deliveryLabel,
    required this.deliveryAddress,
    this.onEdit,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Image.asset(
          'assets/images/Frame-19671.png',
          width: 18,
          height: 112,
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                pickupLabel,
                style: const TextStyle(
                  fontFamily: 'Inter',
                  fontWeight: FontWeight.w500,
                  fontSize: 14,
                  color: Colors.grey,
                ),
              ),
              const SizedBox(height: 15),
              Text(
                pickupAddress,
                style: const TextStyle(
                  fontFamily: 'Inter',
                  fontWeight: FontWeight.w600,
                  fontSize: 14,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                deliveryLabel,
                style: const TextStyle(
                  fontFamily: 'Inter',
                  fontWeight: FontWeight.w500,
                  fontSize: 14,
                  color: Colors.grey,
                ),
              ),
              SizedBox(height: 5),
              Text(
                deliveryAddress,
                style: const TextStyle(
                  fontFamily: 'Inter',
                  fontWeight: FontWeight.w600,
                  fontSize: 14,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(width: 8),
        GestureDetector(
          onTap: onEdit,
          child: const Text(
            'Edit details',
            style: TextStyle(
              fontFamily: 'Inter',
              fontWeight: FontWeight.w500,
              fontSize: 15,
              decoration: TextDecoration.underline,
              decorationColor: Colors.orange,
              color: Colors.orange,
            ),
          ),
        ),
      ],
    );
  }
}
