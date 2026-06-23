import 'package:flutter/material.dart';

enum ButtonVariant { green, gray, red }

class CustomActionButton extends StatelessWidget {
  final String text;
  final VoidCallback? onTap;
  final ButtonVariant variant;

  const CustomActionButton({
    super.key,
    required this.text,
    this.onTap,
    this.variant = ButtonVariant.gray,
  });

  @override
  Widget build(BuildContext context) {
    // final isGreen = ;

    var backgroundColor = const Color(0xFFF5F5F5);
    var borderColor = const Color(0xFF343434).withValues(alpha: 0.16);

    if (variant == ButtonVariant.green) {
      backgroundColor = const Color(0xFFEFFBEF);
      borderColor = const Color(0xFF008000).withValues(alpha: 0.16);
    } else if (variant == ButtonVariant.red) {
      backgroundColor = const Color(0xFFFBEFEF);
      borderColor = const Color(0xFFFF0000).withValues(alpha: 0.16);
    }

    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 154.5,
        height: 40,
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
        decoration: BoxDecoration(
          color: backgroundColor,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(width: 1, color: borderColor),
        ),
        alignment: Alignment.center,
        child: Text(
          text,
          style: const TextStyle(
            fontFamily: 'Inter',
            fontWeight: FontWeight.w500,
            fontSize: 14,
            color: Colors.black,
            height: 1.2,
          ),
          textAlign: TextAlign.center,
        ),
      ),
    );
  }
}
