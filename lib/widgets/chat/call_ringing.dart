import 'dart:math';
import 'package:flutter/material.dart';
import 'package:hugeicons/hugeicons.dart';

class CallRinging extends StatefulWidget {
  final String initials;
  final String name;

  const CallRinging({
    Key? key,
    required this.initials,
    required this.name,
  }) : super(key: key);

  @override
  State<CallRinging> createState() => _CallRingingState();
}

class _CallRingingState extends State<CallRinging> {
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
                  Container(
                      width: 60,
                      height: 60,
                      decoration: BoxDecoration(
                        color: const Color(0xFFFF3B30),
                        borderRadius: BorderRadius.circular(40),
                      ),
                      child: Transform(
                        alignment: Alignment.center,
                        transform: Matrix4.rotationZ(pi / 1.3),
                        child: HugeIcon(
                          icon: HugeIcons.strokeRoundedCall,
                          size: 24,
                          color: Colors.white,
                        ),
                      )),
                  const SizedBox(height: 5),
                  const Text(
                    'Decline',
                    style: TextStyle(
                      fontSize: 10,
                      fontWeight: FontWeight.w500,
                      height: 1.2,
                    ),
                  )
                ],
              ),
              const SizedBox(width: 30),
              Column(
                children: [
                  Container(
                    width: 60,
                    height: 60,
                    decoration: BoxDecoration(
                      color: const Color(0xFF2FD159),
                      borderRadius: BorderRadius.circular(40),
                    ),
                    child: HugeIcon(
                      icon: HugeIcons.strokeRoundedCall,
                      size: 24,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 5),
                  const Text(
                    'Accept',
                    style: TextStyle(
                      fontSize: 10,
                      fontWeight: FontWeight.w500,
                      height: 1.2,
                    ),
                  )
                ],
              ),
              const SizedBox(width: 10),
            ],
          ),
        ),
      ],
    );
  }
}
