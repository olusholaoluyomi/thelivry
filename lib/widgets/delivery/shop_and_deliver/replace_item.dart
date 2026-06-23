import 'package:flutter/material.dart';
import 'package:thelivry_mobile_app/widgets/button/index.dart';

import 'package:thelivry_mobile_app/widgets/input/input.dart';
import 'package:thelivry_mobile_app/widgets/delivery/shop_and_deliver/dual_input_row.dart';
import 'package:thelivry_mobile_app/widgets/delivery/shop_and_deliver/grey_stopindicator_with_text.dart';

class ReplaceItem extends StatefulWidget {
  const ReplaceItem({super.key});

  @override
  State<ReplaceItem> createState() => _ReplaceItemState();
}

class _ReplaceItemState extends State<ReplaceItem> {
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
                  "Replace item",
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
          const SizedBox(height: 30),
          GreyStopindicatorWithText(
              number: 1, label: 'Acee supermarket, Unity road, Illy'),
          SizedBox(
            height: 10,
          ),
          const Text(
            'Item',
            style: TextStyle(
              fontWeight: FontWeight.w500,
              fontSize: 16,
              height: 1.4,
              letterSpacing: -0.001,
            ),
          ),
          SizedBox(
            height: 10,
          ),
          DualInputRow(firstHint: '1', secondHint: '5L power oil'),
          const Text(
            'Additional note',
            style: TextStyle(
              fontWeight: FontWeight.w500,
              fontSize: 16,
              height: 1.4,
              letterSpacing: -0.001,
            ),
          ),
          SizedBox(
            height: 10,
          ),
          Input(
            maxLines: 4,
          ),
          SizedBox(
            height: 20,
          ),
          Button(
            text: 'Done',
            onPressed: () {
              Navigator.of(context).pop();
            },
          )
        ],
      ),
    );
  }
}
