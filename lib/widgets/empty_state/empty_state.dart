import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class EmptyState extends StatefulWidget {
  const EmptyState({super.key, required this.message});
  final String message;

  @override
  State<EmptyState> createState() => _EmptyStateState();
}

class _EmptyStateState extends State<EmptyState> {
  @override
  Widget build(BuildContext context) {
    return Column(
      spacing: 20,
      children: [
        SvgPicture.asset(
          'assets/images/ems.svg',
          width: 110,
          height: 120,
        ),
        SizedBox(
          width: 269,
          child: Text(
            widget.message,
            style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                  color: Color(0xFF7D827D),
                ),
            textAlign: TextAlign.center,
          ),
        )
      ],
    );
  }
}
