import 'package:flutter/material.dart';
import 'package:thelivry_mobile_app/widgets/delivery/shop_and_deliver/confirm_item_cost.dart';

import 'package:thelivry_mobile_app/widgets/delivery/shop_and_deliver/grey_stopindicator_with_text.dart';

class WaitingForItemPrice extends StatefulWidget {
  const WaitingForItemPrice({super.key});

  @override
  State<WaitingForItemPrice> createState() => _WaitingForItemState();
}

class _WaitingForItemState extends State<WaitingForItemPrice> {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.only(top: 24, left: 20, right: 20, bottom: 48),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 10),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Expanded(
                child: Text(
                  "Confirm items cost",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontWeight: FontWeight.w500,
                    fontSize: 20,
                    height: 1.2,
                    letterSpacing: -0.002,
                  ),
                ),
              ),
              GestureDetector(
                onTap: () => Navigator.pop(context),
                child: const Icon(Icons.close, size: 20),
              ),
            ],
          ),
          SizedBox(
            height: 30,
          ),
          GestureDetector(
            onTap: () {
              Navigator.of(context).pop();
              showModalBottomSheet(
                backgroundColor: Colors.white,
                isScrollControlled: true,
                context: context,
                builder: (_) => ConfirmItemCost(),
              );
            },
            child: GreyStopindicatorWithText(
                number: 1, label: 'Acee supermarket, Unity road, Illy'),
          ),
          SizedBox(
            height: 10,
          ),
          Container(
            height: 54,
            width: double.infinity,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: Color(0xFFF5F5F5),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Padding(
              padding: const EdgeInsets.only(
                  top: 12.0, right: 16.0, left: 16.0, bottom: 12.0),
              child: const Text(
                "Waiting for rider to confirm all item prices, this shouldn’t take long",
                style: TextStyle(
                  color: Colors.black87,
                  fontSize: 14,
                  height: 1.4,
                  letterSpacing: -0.001,
                  fontWeight: FontWeight.w400,
                ),
                textAlign: TextAlign.center,
                overflow: TextOverflow.visible,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
