import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:thelivry_mobile_app/widgets/button/index.dart';
import 'package:thelivry_mobile_app/widgets/partner/timepicker.dart';

class DayTimeSelector extends StatefulWidget {
  final String day;
  final bool initialEnabled;
  final TimeOfDay initialFromTime;
  final TimeOfDay initialToTime;
  final ValueChanged<bool> onSwitchChanged;
  final ValueChanged<TimeOfDay> onFromTimeChanged;
  final ValueChanged<TimeOfDay> onToTimeChanged;

  const DayTimeSelector({
    super.key,
    required this.day,
    this.initialEnabled = false,
    required this.initialFromTime,
    required this.initialToTime,
    required this.onSwitchChanged,
    required this.onFromTimeChanged,
    required this.onToTimeChanged,
  });

  @override
  State<DayTimeSelector> createState() => _DayTimeSelectorState();
}

class _DayTimeSelectorState extends State<DayTimeSelector> {
  late bool isEnabled;
  late TimeOfDay fromTime;
  late TimeOfDay toTime;

  @override
  void initState() {
    super.initState();
    isEnabled = widget.initialEnabled;
    fromTime = widget.initialFromTime;
    toTime = widget.initialToTime;
  }

  String _formatTime(TimeOfDay time) {
    final now = DateTime.now();
    final dateTime =
        DateTime(now.year, now.month, now.day, time.hour, time.minute);
    return DateFormat('h:mm a').format(dateTime);
  }

  void _showTimePicker(bool isFrom) {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        return TimePickerBottomSheet(
          initialTime: isFrom ? fromTime : toTime,
          onTimeSelected: (time) {
            setState(() {
              if (isFrom) {
                fromTime = time;
                widget.onFromTimeChanged(time);
              } else {
                toTime = time;
                widget.onToTimeChanged(time);
              }
            });
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(width: 1, color: const Color(0xFFE5E6E5)),
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withValues(alpha: 0.2),
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Day & Switch
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                widget.day,
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w500,
                ),
              ),
              Switch(
                inactiveThumbColor: Color(0xFF7D827D),
                inactiveTrackColor: Color(0xFFFFFFFF),
                value: isEnabled,
                onChanged: (val) {
                  setState(() => isEnabled = val);
                  widget.onSwitchChanged(val);
                },
              ),
            ],
          ),
          const SizedBox(height: 12),

          // From & To times
          Row(
            children: [
              // From
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      "From",
                      style: TextStyle(
                        fontWeight: FontWeight.w400,
                        fontSize: 14,
                      ),
                    ),
                    const SizedBox(height: 10),
                    GestureDetector(
                      onTap: isEnabled ? () => _showTimePicker(true) : null,
                      child: Container(
                        height: 60,
                        width: double.infinity,
                        decoration: BoxDecoration(
                          color: const Color(0xFFF5F5F5),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        padding: const EdgeInsets.symmetric(
                            vertical: 20, horizontal: 24),
                        child: Text(
                          _formatTime(fromTime),
                          style: TextStyle(
                            fontSize: 18,
                            color: isEnabled
                                ? Colors.black
                                : const Color(0xFFA7AAA7),
                            decoration: TextDecoration.none,
                          ),
                        ),
                      ),
                    )
                  ],
                ),
              ),

              const SizedBox(width: 15),

              // To
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      "To",
                      style: TextStyle(
                        fontWeight: FontWeight.w400,
                        fontSize: 14,
                      ),
                    ),
                    const SizedBox(height: 10),
                    GestureDetector(
                      onTap: isEnabled ? () => _showTimePicker(false) : null,
                      child: Container(
                        height: 60,
                        width: double.infinity, // 🔹 Makes it fill horizontally
                        decoration: BoxDecoration(
                          color: const Color(0xFFF5F5F5),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        padding: const EdgeInsets.symmetric(
                            vertical: 20, horizontal: 24),
                        child: Text(
                          _formatTime(toTime),
                          style: TextStyle(
                            fontSize: 18,
                            color: isEnabled
                                ? Colors.black
                                : const Color(0xFFA7AAA7),
                            decoration: TextDecoration.none,
                          ),
                        ),
                      ),
                    )
                  ],
                ),
              ),
            ],
          ), // Extra buttons when enabled
          if (isEnabled) ...[
            const SizedBox(height: 16),
            Column(
              crossAxisAlignment:
                  CrossAxisAlignment.stretch, // make buttons full width
              children: [
                Button(
                  text: "Save Settings",
                  onPressed: () {},
                ),
                const SizedBox(height: 20),
                Center(
                  child: const Text(
                    "Apply to Settings to All",
                    style: TextStyle(
                        color: Color(0xFFFF8C00),
                        fontSize: 18,
                        fontWeight: FontWeight.w600),
                  ),
                ),
              ],
            )
          ]
        ],
      ),
    );
  }
}
