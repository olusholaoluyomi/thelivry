import 'package:flutter/material.dart';
import 'package:thelivry_mobile_app/widgets/input/input.dart';

class DualInputRow extends StatelessWidget {
  final String firstHint;
  final String secondHint;
  final String? initialValueQty;
  final String? initialValueItm;
  final void Function(String?)? onSavedQty;
  final void Function(String?)? onSavedItm;

  const DualInputRow({
    super.key,
    required this.firstHint,
    required this.secondHint,
    this.onSavedQty,
    this.onSavedItm,
    this.initialValueQty,
    this.initialValueItm,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      spacing: 10,
      children: [
        Expanded(
          flex: 1,
          child: Input(
            hintText: firstHint,
            initialValue: initialValueQty,
            keyboardType: TextInputType.number,
            onSaved: onSavedQty,
            validator: (value) {
              if (value == null || value.isEmpty) {
                return 'Required';
              }
              return null;
            },
          ),
        ),
        Expanded(
          flex: 3,
          child: Input(
            hintText: secondHint,
            initialValue: initialValueItm,
            onSaved: onSavedItm,
            validator: (value) {
              if (value == null || value.isEmpty || value.trim().length <= 1) {
                return 'Required';
              }
              return null;
            },
          ),
        ),
      ],
    );
  }
}
