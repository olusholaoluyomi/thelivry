import 'package:flutter/material.dart';

class SectionHeader extends StatelessWidget {
  final String text;
  final Color lineColor;
  final double thickness;
  final TextStyle? textStyle;
  final double spacing;

  const SectionHeader({
    super.key,
    required this.text,
    this.lineColor = Colors.grey,
    this.thickness = 1,
    this.textStyle,
    this.spacing = 8,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Divider(
            color: lineColor,
            thickness: thickness,
            endIndent: spacing,
          ),
        ),
        Text(
          text,
          style: textStyle ??
              const TextStyle(
                fontFamily: 'Inter',
                color: Color(0xFF7D827D),
                fontWeight: FontWeight.w500,
                fontSize: 16,
              ),
        ),
        Expanded(
          child: Divider(
            color: lineColor,
            thickness: thickness,
            indent: spacing,
          ),
        ),
      ],
    );
  }
}
