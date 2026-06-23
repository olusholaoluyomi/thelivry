import 'package:flutter/material.dart';

class DeliveryButtonCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final VoidCallback? onTap;

  const DeliveryButtonCard({
    super.key,
    required this.title,
    required this.subtitle,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap, // makes it clickable
      child: Container(
        height: 76,
        decoration: BoxDecoration(
          color: Color(0xFFF5F5F5),
          borderRadius: BorderRadius.circular(8),
        ),
        padding: const EdgeInsets.all(10),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              // This ensures wrapping
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontWeight: FontWeight.w600,
                      height: 1.4,
                      letterSpacing: -0.001,
                      color: Color(0xFF008000),
                      fontSize: 20,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Padding(
                    padding: const EdgeInsets.only(right: 15.0),
                    child: Text(
                      subtitle,
                      softWrap: true,
                      style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w400,
                        height: 1.2,
                        letterSpacing: -0.001,
                        color: Color(0xFF7D827D),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const Icon(
              Icons.chevron_right,
              size: 20,
              color: Color(0xFF7D827D),
            )
          ],
        ),
      ),
    );
  }
}
