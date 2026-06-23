import 'package:flutter/material.dart';
import 'package:hugeicons/hugeicons.dart';

class IconTextActionCard extends StatelessWidget {
  final dynamic leadingIcon;
  final String label;
  final String label2;
  final List<List<dynamic>> trailingIcon;
  final bool isMarked;
  final bool isSkipped; // 👈 new flag
  final VoidCallback? onTap;

  const IconTextActionCard({
    super.key,
    required this.leadingIcon,
    required this.label,
    required this.label2,
    required this.trailingIcon,
    this.isMarked = false,
    this.isSkipped = false, // 👈 default false
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 10),
        child: Row(
          spacing: 12,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(50),
              child: Container(
                color: isMarked ? Color(0xFFEFFBEF) : Color(0xFFF5F5F5),
                padding: const EdgeInsets.all(8),
                child: leadingIcon is IconData
                    ? Icon(
                        leadingIcon,
                        size: 20,
                        color: isMarked
                            ? const Color(0xFF008000)
                            : const Color(0xFF5A5E5A),
                      )
                    : HugeIcon(
                        icon: leadingIcon,
                        size: 20,
                        color: isMarked
                            ? const Color(0xFF008000)
                            : const Color(0xFF5A5E5A),
                      ),
              ),
            ),

            // Middle text
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                spacing: 6,
                children: [
                  Text(
                    label,
                    style: const TextStyle(
                      fontSize: 14,
                      color: Color(0xFF1A1A1A),
                      height: 1.2,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  Text(
                    label2,
                    style: const TextStyle(
                      fontSize: 14,
                      color: Color(0xFF7D827D),
                    ),
                  ),
                ],
              ),
            ),
            isSkipped
                ? Container(
                    padding:
                        EdgeInsets.only(top: 6, right: 8, bottom: 6, left: 8),
                    decoration: BoxDecoration(
                      color: const Color(0xFFF5F5F5), // light background
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                        width: 1,
                        color: const Color(0xFFF5F5F5),
                      ),
                    ),
                    child: const Text(
                      "Skipped",
                      style: TextStyle(
                        fontSize: 12,
                        height: 1.2,
                        fontWeight: FontWeight.w500,
                        color: Color(0xFF5A5E5A),
                      ),
                    ),
                  )
                : isMarked
                    ? HugeIcon(
                        icon: trailingIcon,
                        size: 24,
                        color: Color(0xFF76BC76),
                      )
                    : const SizedBox.shrink(),
          ],
        ),
      ),
    );
  }
}
