import 'package:flutter/material.dart';

class KycHeading extends StatelessWidget {
  final String heading;
  final String subHeading;
  final int step;
  const KycHeading({
    super.key,
    required this.heading,
    required this.subHeading,
    required this.step,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      spacing: 50,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          spacing: 4,
          children: [
            Container(
              height: 4,
              width: 28,
              color: step >= 1 ? Color(0xFFFF8C00) : Color(0xFFE5E6E5),
            ),
            Container(
              height: 4,
              width: 28,
              color: step >= 2 ? Color(0xFFFF8C00) : Color(0xFFE5E6E5),
            ),
            Container(
              height: 4,
              width: 28,
              color: step >= 2 ? Color(0xFFFF8C00) : Color(0xFFE5E6E5),
            ),
            Container(
              height: 4,
              width: 28,
              color: step == 4 ? Color(0xFFFF8C00) : Color(0xFFE5E6E5),
            ),
          ],
        ),
        Text(
          heading,
          style: Theme.of(context).textTheme.titleMedium!.copyWith(
                color: Color(0xFF1A1A1A),
              ),
        ),
        Row(
          spacing: 16,
          children: [
            Expanded(child: Container(height: 1, color: Color(0xFFE1E6EF))),
            Text(
              subHeading,
              style: Theme.of(context).textTheme.bodySmall!.copyWith(
                  color: Color(0xFF76BC76), fontWeight: FontWeight.w700),
            ),
            Expanded(child: Container(height: 1, color: Color(0xFFE1E6EF))),
          ],
        )
      ],
    );
  }
}
