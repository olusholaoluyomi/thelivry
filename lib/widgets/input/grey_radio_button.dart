import 'package:flutter/material.dart';

class GreyRadioButton extends StatelessWidget {
  final String value;
  final String? groupValue;
  final String text;
  final ValueChanged<String?> onChanged;

  const GreyRadioButton({
    super.key,
    required this.value,
    required this.groupValue,
    required this.text,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 4),
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      decoration: BoxDecoration(
        color: Colors.grey[200],
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        children: [
          Theme(
            data: Theme.of(context).copyWith(
              materialTapTargetSize:
                  MaterialTapTargetSize.shrinkWrap, // remove extra tap padding
              visualDensity: VisualDensity.compact, // make it tighter
            ),
            child: Radio<String>(
              value: value,
              groupValue: groupValue,
              onChanged: onChanged,
            ),
          ),
          Text(
            text,
            style: const TextStyle(
                fontSize: 14, height: 1.2, fontWeight: FontWeight.w500),
          ),
        ],
      ),
    );
  }
}
