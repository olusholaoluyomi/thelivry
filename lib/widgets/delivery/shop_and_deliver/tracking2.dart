import 'package:flutter/material.dart';
import 'package:hugeicons/hugeicons.dart';
import 'package:thelivry_mobile_app/widgets/button/index.dart';
import 'package:thelivry_mobile_app/widgets/delivery/icon_text_action_card.dart';

import 'package:thelivry_mobile_app/widgets/delivery/rider_info_card.dart';

class Tracking2 extends StatefulWidget {
  const Tracking2({super.key});

  @override
  State<Tracking2> createState() => _Tracking2State();
}

class _Tracking2State extends State<Tracking2> {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.only(top: 24, left: 20, right: 20, bottom: 48),
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.center,
          mainAxisSize: MainAxisSize.min,
          children: [
            SizedBox(height: 10),
            SizedBox(
              height: 10,
            ),
            IconTextActionCard(
              leadingIcon: HugeIcons.strokeRoundedScooter01,
              label: "Enroute",
              label2: "Rider is on the way to the first stop",
              trailingIcon: HugeIcons.strokeRoundedTick02,
              isMarked: true,
              onTap: () {},
            ),
            IconTextActionCard(
              leadingIcon: HugeIcons.strokeRoundedLocation06,
              label: "Arrived at first stop",
              label2: "Rider has arrived. Item costs will be confirmed",
              trailingIcon: HugeIcons.strokeRoundedTick02,
              isSkipped: true,
              onTap: () {},
            ),
            IconTextActionCard(
              leadingIcon: HugeIcons.strokeRoundedShoppingCart01,
              label: "Shopping Complete (First Stop)",
              label2: "Items picked up from the first stop",
              trailingIcon: HugeIcons.strokeRoundedTick02,
              isMarked: true,
              onTap: () {},
            ),
            IconTextActionCard(
              leadingIcon: HugeIcons.strokeRoundedScooter01,
              label: "Enroute",
              label2: "Heading to the second stop",
              trailingIcon: HugeIcons.strokeRoundedTick02,
              isMarked: true,
              onTap: () {},
            ),
            IconTextActionCard(
              leadingIcon: HugeIcons.strokeRoundedLocation06,
              label: "Arrived at second stop",
              label2: "Rider has arrived. Item costs will be confirmed",
              trailingIcon: HugeIcons.strokeRoundedTick02,
              isMarked: true,
              onTap: () {},
            ),
            IconTextActionCard(
              leadingIcon: HugeIcons.strokeRoundedShoppingCart01,
              label: "Shopping Complete (Second Stop)",
              label2: "Items picked up from the second stop",
              trailingIcon: HugeIcons.strokeRoundedTick02,
              isMarked: true,
              onTap: () {},
            ),
            IconTextActionCard(
              leadingIcon: HugeIcons.strokeRoundedScooter01,
              label: "Enroute to Destination",
              label2: "Rider is on the way to deliver your items",
              isMarked: true,
              trailingIcon: HugeIcons.strokeRoundedTick02,
              onTap: () {},
            ),
            IconTextActionCard(
              leadingIcon: HugeIcons.strokeRoundedLocation06,
              label: "Arrived at destination",
              label2: "Rider has arrived at delivery destination ",
              isSkipped: true,
              trailingIcon: HugeIcons.strokeRoundedTick02,
              onTap: () {},
            ),
            IconTextActionCard(
              leadingIcon: HugeIcons.strokeRoundedTick02,
              label: "Delivered",
              isMarked: true,
              label2: "Package has been handed over to the recipient",
              trailingIcon: HugeIcons.strokeRoundedTick02,
              onTap: () {},
            ),
            SizedBox(
              height: 10,
            ),
            Container(
              height: 36,
              width: double.infinity,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: const Color(0xFFFEF6EC),
                borderRadius: BorderRadius.circular(16),
              ),
              padding: const EdgeInsets.symmetric(horizontal: 12),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: const [
                  Text(
                    "Package delivery in",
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
                    "30-45 mins",
                    style: TextStyle(
                      color: Color(0xFFFF8C00),
                      fontSize: 14,
                      height: 1.2,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 10),
            // RiderInfoCard(
            //   showCall: true,
            //   showMessage: false,
            //   showRating: false,
            //   showDeliveries: true,
            //   deliveriesNumOrRole: 'Dispatcher',
            //   rating: 4.5,
            // ),
            SizedBox(
              height: 30,
            ),
            Button(text: 'Skip this stop', onPressed: () {}),
          ],
        ),
      ),
    );
  }
}
