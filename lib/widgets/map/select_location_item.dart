import 'package:flutter/material.dart';
import 'package:hugeicons/hugeicons.dart';

class SelectLocationItem extends StatelessWidget {
  final String title;
  final String subtitle;
  final IconData icon;
  final Color iconColor;
  final void Function()? onTap;

  const SelectLocationItem({
    super.key,
    required this.title,
    required this.subtitle,
    this.icon = Icons.history,
    this.iconColor = const Color(0xFF7D827D),
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        decoration: BoxDecoration(
          border: Border(
            bottom: BorderSide(
              width: 1,
              color: Color(0xFFE5E6E5),
            ),
          ),
        ),
        child: Row(
          children: [
            HugeIcon(
              size: 24,
              color: Color(0xFF7D827D),
              icon: HugeIcons.strokeRoundedClock02,
            ),
            const SizedBox(width: 20),
            Expanded(
              child: Column(
                spacing: 10,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                          color: Color(0xFF5A5E5A),
                          height: 1,
                        ),
                  ),
                  Text(
                    subtitle,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: Theme.of(context).textTheme.bodySmall!.copyWith(
                          color: Color(0xFF7D827D),
                          height: 1,
                        ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
