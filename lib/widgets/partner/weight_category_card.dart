import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class WeightCategoryCard extends StatelessWidget {
  final String iconPath;
  final String title;
  final String description;
  final bool isSelected;

  const WeightCategoryCard({
    super.key,
    required this.iconPath,
    required this.title,
    required this.description,
    this.isSelected = false,
  });

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Container(
      width: 114,
      height: 110,
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color:
            isSelected ? Color(0xFFFABA6B).withValues(alpha: .1) : Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
            color: isSelected ? Color(0xFFFABA6B) : Colors.grey.shade300),
        boxShadow: isSelected
            ? []
            : [
                BoxShadow(
                  color: Color(0x0D000000),
                  spreadRadius: 5,
                  blurRadius: 30,
                  offset: Offset(0, 8),
                ),
              ],
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          SizedBox(
            width: 40,
            height: 40,
            child: SvgPicture.asset(iconPath),
          ),
          Text(
            title,
            style: textTheme.bodyMedium?.copyWith(
              fontWeight: FontWeight.w600,
              color: Color(0xFF7D827D),
            ),
          ),
          const Divider(height: 4, thickness: 1),
          Text(
            description,
            style: textTheme.bodySmall?.copyWith(
              color: Color(0xFFA7AAA7),
              fontSize: 11,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}
