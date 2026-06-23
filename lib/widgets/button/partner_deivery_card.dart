import 'package:flutter/material.dart';
import 'package:hugeicons/hugeicons.dart';
import 'package:iconsax_flutter/iconsax_flutter.dart';
import 'package:percent_indicator/circular_percent_indicator.dart';
import 'package:thelivry_mobile_app/generated/delivery/queries.gql.dart';
import 'package:thelivry_mobile_app/generated/schema.graphql.dart';
import 'package:thelivry_mobile_app/screens/partner/delivery/details.dart';

class PartnerDeliveryCard extends StatelessWidget {
  final Query$GetAllDeliveries$getAllDeliveries$items delivery;
  const PartnerDeliveryCard({super.key, required this.delivery});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (ctx) => PartnerDeliveryDetailsScreen(
              deliveryId: delivery.deliveryId,
            ),
          ),
        );
      },
      child: Container(
        padding: const EdgeInsets.all(16),
        child: Row(
          spacing: 16,
          children: [
            Expanded(
              child: Column(
                spacing: 4,
                children: [
                  Row(
                    spacing: 12,
                    children: [
                      CircleAvatar(
                        radius: 24,
                        backgroundColor: Color(0xFFF5F5F5),
                        child: Text(
                          '${delivery.user.firstName.split('')[0]}${delivery.user.lastName.split('')[0]}',
                          style: Theme.of(context).textTheme.bodySmall,
                        ),
                      ),
                      Column(
                        spacing: 6,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            spacing: 8,
                            children: [
                              Text(
                                "${delivery.user.firstName} ${delivery.user.lastName}",
                                style: Theme.of(context)
                                    .textTheme
                                    .bodyLarge!
                                    .copyWith(fontWeight: FontWeight.w500),
                              ),
                              const HugeIcon(
                                icon: HugeIcons.strokeRoundedScooter02,
                                color: Color(0xFF76BC76),
                                size: 18,
                              ),
                            ],
                          ),
                          Row(
                            spacing: 4,
                            children: [
                              const Icon(
                                Icons.star,
                                color: Color(0xFFFDC500),
                                size: 16,
                              ),
                              Text(
                                "4.8",
                                style: Theme.of(context)
                                    .textTheme
                                    .bodyMedium!
                                    .copyWith(
                                      color: Color(0xFF7D827D),
                                    ),
                              ),
                            ],
                          ),
                        ],
                      )
                    ],
                  ),
                  Column(
                    spacing: 12,
                    children: [
                      Row(
                        spacing: 8,
                        children: [
                          Row(
                            spacing: 4,
                            children: [
                              Icon(
                                Iconsax.flash,
                                color: Theme.of(context).colorScheme.primary,
                                size: 16,
                              ),
                              Text(
                                "Instant",
                                style: Theme.of(context)
                                    .textTheme
                                    .bodySmall!
                                    .copyWith(
                                      color: Color(0xFF7D827D),
                                    ),
                              ),
                            ],
                          ),
                          Row(
                            spacing: 4,
                            children: [
                              Icon(
                                Iconsax.box,
                                color: Color(0xFF7D827D),
                                size: 16,
                              ),
                              Text(
                                delivery.type ==
                                        Enum$DeliveryType.PackageDelivery
                                    ? "Package Delivery"
                                    : "Shop and Delivery",
                                style: Theme.of(context)
                                    .textTheme
                                    .bodyMedium!
                                    .copyWith(
                                      color: Color(0xFF7D827D),
                                    ),
                              ),
                            ],
                          )
                        ],
                      ),
                      // Row(
                      //   spacing: 6,
                      //   children: [
                      //     HugeIcon(
                      //       icon: HugeIcons.strokeRoundedCash02,
                      //       color: Color(0xFF76BC76),
                      //       size: 20,
                      //     ),
                      //     Text(
                      //       "N4,000",
                      //       style: Theme.of(context)
                      //           .textTheme
                      //           .bodyLarge!
                      //           .copyWith(fontWeight: FontWeight.w500),
                      //     ),
                      //   ],
                      // ),
                    ],
                  )
                ],
              ),
            ),
            // CircularPercentIndicator(
            //   radius: 20.0,
            //   lineWidth: 3.0,
            //   percent: 25 / 60,
            //   center: const Text(
            //     "0:25",
            //     style: TextStyle(
            //       fontSize: 12,
            //       color: Colors.green,
            //       fontWeight: FontWeight.w600,
            //     ),
            //   ),
            //   progressColor: Colors.green,
            //   backgroundColor: Colors.green.withValues(alpha: 0.2),
            //   circularStrokeCap: CircularStrokeCap.round,
            // ),
            const Icon(Icons.chevron_right, color: Color(0xFF7D827D)),
          ],
        ),
      ),
    );
  }
}
