import 'dart:async';
import 'package:flutter/material.dart';

class GreenCircleTimer extends StatefulWidget {
  const GreenCircleTimer({super.key});

  @override
  State<GreenCircleTimer> createState() => _GreenCircleTimerState();
}

class _GreenCircleTimerState extends State<GreenCircleTimer> {
  int seconds = 60; // start at 60
  Timer? timer;

  @override
  void initState() {
    super.initState();
    startTimer();
  }

  void startTimer() {
    timer = Timer.periodic(const Duration(seconds: 1), (t) {
      if (seconds > 0) {
        setState(() {
          seconds--;
        });
      } else {
        t.cancel();
      }
    });
  }

  String get timerText {
    int min = seconds ~/ 60;
    int sec = seconds % 60;
    return "$min:${sec.toString().padLeft(2, '0')}";
  }

  @override
  void dispose() {
    timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    double progress = seconds / 60; // percentage left

    return SizedBox(
      width: 80,
      height: 80,
      child: Stack(
        alignment: Alignment.center,
        children: [
          // Circular progress
          CircularProgressIndicator(
            value: progress,
            strokeWidth: 2,
            color: Color(0xFF76BC76),
            backgroundColor: Colors.green.withValues(alpha: 0.2),
          ),
          // Countdown text
          Text(
            timerText,
            textAlign: TextAlign.center,
            style: const TextStyle(
              color: Colors.green,
              fontFamily: 'Inter',
              fontWeight: FontWeight.w500, // Medium
              fontSize: 10, // readable size
              height: 1.4, // 140%
              letterSpacing: -0.14, // -1% of 14
            ),
          ),
        ],
      ),
    );
  }
}
