import 'package:flutter/material.dart';

class PasswordTest extends StatefulWidget {
  const PasswordTest({super.key, required this.match});

  final List<int> match;

  @override
  State<PasswordTest> createState() => _PasswordTestState();
}

class _PasswordTestState extends State<PasswordTest> {
  final List<String> _checks = [
    '8 characters',
    '1 lowercase character (a-z)',
    '1 uppercase character (A-Z)',
    '1 number',
    '1 special character e.g. ! @ # \$ %',
  ];

  List<Color> _checkColor(int index) {
    final sum = widget.match.reduce((a, b) => a + b);
    if (widget.match[index] == 0) return [Color(0xFF5A5E5A), Color(0xFFE5E6E5)];
    return sum > 4
        ? [Color(0xFF34C759), Color(0xFF34C759)]
        : [Color(0xFFFF8C00), Color(0xFFFF8C00)];
  }

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: _checks.asMap().entries.map((el) {
        return IntrinsicWidth(
          child: Container(
            height: 30,
            padding: EdgeInsets.symmetric(horizontal: 12),
            decoration: BoxDecoration(
                border: Border.all(
                  color: _checkColor(el.key)[1],
                ),
                borderRadius: BorderRadius.circular(24)),
            child: Row(
              spacing: 8,
              children: [
                Icon(
                  Icons.check,
                  size: 18,
                  color: _checkColor(el.key)[0],
                ),
                Text(
                  el.value,
                  style: Theme.of(context).textTheme.bodySmall!.copyWith(
                        color: _checkColor(el.key)[0],
                      ),
                ),
              ],
            ),
          ),
        );
      }).toList(),
    );
  }
}
