import 'dart:async';

import 'package:flutter/material.dart';
import 'package:hugeicons/hugeicons.dart';
import 'package:iconsax_flutter/iconsax_flutter.dart';
import 'package:percent_indicator/circular_percent_indicator.dart';
import 'package:thelivry_mobile_app/generated/delivery/queries.gql.dart';
import 'package:thelivry_mobile_app/generated/offer/mutations.gql.dart';
import 'package:thelivry_mobile_app/generated/offer/queries.gql.dart';
import 'package:thelivry_mobile_app/generated/offer/subscriptions.gql.dart';
import 'package:thelivry_mobile_app/generated/schema.graphql.dart';
import 'package:thelivry_mobile_app/graphql/client.dart';
import 'package:thelivry_mobile_app/screens/partner/delivery/package_information_details.dart';
import 'package:thelivry_mobile_app/utils/initials.dart';
import 'package:thelivry_mobile_app/widgets/button/index.dart';
import 'package:thelivry_mobile_app/widgets/delivery/package_delivery/utils.dart';
import 'package:thelivry_mobile_app/widgets/delivery/shop_and_deliver/stop_details_card.dart';
import 'package:thelivry_mobile_app/widgets/delivery/shop_and_deliver/stop_tile.dart';
import 'package:thelivry_mobile_app/widgets/partner/negotiate.dart';

class PartnerDeliveryDetailsScreen extends StatefulWidget {
  final String deliveryId;
  const PartnerDeliveryDetailsScreen({super.key, required this.deliveryId});

  @override
  State<PartnerDeliveryDetailsScreen> createState() =>
      _PartnerDeliveryDetailsScreenState();
}

