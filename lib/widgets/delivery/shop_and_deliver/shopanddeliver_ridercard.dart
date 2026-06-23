import 'package:flutter/material.dart';
import 'package:hugeicons/hugeicons.dart';

class ShopanddeliverRidercard extends StatelessWidget {
  final bool showActions;
  final Widget? actions;
  final VoidCallback? onAccept;
  final VoidCallback? onOffer;
  final String? label;
  final String price;

  const ShopanddeliverRidercard({
    super.key,
    this.showActions = true,
    this.actions,
    this.onAccept,
    this.onOffer,
    this.label,
    this.price = '3,200',
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding:
          showActions ? const EdgeInsets.all(12) : const EdgeInsets.all(13),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFE5E6E5)),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(10),
                child: Image.asset(
                  'assets/images/avi.png',
                  height: 40,
                  width: 40,
                  fit: BoxFit.cover,
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        const Text(
                          "Alan DeLiveri",
                          style: TextStyle(
                            fontWeight: FontWeight.w500,
                            fontSize: 16,
                            height: 1.2,
                          ),
                        ),
                        const SizedBox(width: 4),
                        const HugeIcon(
                          icon: HugeIcons.strokeRoundedScooter02,
                          size: 18,
                          color: Color(0xFF76BC76),
                        ),
                      ],
                    ),
                    const SizedBox(height: 6),
                    Row(
                      children: [
                        const Text(
                          "Dispatcher",
                          style: TextStyle(
                            fontWeight: FontWeight.w400,
                            fontSize: 14,
                            height: 1.2,
                            letterSpacing: -0.001,
                            color: Colors.grey,
                          ),
                        ),
                      ],
                    )
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisAlignment: MainAxisAlignment.center,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 20, vertical: 10),
                      decoration: BoxDecoration(
                        color: Color(0xFFEFFBEF),
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(width: 1, color: Color(0xFFEFFBEF)),
                      ),
                      alignment: Alignment.center,
                      child: Text(
                        "Haggle Price",
                        style: const TextStyle(
                          fontFamily: 'Inter',
                          fontWeight: FontWeight.w600,
                          fontSize: 12,
                          color: Color(0xFF008000),
                          height: 1.2,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ),
                  ],
                ),
              )
            ],
          ),
        ],
      ),
    );
  }
}
