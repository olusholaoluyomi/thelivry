import 'package:flutter/material.dart';

class GreyStopindicatorWithText extends StatelessWidget {
  final int number;
  final String label;

  const GreyStopindicatorWithText({
    super.key,
    required this.number,
    required this.label,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      width: double.infinity,
      decoration: BoxDecoration(
        color: const Color(0xFFF5F5F5),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 18,
            height: 18,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: const Color(0xFF76BC76),
              borderRadius: BorderRadius.circular(4),
            ),
            child: Text(
              "$number",
              style: const TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w500,
                height: 1.2,
                letterSpacing: 0,
                color: Colors.white,
              ),
            ),
          ),
          const SizedBox(width: 10),
          Text(
            label,
            style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w400,
                color: Color(0xFF1A1A1A),
                height: 1.4,
                letterSpacing: -0.001),
          ),
        ],
      ),
    );
  }
}
