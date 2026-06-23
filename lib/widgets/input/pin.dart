import 'package:flutter/material.dart';
import 'package:thelivry_mobile_app/widgets/input/input.dart';

class PinInput extends StatefulWidget {
  final int length;
  final ValueChanged<String> onCompleted;
  final ValueChanged<String> onChange;

  const PinInput({
    super.key,
    this.length = 6,
    required this.onCompleted,
    required this.onChange,
  });

  @override
  State<PinInput> createState() => _PinInputState();
}

class _PinInputState extends State<PinInput> {
  late List<TextEditingController> _controllers;
  late List<FocusNode> _focusNodes;

  @override
  void initState() {
    super.initState();
    _controllers = List.generate(widget.length, (_) => TextEditingController());
    _focusNodes = List.generate(widget.length, (_) => FocusNode());
  }

  @override
  void dispose() {
    for (final controller in _controllers) {
      controller.dispose();
    }
    for (final node in _focusNodes) {
      node.dispose();
    }
    super.dispose();
  }

  void _onChanged(String value, int index) {
    final currentPin = _controllers.map((c) => c.text).join();
    widget.onChange(currentPin);

    if (value.isNotEmpty) {
      if (index < widget.length - 1) {
        _focusNodes[index + 1].requestFocus();
      } else {
        _focusNodes[index].unfocus();
      }
    } else if (value.isEmpty && index > 0) {
      _focusNodes[index - 1].requestFocus();
    }

    if (currentPin.length == widget.length &&
        !_controllers.any((c) => c.text.isEmpty)) {
      widget.onCompleted(currentPin);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      spacing: 5,
      children: List.generate(widget.length, (i) {
        return SizedBox(
          key: Key(i.toString()),
          height: 45,
          width: 45,
          child: Input(
            maxLength: 1,
            underline: true,
            obscureText: false,
            focusNode: _focusNodes[i],
            textAlign: TextAlign.center,
            controller: _controllers[i],
            keyboardType: TextInputType.number,
            validator: (value) {
              if (value == null || value.trim().isEmpty) return '';
              return null;
            },
            onChanged: (value) => _onChanged(value, i),
            style: TextStyle(
              fontSize: 20,
              color: Theme.of(context).colorScheme.primary,
            ),
          ),
        );
      }),
    );
  }
}
