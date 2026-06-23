import 'dart:io' show Platform;
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:thelivry_mobile_app/widgets/button/index.dart';

class PlatformDatePicker extends StatefulWidget {
  const PlatformDatePicker({
    super.key,
    this.child,
    required this.onSelect,
  });
  final Widget? child;
  final void Function(DateTime selected) onSelect;

  @override
  State<PlatformDatePicker> createState() => _PlatformDatePickerState();
}

class _PlatformDatePickerState extends State<PlatformDatePicker> {
  DateTime _selectedDate = DateTime.now();

  Future<void> _pickDate() async {
    if (Platform.isIOS) {
      _showCupertinoDatePicker();
    } else {
      _showMaterialDatePicker();
    }
  }

  // Android (Material)
  Future<void> _showMaterialDatePicker() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _selectedDate,
      firstDate: DateTime(1900),
      lastDate: DateTime(2100),
    );

    if (picked != null) {
      setState(() {
        _selectedDate = picked;
      });
      widget.onSelect(picked);
    }
  }

  // iOS (Cupertino)
  void _showCupertinoDatePicker() {
    showCupertinoModalPopup(
      context: context,
      builder: (_) => Container(
        height: 350,
        padding: EdgeInsets.symmetric(horizontal: 16),
        color: CupertinoColors.systemBackground.resolveFrom(context),
        child: Column(
          children: [
            SizedBox(
              height: 250,
              child: CupertinoDatePicker(
                mode: CupertinoDatePickerMode.date,
                initialDateTime: _selectedDate,
                onDateTimeChanged: (DateTime newDate) {
                  _selectedDate = newDate; // don't call setState immediately
                },
              ),
            ),
            Button(
              text: 'Done',
              onPressed: () {
                setState(() {}); // updates with new selected date
                widget.onSelect(_selectedDate);
                Navigator.of(context).pop();
              },
            )
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: _pickDate,
      child: widget.child,
    );
  }
}