class _PartnerDeliveryDetailsScreenState
    extends State<PartnerDeliveryDetailsScreen> {
  Query$GetPartnerOfferByDelivery$getPartnerOfferByDelivery? offer;
  StreamSubscription? _deliveryChangeSub;
  String? _subscribedOfferId;

  bool _isAcceptLoading = false;
  bool _isRejectLoading = false;

  // NEW: negotiation wait timer state
  Timer? _offerWaitTimer;
  // 60s wait
  static const int _offerWaitTotal = 30;
  int _offerSecondsLeft = 0;
  bool get _isWaitingForOfferResponse => _offerSecondsLeft > 0;

  void _startOfferWaitTimer({int? fromSeconds}) {
    _offerWaitTimer?.cancel();
    setState(() {
      _offerSecondsLeft = fromSeconds ?? _offerWaitTotal;
    });
    _offerWaitTimer = Timer.periodic(const Duration(seconds: 1), (t) {
      if (!mounted) return;
      setState(() {
        _offerSecondsLeft = (_offerSecondsLeft - 1).clamp(0, _offerWaitTotal);
      });
      if (_offerSecondsLeft <= 0) {
        _stopOfferWaitTimer();
      }
    });
  }

  void _stopOfferWaitTimer() async {
    _offerWaitTimer?.cancel();
    _offerWaitTimer = null;
    if (!mounted) return;
    setState(() {
      offer = null;
      _offerSecondsLeft = 0;
    });
    await _deliveryChangeSub?.cancel();
  }

  @override
  void dispose() {
    _offerWaitTimer?.cancel();
    _deliveryChangeSub?.cancel();
    _deliveryChangeSub = null;
    _subscribedOfferId = null;
    offer = null;
    super.dispose();
  }

  void _subscribe(String offerId) async {
    // Avoid redundant resubscriptions to the same id
    if (_subscribedOfferId == offerId) return;
    _subscribedOfferId = offerId;

    await _deliveryChangeSub?.cancel();
    _deliveryChangeSub = client
        .subscribe$OfferChangeById(
      Options$Subscription$OfferChangeById(
        variables: Variables$Subscription$OfferChangeById(
          offerId: offerId,
        ),
      ),
    )
        .listen(
      (result) {
        if (result.hasException) {
          print('[OfferChange] exception: ${result.exception}');
          return;
        }
        final change = result.parsedData?.offerChangeById;
        if (change == null) return;

        final newItem =
            Query$GetPartnerOfferByDelivery$getPartnerOfferByDelivery.fromJson(
          change.toJson(),
        );

        if (!mounted) return;
        setState(() {
          offer = newItem;
        });

        // Stop waiting as soon as customer responds (accepted/rejected)
        if (newItem.userStatus != Enum$OfferStatus.Pending) {
          _stopOfferWaitTimer();
        }

        if (newItem.userStatus == Enum$OfferStatus.Accepted &&
            newItem.partnerStatus == Enum$OfferStatus.Accepted) {
          _deliveryChangeSub?.cancel();
          _deliveryChangeSub = null;
          _subscribedOfferId = null;
          _stopOfferWaitTimer(); // also stop when fully accepted
        }
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: !_isWaitingForOfferResponse,
      onPopInvokedWithResult: (didPop, result) {
        if (didPop) return;
        if (_isWaitingForOfferResponse) {
          ScaffoldMessenger.of(context).hideCurrentSnackBar();
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content:
                  Text('Please wait for a response to your offer (up to 60s).'),
              duration: Duration(seconds: 2),
            ),
          );
        }
      },
      child: Scaffold(
        // Replace AppBarWithTitle to ensure back respects timer lock
        appBar: AppBar(
          automaticallyImplyLeading: false,
          title: Text(
            'Delivery Details',
            style: Theme.of(context).textTheme.titleSmall,
          ),
          leading: Container(
            padding: EdgeInsets.only(left: 10),
            child: Ink(
              height: 40,
              width: 40,
              decoration: const ShapeDecoration(
                shape: CircleBorder(),
                color: Colors.white,
              ),
              child: IconButton(
                icon: const Icon(Icons.arrow_back_ios_new, size: 15),
                onPressed: () {
                  if (_isWaitingForOfferResponse) {
                    ScaffoldMessenger.of(context).hideCurrentSnackBar();
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text(
                            'Please wait for a response to your offer (up to 60s).'),
                        duration: Duration(seconds: 2),
                      ),
                    );
                    return;
                  }
                  Navigator.maybePop(context);
                },
              ),
            ),
          ),
        ),
        body: GestureDetector(
          onTap: () {
            FocusScope.of(context).requestFocus(FocusNode());
          },
          child: Query$GetDelivery$Widget(
            options: Options$Query$GetDelivery(
              variables: Variables$Query$GetDelivery(
                getDeliveryId: widget.deliveryId,
              ),
            ),
            builder: (result, {fetchMore, refetch}) {
              final item = result.parsedData?.getDelivery;

              if (item == null) return SizedBox.shrink();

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
                      Column(
                        spacing: 16,
                        children: [
                          Row(
                            children: [
                              Expanded(
                                child: Row(
                                  spacing: 12,
                                  children: [
                                    CircleAvatar(
                                      radius: 24,
                                      backgroundColor: Color(0xFFF5F5F5),
                                      child: Text(
                                        '${initial(item.user.firstName)}${initial(item.user.lastName)}',
                                        style: Theme.of(context)
                                            .textTheme
                                            .bodySmall,
                                      ),
                                    ),
                                    Column(
                                      spacing: 6,
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Row(
                                          spacing: 8,
                                          children: [
                                            Text(
                                              '${item.user.firstName} ${item.user.lastName}',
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
                              ),
                              // NEW: show a 60s countdown ring only while waiting
                              if (_isWaitingForOfferResponse)
                                CircularPercentIndicator(
                                  radius: 20.0,
                                  lineWidth: 3.0,
                                  percent: (_offerSecondsLeft / _offerWaitTotal)
                                      .clamp(0.0, 1.0)
                                      .toDouble(),
                                  center: Text(
                                    "0:${_offerSecondsLeft.toString().padLeft(2, '0')}",
                                    style: const TextStyle(
                                      fontSize: 12,
                                      color: Colors.green,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                  progressColor: Colors.green,
                                  backgroundColor:
                                      Colors.green.withValues(alpha: 0.2),
                                  circularStrokeCap: CircularStrokeCap.round,
                                ),
                            ],
                          ),
                          Column(
                            spacing: 16,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                spacing: 8,
                                children: [
                                  Row(
                                    spacing: 4,
                                    children: [
                                      Icon(
                                        Iconsax.flash,
                                        color: Theme.of(context)
                                            .colorScheme
                                            .primary,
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
                                        item.type ==
                                                Enum$DeliveryType
                                                    .PackageDelivery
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
                              Text(
                                "Estimated Time : 30mins",
                                style: Theme.of(context)
                                    .textTheme
                                    .bodyMedium!
                                    .copyWith(
                                      color: Color(0xFF5A5E5A),
                                      fontWeight: FontWeight.w500,
                                    ),
                              )
                            ],
                          )
                        ],
                      ),
                      if (item.type == Enum$DeliveryType.PackageDelivery)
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
                                            .copyWith(color: Color(0xFFA7AAA7)),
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
                                                      color: Color(0xFF1A1A1A)),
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
                                            .copyWith(color: Color(0xFFA7AAA7)),
                                      ),
                                      Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        spacing: 10,
                                        children: [
                                          Expanded(
                                            child: Text(
                                              item.dropOff.address,
                                              style: Theme.of(context)
                                                  .textTheme
                                                  .bodyMedium!
                                                  .copyWith(
                                                      color: Color(0xFF1A1A1A)),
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
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      if (item.type == Enum$DeliveryType.ShopAndDeliver)
                        Column(
                          spacing: 16,
                          children: [
                            ...item.stops!.asMap().entries.map((el) {
                              return StopTile(
                                number: el.key + 1,
                                location: "Stop ${el.key + 1}",
                                address: el.value.location.address,
                                onEdit: () {},
                              );
                            }),
                            StopTile(
                              isFinal: true,
                              number: 4,
                              location: "Delivery Location",
                              address: item.dropOff.address,
                            ),
                          ],
                        ),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        spacing: 12,
                        children: [
                          Text(
                            'Package information',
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
                                                      fontWeight:
                                                          FontWeight.w600,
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
                                                        color:
                                                            Color(0xFF5A5E5A),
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
                      if (offer != null &&
                          offer?.userStatus != Enum$OfferStatus.Accepted)
                        OfferStatusBox(
                          'Waiting to see if customer will accept new offer or send you a counter offer, this won’t take long.',
                          context,
                        ),
                      if (offer != null &&
                          offer?.userStatus == Enum$OfferStatus.Accepted &&
                          offer?.partnerStatus == Enum$OfferStatus.Accepted)
                        OfferStatusBox(
                          'This offer has been accepted, we are waiting for the customer to begin the payment process.',
                          context,
                        ),
                      if (offer != null &&
                          offer?.userStatus == Enum$OfferStatus.Rejected)
                        OfferStatusBox(
                          'This offer was rejected by the delivery creator',
                          context,
                        ),
                      if (offer != null &&
                          offer?.partnerStatus == Enum$OfferStatus.Rejected)
                        OfferStatusBox(
                          'This offer was rejected by you',
                          context,
                        ),
                      Column(
                        spacing: 20,
                        children: [
                          if (offer != null)
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              spacing: 12,
                              children: [
                                Text(
                                  'Offered Amount',
                                  style: Theme.of(context)
                                      .textTheme
                                      .bodyLarge!
                                      .copyWith(
                                        color: const Color(0xFF7D827D),
                                        fontWeight: FontWeight.w500,
                                      ),
                                ),
                                Row(
                                  spacing: 6,
                                  children: [
                                    const HugeIcon(
                                      icon: HugeIcons.strokeRoundedCash02,
                                      color: Color(0xFF76BC76),
                                      size: 20,
                                    ),
                                    Text(
                                      "N${offer?.amount}",
                                      style: Theme.of(context)
                                          .textTheme
                                          .bodyLarge!
                                          .copyWith(
                                            fontWeight: FontWeight.w500,
                                          ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          if (offer?.userStatus != Enum$OfferStatus.Accepted ||
                              offer?.partnerStatus != Enum$OfferStatus.Accepted)
                            Column(
                              spacing: 24,
                              children: [
                                if (offer != null)
                                  Row(
                                    spacing: 16,
                                    children: [
                                      if (offer?.userStatus ==
                                              Enum$OfferStatus.Accepted &&
                                          !_isAcceptLoading)
                                        Expanded(
                                          child: Button(
                                            type: Type.outline,
                                            variant: Variant.red,
                                            text: "Reject Delivery",
                                            loading: _isRejectLoading,
                                            disabled: _isRejectLoading,
                                            onPressed: () async {
                                              setState(() =>
                                                  _isRejectLoading = true);
                                              await client
                                                  .mutate$RejectOfferPartner(
                                                Options$Mutation$RejectOfferPartner(
                                                  variables:
                                                      Variables$Mutation$RejectOfferPartner(
                                                    rejectOfferPartnerId:
                                                        offer!.id,
                                                  ),
                                                ),
                                              );
                                              setState(() =>
                                                  _isRejectLoading = false);
                                            },
                                          ),
                                        ),
                                      if (offer?.partnerStatus !=
                                              Enum$OfferStatus.Accepted &&
                                          !_isRejectLoading)
                                        Expanded(
                                          child: Button(
                                            text: "Accept Delivery",
                                            loading: _isAcceptLoading,
                                            disabled: _isAcceptLoading,
                                            onPressed: () async {
                                              setState(() =>
                                                  _isAcceptLoading = true);
                                              final res = await client
                                                  .mutate$AcceptOfferPartner(
                                                Options$Mutation$AcceptOfferPartner(
                                                  variables:
                                                      Variables$Mutation$AcceptOfferPartner(
                                                    acceptOfferPartnerId:
                                                        offer!.id,
                                                  ),
                                                ),
                                              );
                                              setState(() =>
                                                  _isAcceptLoading = false);

                                              if (!res.hasException) {
                                                // await payment
                                              }
                                            },
                                          ),
                                        ),
                                    ],
                                  ),
                                if (offer == null ||
                                    offer?.userStatus ==
                                        Enum$OfferStatus.Accepted)
                                  Button(
                                    text: "Negotiate Delivery",
                                    type: Type.outline,
                                    icon: HugeIcon(
                                      icon: HugeIcons.strokeRoundedCash02,
                                      color:
                                          Theme.of(context).colorScheme.primary,
                                      size: 20,
                                    ),
                                    side: const BorderSide(
                                        color: Color(0x00FFFFFF)),
                                    onPressed: () {
                                      showModalBottomSheet(
                                        showDragHandle: true,
                                        useSafeArea: true,
                                        backgroundColor: Colors.white,
                                        isScrollControlled: true,
                                        context: context,
                                        builder: (BuildContext ctx) {
                                          return Padding(
                                            padding: EdgeInsets.only(
                                              bottom: MediaQuery.of(ctx)
                                                  .viewInsets
                                                  .bottom,
                                            ),
                                            child: SingleChildScrollView(
                                              child: PartnerNegotiate(
                                                offer: offer,
                                                deliveryId: item.id,
                                                onCreateOffer: (off) {
                                                  // Start 60s wait and subscribe for changes
                                                  // refetch!.call();
                                                  setState(() {
                                                    offer =
                                                        Query$GetPartnerOfferByDelivery$getPartnerOfferByDelivery
                                                            .fromJson(
                                                                off.toJson());
                                                  });
                                                  _subscribe(off.id);
                                                  _startOfferWaitTimer();
                                                  Navigator.of(ctx).pop();
                                                },
                                              ),
                                            ),
                                          );
                                        },
                                      );
                                    },
                                  ),
                              ],
                            )
                        ],
                      )
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}

Widget OfferStatusBox(String text, BuildContext ctx) {
  return Container(
    width: double.infinity,
    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
    decoration: BoxDecoration(
      color: const Color(0xFFF0F1F0),
      borderRadius: BorderRadius.circular(12),
    ),
    child: Text(
      text,
      textAlign: TextAlign.center,
      style: Theme.of(ctx).textTheme.bodyMedium!.copyWith(
            color: Color(0xFF7D827D),
          ),
    ),
  );
}
