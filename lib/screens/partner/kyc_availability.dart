import 'package:flutter/material.dart';
import 'package:thelivry_mobile_app/widgets/partner/daytimeselector.dart';

class KycAvailability extends StatefulWidget {
  const KycAvailability({super.key});
  static const route = '/kyc-availability';

  @override
  State<KycAvailability> createState() => _KycAvailabilityState();
}

class _KycAvailabilityState extends State<KycAvailability> {
  bool isEnabled = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.chevron_left),
          onPressed: () {
            Navigator.of(context).pop();
          },
        ),
        title: Text(
          'Availability',
          style: TextStyle(
              fontWeight: FontWeight.w600,
              fontSize: 26,
              height: 1.2,
              letterSpacing: -0.002),
          textAlign: TextAlign.center,
        ),
      ),
      body: SingleChildScrollView(
        child: Container(
          padding: EdgeInsets.only(left: 16, right: 16, bottom: 60, top: 20),
          child: SafeArea(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Center(
                  child: Text(
                    'Add all the hours of your availbility',
                    style: TextStyle(
                        fontWeight: FontWeight.w500,
                        fontSize: 20,
                        color: Color(0xFF5A5E5A),
                        height: 1.2,
                        letterSpacing: -0.002),
                    textAlign: TextAlign.center,
                  ),
                ),
                SizedBox(height: 40),
                DayTimeSelector(
                  day: "Monday",
                  initialEnabled: false,
                  initialFromTime: const TimeOfDay(hour: 9, minute: 0),
                  initialToTime: const TimeOfDay(hour: 17, minute: 0),
                  onSwitchChanged: (enabled) {
                    // print("Monday enabled: $enabled");
                  },
                  onFromTimeChanged: (time) {
                    // print("From time: $time");
                  },
                  onToTimeChanged: (time) {
                    // print("To time: $time");
                  },
                ),
                SizedBox(
                  height: 10,
                ),
                DayTimeSelector(
                  day: "Tuesday",
                  initialEnabled: false,
                  initialFromTime: const TimeOfDay(hour: 9, minute: 0),
                  initialToTime: const TimeOfDay(hour: 17, minute: 0),
                  onSwitchChanged: (enabled) {
                    // print("Monday enabled: $enabled");
                  },
                  onFromTimeChanged: (time) {
                    // print("From time: $time");
                  },
                  onToTimeChanged: (time) {
                    // print("To time: $time");
                  },
                ),
                SizedBox(
                  height: 10,
                ),
                DayTimeSelector(
                  day: "Wednesday",
                  initialEnabled: false,
                  initialFromTime: const TimeOfDay(hour: 9, minute: 0),
                  initialToTime: const TimeOfDay(hour: 17, minute: 0),
                  onSwitchChanged: (enabled) {
                    // print("Monday enabled: $enabled");
                  },
                  onFromTimeChanged: (time) {
                    // print("From time: $time");
                  },
                  onToTimeChanged: (time) {
                    // print("To time: $time");
                  },
                ),
                SizedBox(
                  height: 10,
                ),
                DayTimeSelector(
                  day: "Thursday",
                  initialEnabled: false,
                  initialFromTime: const TimeOfDay(hour: 9, minute: 0),
                  initialToTime: const TimeOfDay(hour: 17, minute: 0),
                  onSwitchChanged: (enabled) {
                    // print("Monday enabled: $enabled");
                  },
                  onFromTimeChanged: (time) {
                    // print("From time: $time");
                  },
                  onToTimeChanged: (time) {
                    // print("To time: $time");
                  },
                ),
                SizedBox(
                  height: 10,
                ),
                DayTimeSelector(
                  day: "Friday",
                  initialEnabled: false,
                  initialFromTime: const TimeOfDay(hour: 9, minute: 0),
                  initialToTime: const TimeOfDay(hour: 17, minute: 0),
                  onSwitchChanged: (enabled) {
                    // print("Monday enabled: $enabled");
                  },
                  onFromTimeChanged: (time) {
                    // print("From time: $time");
                  },
                  onToTimeChanged: (time) {
                    // print("To time: $time");
                  },
                ),
                SizedBox(
                  height: 10,
                ),
                DayTimeSelector(
                  day: "Saturday",
                  initialEnabled: false,
                  initialFromTime: const TimeOfDay(hour: 9, minute: 0),
                  initialToTime: const TimeOfDay(hour: 17, minute: 0),
                  onSwitchChanged: (enabled) {
                    // print("Monday enabled: $enabled");
                  },
                  onFromTimeChanged: (time) {
                    // print("From time: $time");
                  },
                  onToTimeChanged: (time) {
                    // print("To time: $time");
                  },
                ),
                SizedBox(
                  height: 10,
                ),
                DayTimeSelector(
                  day: "Sunday",
                  initialEnabled: false,
                  initialFromTime: const TimeOfDay(hour: 9, minute: 0),
                  initialToTime: const TimeOfDay(hour: 17, minute: 0),
                  onSwitchChanged: (enabled) {
                    // print("Monday enabled: $enabled");
                  },
                  onFromTimeChanged: (time) {
                    // print("From time: $time");
                  },
                  onToTimeChanged: (time) {
                    // print("To time: $time");
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
