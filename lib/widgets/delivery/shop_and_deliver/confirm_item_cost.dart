import 'package:flutter/material.dart';
import 'package:hugeicons/hugeicons.dart';
import 'package:thelivry_mobile_app/widgets/button/index.dart';

import 'package:thelivry_mobile_app/widgets/delivery/shop_and_deliver/expandable_item_card.dart';
import 'package:thelivry_mobile_app/widgets/delivery/shop_and_deliver/grey_stopindicator_with_text.dart';
import 'package:thelivry_mobile_app/widgets/delivery/shop_and_deliver/shopanddeliver_ridercard.dart';

class ConfirmItemCost extends StatefulWidget {
  const ConfirmItemCost({super.key});

  @override
  State<ConfirmItemCost> createState() => _ConfirmItemCostState();
}

class _ConfirmItemCostState extends State<ConfirmItemCost> {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.only(top: 24, left: 20, right: 20, bottom: 48),
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisSize: MainAxisSize.min,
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
            const SizedBox(height: 20),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: const BoxDecoration(
                color: Color(0xFFFEF6EC),
                borderRadius: BorderRadius.all(Radius.circular(8)),
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  HugeIcon(
                    icon: HugeIcons.strokeRoundedInformationCircle,
                    color: Color(0xFFFF8C00),
                    size: 18,
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: const [
                        Text(
                          'Confirm prices of your items',
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                            height: 1.2,
                            color: Color(0xFFFF8C00),
                          ),
                        ),
                        SizedBox(height: 4),
                        Text(
                          'Please confirm the price of each item below before making payment',
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w400,
                            letterSpacing: -0.001,
                            height: 1.4,
                            color: Color(0xFF5A5E5A),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(
              height: 10,
            ),
            GreyStopindicatorWithText(
                number: 1, label: 'Acee supermarket, Unity road, Illy'),
            SizedBox(
              height: 10,
            ),
            ItemsCard(
              items: [
                ItemData(description: "3 Spaghetti", price: "₦4,900"),
                ItemData(description: "1 Indomie carton", price: "₦8,900"),
                ItemData(description: "1 5L power oil", price: null),
                ItemData(
                    description: "5 Pack of 1L hollandia youghurt",
                    price: "₦9,200"),
              ],
            ),
            SizedBox(
              height: 10,
            ),
            Container(
              height: 36,
              width: double.infinity,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: const Color(0xFFEFFBEF),
                borderRadius: BorderRadius.circular(12),
              ),
              padding:
                  const EdgeInsets.only(top: 8, right: 16, bottom: 8, left: 16),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: const [
                  Text(
                    "Total",
                    style: TextStyle(
                      color: Color(0xFF5A5E5A),
                      fontSize: 14,
                      height: 1.2,
                      letterSpacing: -0.001,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                  SizedBox(width: 10),
                  Text(
                    "₦29,650",
                    style: TextStyle(
                      color: Color(0xFF1A1A1A),
                      fontSize: 16,
                      height: 1.2,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(
              height: 20,
            ),
            ShopanddeliverRidercard(),
            SizedBox(
              height: 20,
            ),
            Button(
              text: 'Proceed to Payment',
              onPressed: () {},
            )
          ],
        ),
      ),
    );
  }
}
