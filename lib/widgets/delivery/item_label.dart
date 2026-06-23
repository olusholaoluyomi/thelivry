import 'package:flutter/material.dart';

class ItemLabel extends StatelessWidget {
  final String label;
  final String value;

  const ItemLabel({
    super.key,
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            fontWeight: FontWeight.w400,
            fontFamily: 'Inter',
            fontSize: 14,
            height: 1.4,
            color: Color(0xFF7D827D),
            letterSpacing: -0.001,
          ),
        ),
        const SizedBox(height: 5),
        Text(
          value,
          style: const TextStyle(
            fontWeight: FontWeight.w400,
            fontFamily: 'Inter',
            fontSize: 14,
            height: 1.2,
            color: Color(0xFF1A1A1A),
            letterSpacing: -0.001,
          ),
        ),
      ],
    );
  }
}
