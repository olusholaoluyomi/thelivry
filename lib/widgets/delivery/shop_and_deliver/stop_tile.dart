import 'package:flutter/material.dart';

class StopTile extends StatelessWidget {
  final int number;
  final String location;
  final String address;
  final bool isFinal;
  final VoidCallback? onEdit;

  const StopTile({
    super.key,
    required this.number,
    required this.location,
    required this.address,
    this.isFinal = false,
    this.onEdit,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Column(
          children: [
            isFinal
                ? Container(
                    width: 12,
                    height: 12,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: const Color(0xFF008000),
                        width: 3,
                      ),
                    ),
                  )
                : Container(
                    width: 20,
                    height: 20,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: const Color(0xFF76BC76),
                      borderRadius: BorderRadius.circular(4),
                    ),
                    child: Text(
                      "$number",
                      style: const TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                  ),
            if (!isFinal) ...[
              const SizedBox(height: 5),
              Container(
                width: 4,
                height: 4,
                decoration: const BoxDecoration(
                  color: Color(0xFFA7AAA7),
                  shape: BoxShape.circle,
                ),
              ),
              const SizedBox(height: 5),
              Container(
                width: 4,
                height: 4,
                decoration: const BoxDecoration(
                  color: Color(0xFFA7AAA7),
                  shape: BoxShape.circle,
                ),
              ),
              const SizedBox(height: 5),
              Container(
                width: 4,
                height: 4,
                decoration: const BoxDecoration(
                  color: Color(0xFFA7AAA7),
                  shape: BoxShape.circle,
                ),
              ),
            ],
          ],
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.only(bottom: 5.0),
                      child: Text(
                        location,
                        style: const TextStyle(
                          fontSize: 14,
                          height: 1.2,
                          letterSpacing: -0.001,
                          color: Color(0xFF7D827D),
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                    ),
                  ),
                  if (number == 1 && onEdit != null)
                    GestureDetector(
                      onTap: onEdit,
                      child: const Text(
                        "Edit details",
                        style: TextStyle(
                          decorationColor: Colors.orange,
                          fontSize: 15,
                          height: 1.4,
                          fontWeight: FontWeight.w500,
                          letterSpacing: -0.001,
                          color: Colors.orange,
                          decoration: TextDecoration.underline,
                        ),
                      ),
                    ),
                ],
              ),
              const SizedBox(height: 10),
              Text(
                address,
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w400,
                  height: 1.4,
                  letterSpacing: -0.001,
                  color: Color(0xFF1A1A1A),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
