import 'package:flutter/material.dart';
import 'package:hugeicons/hugeicons.dart';
import 'package:iconsax_flutter/iconsax_flutter.dart';
import 'package:thelivry_mobile_app/generated/delivery/queries.gql.dart';
import 'package:thelivry_mobile_app/generated/schema.graphql.dart';
import 'package:thelivry_mobile_app/screens/partner/delivery/package_information_details.dart';
import 'package:thelivry_mobile_app/utils/currency_format.dart';
import 'package:thelivry_mobile_app/utils/initials.dart';
import 'package:thelivry_mobile_app/utils/time_format.dart';
import 'package:thelivry_mobile_app/widgets/appbar/appbar_wt.dart';
import 'package:thelivry_mobile_app/widgets/delivery/content_card.dart';
import 'package:thelivry_mobile_app/widgets/delivery/package_delivery/utils.dart';
import 'package:thelivry_mobile_app/widgets/delivery/shop_and_deliver/stop_details_card.dart';

class DeliveryDetailsScreen extends StatelessWidget {
  const DeliveryDetailsScreen({super.key, required this.deliveryId});
  final String deliveryId;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBarWithTitle(title: 'Delivery Details'),
      body: GestureDetector(
        onTap: () {
          FocusScope.of(context).requestFocus(FocusNode());
        },
        child: Query$GetDelivery$Widget(
          options: Options$Query$GetDelivery(
            variables: Variables$Query$GetDelivery(
              getDeliveryId: deliveryId,
            ),
          ),
          builder: (result, {fetchMore, refetch}) {
            final item = result.parsedData?.getDelivery;

            if (item == null) return SizedBox.shrink();

            final completed = item.status == Enum$DeliveryStatus.Delivered;

            return RefreshIndicator(
              onRefresh: () async {
                await refetch?.call();
              },
              child: SingleChildScrollView(
                physics: AlwaysScrollableScrollPhysics(),
                padding: EdgeInsets.fromLTRB(15, 15, 15, 40),
                child: Column(
                  spacing: 20,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      padding: EdgeInsets.symmetric(vertical: 10),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(8),
                        color: Color(0xFFF5F5F5),
                      ),
                      child: Row(
                        spacing: 6,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Iconsax.box_1_copy,
                            size: 18,
                            color: Color(0xFFCBCDCB),
                          ),
                          Text(
                            deliveryId,
                            style:
                                Theme.of(context).textTheme.bodyLarge!.copyWith(
                                      color: Color(0xFF1A1A1A),
                                      fontWeight: FontWeight.w500,
                                    ),
                          ),
                        ],
                      ),
                    ),
                    Container(
                      padding: EdgeInsets.only(bottom: 16),
                      decoration: BoxDecoration(
                        border: Border(
                          bottom: BorderSide(
                            width: 1,
                            color: Color(0xFFE5E6E5),
                          ),
                        ),
                      ),
                      child: Column(
                        spacing: 12,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                formatDateLabel(item.createdAt, upper: true),
                                style: Theme.of(context)
                                    .textTheme
                                    .bodyMedium!
                                    .copyWith(
                                      color: Color(0xFF7D827D),
                                    ),
                              ),
                              Text(
                                completed ? 'Completed' : 'Cancelled',
                                style: Theme.of(context)
                                    .textTheme
                                    .bodySmall!
                                    .copyWith(
                                      color: completed
                                          ? Theme.of(context)
                                              .colorScheme
                                              .primary
                                          : Theme.of(context)
                                              .colorScheme
                                              .secondary,
                                      fontWeight: FontWeight.w500,
                                    ),
                              ),
                            ],
                          ),
                          if (completed)
                            Container(
                              padding: EdgeInsets.all(16),
                              decoration: BoxDecoration(
                                border: Border.all(
                                  color: Color(0xFFE5E6E5),
                                  width: 1,
                                ),
                                borderRadius: BorderRadius.all(
                                  Radius.circular(12),
                                ),
                              ),
                              child: Row(
                                spacing: 15,
                                children: [
                                  CircleAvatar(
                                    radius: 20,
                                    backgroundColor: Color(0xFFF5F5F5),
                                    child: Text(
                                      '${initial(item.acceptedOffer!.partner.firstName)}${initial(item.acceptedOffer!.partner.lastName)}',
                                      style:
                                          Theme.of(context).textTheme.bodySmall,
                                    ),
                                  ),
                                  Column(
                                    spacing: 5,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Row(
                                        spacing: 10,
                                        children: [
                                          Text(
                                            '${item.acceptedOffer!.partner.firstName} ${item.acceptedOffer!.partner.lastName}',
                                            style: Theme.of(context)
                                                .textTheme
                                                .bodyLarge!
                                                .copyWith(
                                                    fontWeight:
                                                        FontWeight.w500),
                                          ),
                                          const HugeIcon(
                                            icon: HugeIcons
                                                .strokeRoundedScooter02,
                                            size: 18,
                                            color: Color(0xFF76BC76),
                                          ),
                                        ],
                                      ),
                                      Row(
                                        spacing: 10,
                                        children: [
                                          Text(
                                            '64 Deliveries',
                                            style: Theme.of(context)
                                                .textTheme
                                                .bodySmall!
                                                .copyWith(
                                                    color: Color(0xFF7D827D)),
                                          ),
                                          Row(
                                            spacing: 2,
                                            children: [
                                              Icon(
                                                Icons.star,
                                                color: Color(0xFFFDC500),
                                                size: 16,
                                              ),
                                              Text(
                                                '4.1',
                                                style: Theme.of(context)
                                                    .textTheme
                                                    .bodySmall!
                                                    .copyWith(
                                                        color:
                                                            Color(0xFF7D827D)),
                                              ),
                                            ],
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            // spacing: 16,
                            children: [
                              const Column(
                                // spacing: 16,
                                children: [
                                  Icon(
                                    Icons.location_pin,
                                    color: Color(0xFFFF8C00),
                                    size: 20,
                                  ),
                                  Icon(
                                    Icons.more_vert,
                                    color: Color(0xFFA7AAA7),
                                    size: 40,
                                  ),
                                  Icon(
                                    Icons.fiber_manual_record_outlined,
                                    color: Color(0xFF008000),
                                    size: 20,
                                  ),
                                ],
                              ),
                              Expanded(
                                child: Column(
                                  spacing: 16,
                                  children: [
                                    Column(
                                      spacing: 8,
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          'Pickup Location',
                                          style: Theme.of(context)
                                              .textTheme
                                              .bodySmall!
                                              .copyWith(
                                                  color: Color(0xFFA7AAA7)),
                                        ),
                                        Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceBetween,
                                          spacing: 10,
                                          children: [
                                            Expanded(
                                              child: Text(
                                                item.pickUp?.address ?? '',
                                                style: Theme.of(context)
                                                    .textTheme
                                                    .bodyMedium!
                                                    .copyWith(
                                                        color:
                                                            Color(0xFF1A1A1A)),
                                              ),
                                            ),
                                            Text(
                                              '12:31',
                                              style: Theme.of(context)
                                                  .textTheme
                                                  .bodySmall!
                                                  .copyWith(
                                                      color: Color(0xFFA7AAA7)),
                                            ),
                                          ],
                                        )
                                      ],
                                    ),
                                    Column(
                                      spacing: 8,
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          'Delivery Location',
                                          style: Theme.of(context)
                                              .textTheme
                                              .bodySmall!
                                              .copyWith(
                                                  color: Color(0xFFA7AAA7)),
                                        ),
                                        Row(
                                          spacing: 10,
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceBetween,
                                          children: [
                                            Expanded(
                                                child: Text(
                                              item.dropOff.address,
                                              style: Theme.of(context)
                                                  .textTheme
                                                  .bodyMedium!
                                                  .copyWith(
                                                      color: Color(0xFF1A1A1A)),
                                            )),
                                            Text(
                                              '12:31',
                                              style: Theme.of(context)
                                                  .textTheme
                                                  .bodySmall!
                                                  .copyWith(
                                                      color: Color(0xFFA7AAA7)),
                                            ),
                                          ],
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    if (item.recipient != null)
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        spacing: 12,
                        children: [
                          Text(
                            'Recipient details',
                            style:
                                Theme.of(context).textTheme.bodyLarge!.copyWith(
                                      color: Color(0xFF7D827D),
                                      fontWeight: FontWeight.w500,
                                    ),
                          ),
                          ContactCard(
                            name: item.recipient?.name ?? '',
                            phone: item.recipient?.phoneNumber ?? '',
                          ),
                        ],
                      ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      spacing: 12,
                      children: [
                        Text(
                          'Package details',
                          style:
                              Theme.of(context).textTheme.bodyLarge!.copyWith(
                                    color: Color(0xFF7D827D),
                                    fontWeight: FontWeight.w500,
                                  ),
                        ),
                        if (item.type == Enum$DeliveryType.PackageDelivery)
                          Column(
                            children: item.packages?.asMap().entries.map(
                                  (e) {
                                    final itm = e.value;
                                    final index = e.key;

                                    return GestureDetector(
                                      key: ValueKey(index),
                                      onTap: () {
                                        Navigator.push(
                                          context,
                                          MaterialPageRoute(
                                            builder: (ctx) =>
                                                PackageInformationDetailsScreen(
                                              item: itm,
                                            ),
                                          ),
                                        );
                                      },
                                      child: Container(
                                        padding: EdgeInsets.all(8),
                                        decoration: BoxDecoration(
                                          color: Colors.white,
                                          borderRadius:
                                              BorderRadius.circular(12),
                                          border: Border.all(
                                            color: const Color(0xFFE5E6E5),
                                            width: 1,
                                          ),
                                          boxShadow: [
                                            BoxShadow(
                                              color: const Color(0x0A5A5E5A),
                                              offset: const Offset(0, 6),
                                              blurRadius: 8,
                                              spreadRadius: 0,
                                            ),
                                          ],
                                        ),
                                        child: Row(
                                          spacing: 10,
                                          children: [
                                            Text(
                                              "${itm.quantity.toStringAsFixed(0)}X",
                                              style: Theme.of(context)
                                                  .textTheme
                                                  .bodyMedium!
                                                  .copyWith(
                                                    fontWeight: FontWeight.w600,
                                                    color: Color(0xFF1A1A1A),
                                                  ),
                                            ),
                                            Expanded(
                                              child: Text(
                                                '${itm.condition != null ? "${condition[itm.condition]}" : ''} ${itm.name}, ${itm.estimatedWeight != null ? "estimated to be ${itm.estimatedWeight!.toStringAsFixed(0)}kg and" : ''} ${dimensions[itm.dimension]} dimension',
                                                style: Theme.of(context)
                                                    .textTheme
                                                    .bodyMedium!
                                                    .copyWith(
                                                      color: Color(0xFF5A5E5A),
                                                    ),
                                              ),
                                            ),
                                            const Icon(
                                              Icons.chevron_right,
                                              color: Color(0xFF7D827D),
                                            ),
                                          ],
                                        ),
                                      ),
                                    );
                                  },
                                ).toList() ??
                                [],
                          ),
                        if (item.type == Enum$DeliveryType.ShopAndDeliver)
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            spacing: 10,
                            children: [
                              ...item.stops!.map((el) {
                                return StopDetailsCard(
                                  stopTitle: el.location.address,
                                  items: el.items.map((item) {
                                    return "${item.quantity.toStringAsFixed(0)} ${item.name}";
                                  }).toList(),
                                  additionalNote: el.instruction,
                                );
                              }),
                            ],
                          ),
                      ],
                    ),
                    if (item.acceptedOffer != null)
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        spacing: 12,
                        children: [
                          Text(
                            'Payment details',
                            style:
                                Theme.of(context).textTheme.bodyLarge!.copyWith(
                                      color: Color(0xFF7D827D),
                                      fontWeight: FontWeight.w500,
                                    ),
                          ),
                          Container(
                            padding: EdgeInsets.all(16),
                            decoration: BoxDecoration(
                              border: Border.all(
                                color: Color(0xFFE5E6E5),
                                width: 1,
                              ),
                              borderRadius: BorderRadius.all(
                                Radius.circular(12),
                              ),
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Row(
                                  spacing: 6,
                                  children: [
                                    HugeIcon(
                                      icon: HugeIcons.strokeRoundedMoney02,
                                      size: 18,
                                      color: Color(0xFFCBCDCB),
                                    ),
                                    Text(
                                      formatAmount(item.acceptedOffer?.amount),
                                      style: Theme.of(context)
                                          .textTheme
                                          .bodyLarge!
                                          .copyWith(
                                            color: Color(0xFF1A1A1A),
                                            fontWeight: FontWeight.w500,
                                          ),
                                    ),
                                  ],
                                ),
                                Container(
                                  padding: EdgeInsets.all(6),
                                  decoration: BoxDecoration(
                                    color: Color(0xFFEFFBEF),
                                    borderRadius: BorderRadius.all(
                                      Radius.circular(6),
                                    ),
                                  ),
                                  child: Text(
                                    'Bank transfer',
                                    style: TextStyle(
                                      fontSize: 14,
                                      color: Color(0xFF76BC76),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}

// TODO - case of shop and deliver
