import 'package:flutter/material.dart';
import 'package:hugeicons/hugeicons.dart';
import 'package:iconsax_flutter/iconsax_flutter.dart';
import 'package:thelivry_mobile_app/generated/delivery/queries.gql.dart';
import 'package:thelivry_mobile_app/generated/schema.graphql.dart';
import 'package:thelivry_mobile_app/screens/user/delivery/rider_at_pickup.dart';
import 'package:thelivry_mobile_app/widgets/button/index.dart';
import 'package:thelivry_mobile_app/widgets/delivery/icon_text_action_card.dart';

import 'package:thelivry_mobile_app/widgets/delivery/rider_info_card.dart';

class TrackingPD extends StatefulWidget {
  final Query$GetDelivery$getDelivery delivery;
  const TrackingPD({super.key, required this.delivery});

  @override
  State<TrackingPD> createState() => _TrackingPDState();
}

class _TrackingPDState extends State<TrackingPD> {
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      mainAxisAlignment: MainAxisAlignment.center,
      spacing: 10,
      children: [
        Column(
          children: [
            IconTextActionCard(
              leadingIcon: HugeIcons.strokeRoundedScooter01,
              label: "Enroute",
              label2: "Rider is on the way to the pickup location",
              trailingIcon: HugeIcons.strokeRoundedTick02,
              isMarked: widget.delivery.status == Enum$DeliveryStatus.Enroute ||
                  widget.delivery.status == Enum$DeliveryStatus.PickUp ||
                  widget.delivery.status == Enum$DeliveryStatus.PickedUp ||
                  widget.delivery.status == Enum$DeliveryStatus.InTransit ||
                  widget.delivery.status == Enum$DeliveryStatus.ToBeDelivered ||
                  widget.delivery.status == Enum$DeliveryStatus.Delivered,
              onTap: () {},
            ),
            IconTextActionCard(
              leadingIcon: Iconsax.box_1_copy,
              label: "Picked Up",
              label2: "Your Package has been collected from the sender",
              trailingIcon: HugeIcons.strokeRoundedTick02,
              isMarked: widget.delivery.status ==
                      Enum$DeliveryStatus.PickedUp ||
                  widget.delivery.status == Enum$DeliveryStatus.InTransit ||
                  widget.delivery.status == Enum$DeliveryStatus.ToBeDelivered ||
                  widget.delivery.status == Enum$DeliveryStatus.Delivered,
              onTap: () {},
            ),
            IconTextActionCard(
              leadingIcon: HugeIcons.strokeRoundedScooter01,
              label: "In Transit",
              label2: "Rider is heading to the delivery destination",
              trailingIcon: HugeIcons.strokeRoundedTick02,
              isMarked: widget.delivery.status ==
                      Enum$DeliveryStatus.InTransit ||
                  widget.delivery.status == Enum$DeliveryStatus.ToBeDelivered ||
                  widget.delivery.status == Enum$DeliveryStatus.Delivered,
              onTap: () {},
            ),
            IconTextActionCard(
              leadingIcon: HugeIcons.strokeRoundedTick02,
              label: "Delivered",
              label2: "Package has been handed over to the recipient",
              trailingIcon: HugeIcons.strokeRoundedTick02,
              isMarked: widget.delivery.status == Enum$DeliveryStatus.Delivered,
              onTap: () {},
            ),
          ],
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
              SizedBox(width: 10), // 👈 space between texts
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
        // if (delivery.status == Enum$DeliveryStatus.AtPickUp)
        Button(
          onPressed: () {
            showModalBottomSheet(
              useSafeArea: true,
              showDragHandle: true,
              isScrollControlled: true,
              backgroundColor: Colors.white,
              context: context,
              builder: (BuildContext ctx) => Padding(
                padding: EdgeInsets.only(
                  bottom: MediaQuery.of(ctx).viewInsets.bottom,
                ),
                child: RiderAtPickup(delivery: widget.delivery),
              ),
            );
          },
          text: "Confirm your Package",
        ),
        RiderInfoCard(
          showRating: false,
          showDeliveries: true,
          deliveriesNumOrRole: 'Dispatcher',
          rating: 4.5,
          delivery: widget.delivery,
        ),
      ],
    );
  }
}
