import 'package:flutter/material.dart';

class DateSeparator extends StatelessWidget {
  final String label;

  const DateSeparator({
    super.key,
    required this.label,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Row(
        children: [
          const Expanded(
            child: Divider(
              color: Color(0xFFF5F5F5),
              thickness: 1,
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8),
            child: Text(
              label,
              style: const TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w500,
                color: Color(0xFFA7AAA7),
              ),
            ),
          ),
          const Expanded(
            child: Divider(
              color: Color(0xFFF5F5F5),
              thickness: 1,
            ),
          ),
        ],
      ),
    );
  }
}
