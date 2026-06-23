import 'package:flutter/material.dart';

class NumberCubes extends StatelessWidget {
  final List<int> numbers;

  const NumberCubes({super.key, required this.numbers})
      : assert(numbers.length == 4, 'Must provide exactly 4 numbers');

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: List.generate(numbers.length, (index) {
        BorderRadius borderRadius = BorderRadius.zero;

        // First box: round left corners
        if (index == 0) {
          borderRadius = const BorderRadius.only(
            topLeft: Radius.circular(8),
            bottomLeft: Radius.circular(8),
          );
        }
        // Last box: round right corners
        else if (index == numbers.length - 1) {
          borderRadius = const BorderRadius.only(
            topRight: Radius.circular(8),
            bottomRight: Radius.circular(8),
          );
        }

        return Container(
          width: 44,
          height: 44,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: borderRadius,
            border: Border(
              top: const BorderSide(color: Color(0xFFE5E6E5), width: 1),
              bottom: const BorderSide(color: Color(0xFFE5E6E5), width: 1),
              left: index == 0
                  ? const BorderSide(color: Color(0xFFE5E6E5), width: 1)
                  : BorderSide.none,
              right: const BorderSide(color: Color(0xFFE5E6E5), width: 1),
            ),
          ),
          alignment: Alignment.center,
          child: Text(
            "${numbers[index]}",
            style: const TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.w600,
              color: Color(0xFF333333),
            ),
          ),
        );
      }),
    );
  }
}
