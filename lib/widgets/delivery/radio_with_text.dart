import 'package:flutter/material.dart';

// 👇 helper widget
class RadioWithText extends StatelessWidget {
  final String label;
  final String value;
  final String groupValue;
  final ValueChanged<String?> onChanged;

  const RadioWithText({
    super.key,
    required this.label,
    required this.value,
    required this.groupValue,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: InkWell(
        onTap: () => onChanged(value), // 👈 whole box tappable
        child: Container(
          decoration: BoxDecoration(
            border: Border.all(color: const Color(0xFFE5E6E5)),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Row(
              children: [
                Radio<String>(
                  fillColor: MaterialStateProperty.resolveWith<Color>(
                    (states) {
                      if (states.contains(MaterialState.selected)) {
                        return Color(0xFFFF8C00); // when selected
                      }
                      return const Color(0xFFA7AAA7); // when not selected
                    },
                  ),
                  value: value,
                  groupValue: groupValue,
                  onChanged: onChanged,
                ),
                Expanded(
                  child: Text(
                    label,
                    style: const TextStyle(
                      fontSize: 16,
                      height: 1.4,
                      letterSpacing: -0.001,
                      fontWeight: FontWeight.w400,
                      color: Colors.black87,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
