import 'package:flutter/material.dart';
import 'package:hugeicons/hugeicons.dart';

class UploadCard extends StatelessWidget {
  final VoidCallback onTap;
  final String uploadImageText;
  const UploadCard({
    super.key,
    required this.uploadImageText,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: const Color(0xFFF5F5F5),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(
          color: const Color(0xFF7D827D),
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              HugeIcon(
                icon: HugeIcons.strokeRoundedAlbum02,
                size: 24.0,
                color: Colors.green,
              ),
              const SizedBox(width: 8),
              Text(
                uploadImageText,
                style: const TextStyle(
                  fontSize: 16,
                  color: Colors.black87,
                ),
              ),
            ],
          ),
          GestureDetector(
            onTap: onTap,
            child: HugeIcon(
              icon: HugeIcons.strokeRoundedCancel01,
              size: 24.0,
              color: Colors.grey,
            ),
          ),
        ],
      ),
    );
  }
}
