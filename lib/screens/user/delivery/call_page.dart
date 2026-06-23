import 'package:flutter/material.dart';
import 'package:hugeicons/hugeicons.dart';

class CallPage extends StatefulWidget {
  const CallPage({super.key});

  @override
  State<CallPage> createState() => _CallPageState();
}

class _CallPageState extends State<CallPage> {
  bool isMuted = false;
  bool isMuted2 = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          const SizedBox(height: 0),
          const Column(
            children: [
              CircleAvatar(
                radius: 40,
                backgroundColor: Colors.grey,
                child: Icon(Icons.person, size: 50, color: Colors.white),
              ),
              SizedBox(height: 16),
              Text(
                "John Doe",
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
              ),
              SizedBox(height: 8),
              Text(
                "Calling...",
                style: TextStyle(
                  fontSize: 16,
                  color: Colors.grey,
                ),
              ),
            ],
          ),
          Padding(
            padding: const EdgeInsets.only(bottom: 150),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                GestureDetector(
                  onTap: () {
                    setState(() {
                      isMuted = !isMuted;
                    });
                  },
                  child: Container(
                    width: 52,
                    height: 52,
                    decoration: BoxDecoration(
                      color: isMuted ? Color(0xFF5A5E5A) : Color(0xFFF5F5F5),
                      borderRadius: BorderRadius.circular(40),
                    ),
                    child: Center(
                      child: HugeIcon(
                        icon: HugeIcons.strokeRoundedMicOff02,
                        color: isMuted ? Color(0xFFF5F5F5) : Color(0xFF5A5E5A),
                        size: 24,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 30),
                Container(
                  width: 72,
                  height: 72,
                  decoration: BoxDecoration(
                    color: const Color(0xFFFF3B30),
                    borderRadius: BorderRadius.circular(40),
                  ),
                  child: const Icon(Icons.close, color: Colors.white, size: 32),
                ),
                const SizedBox(width: 30),
                Container(
                  width: 52,
                  height: 52,
                  decoration: BoxDecoration(
                    color: isMuted2 ? Color(0xFF5A5E5A) : Color(0xFFF5F5F5),
                    borderRadius: BorderRadius.circular(40),
                  ),
                  child: Center(
                    child: HugeIcon(
                      icon: HugeIcons.strokeRoundedVolumeHigh,
                      color: isMuted2 ? Color(0xFFF5F5F5) : Color(0xFF5A5E5A),
                      size: 24,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// TODO - to be used file call page
