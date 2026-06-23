import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:thelivry_mobile_app/generated/delivery/queries.gql.dart';
import 'package:thelivry_mobile_app/providers/home.dart';
import 'package:thelivry_mobile_app/screens/user/delivery/ongoing.dart';

class DeliveryPartner extends ConsumerWidget {
  const DeliveryPartner({
    super.key,
    this.toPage = false,
    this.title,
    required this.items,
  });
  final bool? toPage;
  final String? title;
  final List<Query$GetAllPartnerDeliveries$getAllPartnerDeliveries$items> items;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Column(
      spacing: 10,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              title ?? 'Ongoing deliveries'.toUpperCase(),
              style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                    color: Color(0xFF7D827D),
                  ),
            ),
            if (toPage!)
              GestureDetector(
                onTap: () {
                  ref.watch(selectedIndexProvider.notifier).set(1);
                  ref.watch(selectedDeliveryTabProvider.notifier).set(false);
                },
                child: Text(
                  'See all',
                  style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                        color: Theme.of(context).colorScheme.primary,
                        fontWeight: FontWeight.w600,
                      ),
                ),
              ),
          ],
        ),
        ListView.separated(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: items.length,
          separatorBuilder: (_, __) => const SizedBox(height: 10),
          itemBuilder: (context, index) {
            final el = items[index];
            return GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (ctx) => OngoingDeliveryScreen(
                      deliveryId: el.deliveryId,
                    ),
                  ),
                );
              },
              child: Container(
                key: Key(el.id),
                padding: EdgeInsets.all(16),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                    width: 1,
                    color: Color(0xFFE5E6E5),
                  ),
                  gradient: LinearGradient(
                    begin: Alignment(0.0, -1.0),
                    end: Alignment(0.0, 1.0),
                    transform: GradientRotation(0.95 * 3.1415926535 / 180),
                    colors: [
                      Color(0xFFF4F6F4),
                      Color(0xFFFFFFFF),
                    ],
                    stops: [0.1173, 0.7814],
                  ),
                ),
                child: Column(
                  spacing: 10,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          spacing: 10,
                          children: [
                            Text(
                              el.deliveryId,
                              style: Theme.of(context)
                                  .textTheme
                                  .bodyLarge!
                                  .copyWith(
                                    color: Color(0xFF1A1A1A),
                                    fontWeight: FontWeight.w500,
                                  ),
                            ),
                            Column(
                              spacing: 5,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Current status',
                                  style: Theme.of(context)
                                      .textTheme
                                      .bodySmall!
                                      .copyWith(
                                        color: Color(0xFF7D827D),
                                      ),
                                ),
                                Text(
                                  'In transit',
                                  style: Theme.of(context)
                                      .textTheme
                                      .bodyLarge!
                                      .copyWith(
                                        color: Color(0xFF5A5E5A),
                                      ),
                                ),
                              ],
                            ),
                            Column(
                              spacing: 5,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Estimated time of delivery',
                                  style: Theme.of(context)
                                      .textTheme
                                      .bodySmall!
                                      .copyWith(
                                        color: Color(0xFF7D827D),
                                      ),
                                ),
                                Text(
                                  'Today, 15:30',
                                  style: Theme.of(context)
                                      .textTheme
                                      .bodyLarge!
                                      .copyWith(
                                        color: Color(0xFF5A5E5A),
                                      ),
                                ),
                              ],
                            ),
                          ],
                        ),
                        SvgPicture.asset(
                          'assets/images/dh-arrow.svg',
                          width: 40,
                          height: 40,
                        )
                      ],
                    ),
                    // range
                    SizedBox(
                      height: 20,
                      child: LayoutBuilder(builder: (context, constraints) {
                        return Stack(
                          children: [
                            Align(
                              alignment: Alignment.center,
                              child: Container(
                                height: 4,
                                decoration: BoxDecoration(
                                  color: Color(0x22008000),
                                  borderRadius: BorderRadius.circular(12),
                                ),
                              ),
                            ),
                            Align(
                              alignment: Alignment.centerLeft,
                              child: FractionallySizedBox(
                                widthFactor: .5,
                                child: Container(
                                  height: 4,
                                  decoration: BoxDecoration(
                                    gradient: LinearGradient(
                                      begin: Alignment.centerLeft,
                                      end: Alignment.centerRight,
                                      colors: [
                                        Color(0xFF008000),
                                        Color(0xFF70C270),
                                      ],
                                      stops: [0.0, 1.0],
                                    ),
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                ),
                              ),
                            ),
                            Row(
                              children: [
                                SizedBox(
                                    width: (constraints.maxWidth * 0.5) - 10),
                                SvgPicture.asset(
                                  'assets/images/dh-truck.svg',
                                  width: 20,
                                  height: 20,
                                ),
                              ],
                            )
                          ],
                        );
                      }),
                    )
                  ],
                ),
              ),
            );
          },
        ),
      ],
    );
  }
}
