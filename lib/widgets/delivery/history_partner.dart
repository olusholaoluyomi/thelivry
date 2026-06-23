import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:thelivry_mobile_app/generated/delivery/queries.gql.dart';
import 'package:thelivry_mobile_app/generated/schema.graphql.dart';
import 'package:thelivry_mobile_app/providers/home.dart';
import 'package:thelivry_mobile_app/screens/user/delivery/details.dart';
import 'package:thelivry_mobile_app/utils/time_format.dart';

class DeliveryHistoryPartner extends ConsumerWidget {
  const DeliveryHistoryPartner(
      {super.key, this.toPage = false, required this.items});
  final bool? toPage;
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
              'Delivery history'.toUpperCase(),
              style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                    color: Color(0xFF7D827D),
                  ),
            ),
            if (toPage!)
              GestureDetector(
                onTap: () {
                  ref.watch(selectedIndexProvider.notifier).set(1);
                  ref.watch(selectedDeliveryTabProvider.notifier).set(true);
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
            final item = items[index];
            final completed = item.status == Enum$DeliveryStatus.Delivered;

            return GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (ctx) => DeliveryDetailsScreen(
                      deliveryId: item.deliveryId,
                    ),
                  ),
                );
              },
              child: Container(
                padding: EdgeInsets.symmetric(vertical: 10),
                // decoration: BoxDecoration(
                //   border: Border(
                //     bottom: BorderSide(
                //       width: 1,
                //       color: Color(0xFFE5E6E5),
                //     ),
                //   ),
                // ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Row(
                      spacing: 10,
                      children: [
                        SvgPicture.asset(
                          'assets/images/d-box.svg',
                          width: 40,
                          height: 40,
                        ),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              item.deliveryId,
                              style: Theme.of(context)
                                  .textTheme
                                  .bodyMedium!
                                  .copyWith(
                                    color: Color(0xFF1A1A1A),
                                    fontWeight: FontWeight.w500,
                                  ),
                            ),
                            Text(
                              formatRelativeDay(item.createdAt),
                              style: Theme.of(context)
                                  .textTheme
                                  .bodySmall!
                                  .copyWith(
                                    color: Color(0xFFA7AAA7),
                                  ),
                            ),
                          ],
                        )
                      ],
                    ),
                    Container(
                      padding: EdgeInsets.all(6),
                      decoration: BoxDecoration(
                        color:
                            completed ? Color(0xFFECFEF1) : Color(0xFFFEF6EC),
                        borderRadius: BorderRadius.all(
                          Radius.circular(6),
                        ),
                      ),
                      child: Text(
                        completed ? 'Completed' : 'Cancelled',
                        style: TextStyle(
                          fontSize: 12,
                          color: completed
                              ? Theme.of(context).colorScheme.primary
                              : Theme.of(context).colorScheme.secondary,
                        ),
                      ),
                    ),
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
