import 'package:flutter/material.dart';
import 'package:hugeicons/hugeicons.dart';

class CallDialog extends StatefulWidget {
  final String initials;
  final String name;

  const CallDialog({
    Key? key,
    required this.initials,
    required this.name,
  }) : super(key: key);

  @override
  State<CallDialog> createState() => _CallDialogState();
}

class _CallDialogState extends State<CallDialog> {
  bool isMuted1 = false;
  bool isMuted2 = false;

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(24),
      ),
      titlePadding: const EdgeInsets.only(top: 40),
      title: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          CircleAvatar(
            radius: 36,
            backgroundColor: Color(0xFFF5F5F5),
            child: Text(
              widget.initials,
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
          ),
          const SizedBox(height: 10),
          Text(
            widget.name,
            style: TextStyle(
              fontSize: 13.63,
              fontFamily: 'Inter',
              fontWeight: FontWeight.w600,
              height: 1.2,
              letterSpacing: -0.002,
            ),
          ),
          const SizedBox(height: 5),
          const Text(
            'Ringing',
            style: TextStyle(
              fontSize: 10,
              fontFamily: 'Inter',
              fontWeight: FontWeight.w400,
              height: 1.2,
              letterSpacing: -0.001,
              color: Color(0xFF7D827D),
            ),
          ),
        ],
      ),
      actions: [
        const SizedBox(height: 100),
        Padding(
          padding: const EdgeInsets.only(bottom: 15),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Column(
                children: [
                  GestureDetector(
                    onTap: () {
                      setState(() {
                        isMuted1 = !isMuted1;
                      });
                    },
                    child: Container(
                      width: 30,
                      height: 30,
                      decoration: BoxDecoration(
                        color: isMuted1
                            ? const Color(0xFFF5F5F5)
                            : const Color(0xFF5A5E5A),
                        borderRadius: BorderRadius.circular(40),
                      ),
                      child: Center(
                        child: HugeIcon(
                          icon: HugeIcons.strokeRoundedMicOff02,
                          color: isMuted1
                              ? const Color(0xFF5A5E5A)
                              : const Color(0xFFF5F5F5),
                          size: 13,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 10),
                  const Text(
                    'Mute',
                    style: TextStyle(
                      fontSize: 10,
                      fontWeight: FontWeight.w500,
                      height: 1.2,
                    ),
                  )
                ],
              ),
              const SizedBox(width: 10),
              Column(
                children: [
                  Container(
                    width: 60,
                    height: 60,
                    decoration: BoxDecoration(
                      color: const Color(0xFFFF3B30),
                      borderRadius: BorderRadius.circular(40),
                    ),
                    child: const Icon(
                      Icons.close,
                      color: Colors.white,
                      size: 18,
                    ),
                  ),
                  const SizedBox(height: 5),
                  const Text(
                    'End call',
                    style: TextStyle(
                      fontSize: 10,
                      fontWeight: FontWeight.w500,
                      height: 1.2,
                    ),
                  )
                ],
              ),
              const SizedBox(width: 10),
              Column(
                children: [
                  GestureDetector(
                    onTap: () {
                      setState(() {
                        isMuted2 = !isMuted2;
                      });
                    },
                    child: Container(
                      width: 30,
                      height: 30,
                      decoration: BoxDecoration(
                        color: isMuted2
                            ? const Color(0xFFF5F5F5)
                            : const Color(0xFF5A5E5A),
                        borderRadius: BorderRadius.circular(40),
                      ),
                      child: Center(
                        child: HugeIcon(
                          icon: HugeIcons.strokeRoundedVolumeHigh,
                          color: isMuted2
                              ? const Color(0xFF5A5E5A)
                              : const Color(0xFFF5F5F5),
                          size: 13,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 10),
                  const Text(
                    'Speaker',
                    style: TextStyle(
                      fontSize: 10,
                      fontWeight: FontWeight.w500,
                      height: 1.2,
                    ),
                  )
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }
}
