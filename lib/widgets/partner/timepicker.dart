import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:thelivry_mobile_app/widgets/button/index.dart';

class TimePickerBottomSheet extends StatefulWidget {
  final TimeOfDay initialTime;
  final ValueChanged<TimeOfDay> onTimeSelected;

  const TimePickerBottomSheet({
    super.key,
    required this.initialTime,
    required this.onTimeSelected,
  });

  @override
  TimePickerBottomSheetState createState() => TimePickerBottomSheetState();
}

class TimePickerBottomSheetState extends State<TimePickerBottomSheet> {
  late TimeOfDay selectedTime;

  @override
  void initState() {
    super.initState();
    selectedTime = widget.initialTime;
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 379,
      padding: EdgeInsets.all(16),
      child: Column(
        children: [
          Text(
            "Set Time",
            style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w500,
                height: 1.2,
                letterSpacing: -0.001),
          ),
          Expanded(
            child: CupertinoDatePicker(
              mode: CupertinoDatePickerMode.time,
              initialDateTime: DateTime(
                0,
                0,
                0,
                selectedTime.hour,
                selectedTime.minute,
              ),
              use24hFormat: false,
              onDateTimeChanged: (DateTime newTime) {
                setState(() {
                  selectedTime = TimeOfDay.fromDateTime(newTime);
                });
              },
            ),
          ),
          Button(
              text: 'Done',
              onPressed: () {
                widget.onTimeSelected(selectedTime);
                Navigator.pop(context);
              })
        ],
      ),
    );
  }
}
