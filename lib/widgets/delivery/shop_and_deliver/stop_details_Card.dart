import 'package:flutter/material.dart';
import 'package:thelivry_mobile_app/widgets/delivery/shop_and_deliver/stop_card.dart';

class StopDetailsCard extends StatelessWidget {
  final String stopTitle;
  final List<String> items;
  final String? additionalNote;

  const StopDetailsCard({
    super.key,
    required this.stopTitle,
    required this.items,
    this.additionalNote,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(6, 10, 6, 6),
      decoration: BoxDecoration(
        color: const Color(0xFFF5F5F5),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        spacing: 8,
        children: [
          Text(
            stopTitle,
            style: const TextStyle(
              fontSize: 14,
              height: 1.2,
              fontWeight: FontWeight.w500,
              color: Color(0xFF7D827D),
            ),
          ),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
            ),
            child: StopCard(items: items),
          ),
          if (additionalNote != null && additionalNote!.isNotEmpty)
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                spacing: 12,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    "Additional note",
                    style: TextStyle(
                      fontSize: 14,
                      height: 1.2,
                      fontWeight: FontWeight.w500,
                      color: Color(0xFF7D827D),
                    ),
                  ),
                  Text(
                    additionalNote!,
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w400,
                      height: 1.4,
                      color: Color(0xFF1A1A1A),
                      letterSpacing: -0.001,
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
