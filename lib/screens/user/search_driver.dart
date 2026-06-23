import 'dart:async';

import 'package:flutter/material.dart';
import 'package:hugeicons/hugeicons.dart';
import 'package:thelivry_mobile_app/generated/delivery/mutations.gql.dart';
import 'package:thelivry_mobile_app/generated/delivery/queries.gql.dart';
import 'package:thelivry_mobile_app/generated/offer/queries.gql.dart';
import 'package:thelivry_mobile_app/generated/offer/subscriptions.gql.dart';
import 'package:thelivry_mobile_app/generated/schema.graphql.dart';
import 'package:thelivry_mobile_app/graphql/client.dart';
import 'package:thelivry_mobile_app/screens/user/delivery/details.dart';
import 'package:thelivry_mobile_app/widgets/delivery/available_riders.dart';
import 'package:thelivry_mobile_app/widgets/button/index.dart';
import 'package:thelivry_mobile_app/widgets/partner/loading_circles.dart';

class SearchDriver extends StatefulWidget {
  final Query$GetDelivery$getDelivery delivery;
  final bool shopAndDelivery;
  const SearchDriver({
    super.key,
    required this.delivery,
    required this.shopAndDelivery,
  });

  @override
  State<SearchDriver> createState() => _SearchDriverState();
}

class _SearchDriverState extends State<SearchDriver> {
  List<Subscription$OfferChangeByDelivery$offerChangeByDelivery$offer>
      availableOffers = [];
  StreamSubscription? _deliveryChangeSub;

  // Expire offers after 1 minute at the parent level
  static const Duration _offerTtl = Duration(minutes: 1);
  Timer? _expiryTicker;

  @override
  void initState() {
    super.initState();
    // Run after the first frame (component mounted)
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _subscribe();
    });
    _startExpiryTicker();
  }

  @override
  void dispose() {
    _deliveryChangeSub?.cancel();
    _deliveryChangeSub = null;
    _expiryTicker?.cancel();
    _expiryTicker = null;
    super.dispose();
  }

  void _startExpiryTicker() {
    _expiryTicker?.cancel();
    _expiryTicker = Timer.periodic(
        const Duration(seconds: 1), (_) => _pruneExpiredOffers());
  }

  void _pruneExpiredOffers() {
    if (!mounted) return;
    final now = DateTime.now();
    final next = availableOffers.where((o) {
      final offeredAt = _offeredAt(o);
      return now.difference(offeredAt) < _offerTtl;
    }).toList();

    if (next.length != availableOffers.length) {
      setState(() {
        availableOffers = next;
      });
    }
  }

  DateTime _offeredAt(
    Subscription$OfferChangeByDelivery$offerChangeByDelivery$offer offer,
  ) {
    final dyn = offer as dynamic;
    final v = (dyn.offeredAt ?? dyn.createdAt);
    if (v is DateTime) return v.toLocal();
    if (v is String) return DateTime.tryParse(v)?.toLocal() ?? DateTime.now();
    return DateTime.now();
  }

  void _subscribe() async {
    await _deliveryChangeSub?.cancel();
    _deliveryChangeSub = client
        .subscribe$OfferChangeByDelivery(
      Options$Subscription$OfferChangeByDelivery(
        variables: Variables$Subscription$OfferChangeByDelivery(
          deliveryId: widget.delivery.id,
        ),
      ),
    )
        .listen(
      (result) {
        if (result.hasException) return;
        final change = result.parsedData?.offerChangeByDelivery;
        if (change == null) return;

        final newItem = change.offer;

        if (!mounted) return;
        setState(() {
          final idx = availableOffers.indexWhere((d) => d.id == newItem.id);
          if (change.action == Enum$OfferActions.CREATE) {
            if (idx == -1) {
              availableOffers = [newItem, ...availableOffers];
            } else {
              final next = [...availableOffers];
              next[idx] = newItem;
              availableOffers = next;
            }
          } else if (change.action == Enum$OfferActions.UPDATE && idx != -1) {
            final next = [...availableOffers];
            next[idx] = newItem;
            availableOffers = next;
          }
        });

        // Immediately prune if the incoming item is already expired
        _pruneExpiredOffers();
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      spacing: 24,
      children: [
        if (availableOffers.isNotEmpty)
          AvailableRiders(offers: availableOffers, delivery: widget.delivery),
        if (availableOffers.isEmpty) loader(),
        if (widget.shopAndDelivery)
          Container(
            padding: const EdgeInsets.all(16),
            decoration: const BoxDecoration(
              color: Color(0xFFFEF6EC),
              borderRadius: BorderRadius.all(Radius.circular(8)),
            ),
            child: Row(
              spacing: 8,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                HugeIcon(
                  icon: HugeIcons.strokeRoundedInformationCircle,
                  color: Color(0xFFFF8C00),
                  size: 18,
                ),
                Expanded(
                  child: Column(
                    spacing: 4,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: const [
                      Text(
                        'Price information',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                          height: 1.2,
                          color: Color(0xFFFF8C00),
                        ),
                      ),
                      Text(
                        'The prices shown above cover only the delivery service. The cost of shopping items will be confirmed by the rider at the pickup store.',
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
        Button(
          variant: Variant.red,
          type: Type.outline,
          text: 'Cancel Order',
          onPressed: () async {
            final confirmed = await showModalBottomSheet(
              showDragHandle: true,
              useSafeArea: true,
              backgroundColor: Colors.white,
              isScrollControlled: true,
              context: context,
              builder: (BuildContext ctxx) {
                bool loading = false;

                return StatefulBuilder(
                  builder: (ctx, setModalState) {
                    return Container(
                      width: double.infinity,
                      padding: EdgeInsets.only(
                        left: 16,
                        right: 16,
                        bottom: MediaQuery.of(ctx).viewInsets.bottom + 50,
                      ),
                      child: Column(
                        spacing: 20,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Image.asset(
                            'assets/images/cancel-order.png',
                            width: 120,
                            height: 120,
                            fit: BoxFit.contain,
                          ),
                          Text(
                            "Cancel this delivery request?",
                            style: Theme.of(context).textTheme.titleMedium,
                          ),
                          Text(
                            "You're just a few steps away from getting your delivery on the road. If you cancel now, all progress will be lost!",
                            style: Theme.of(context).textTheme.bodyMedium,
                            textAlign: TextAlign.center,
                          ),
                          Column(
                            spacing: 8,
                            children: [
                              Button(
                                text: "Keep Going",
                                onPressed: () {
                                  Navigator.of(ctx).pop(false);
                                },
                              ),
                              Button(
                                text: "Cancel Order",
                                loading: loading,
                                disabled: loading,
                                variant: Variant.red,
                                type: Type.outline,
                                onPressed: () async {
                                  setModalState(() => loading = true);
                                  final res =
                                      await client.mutate$CancelDelivery(
                                    Options$Mutation$CancelDelivery(
                                      variables:
                                          Variables$Mutation$CancelDelivery(
                                        deliveryId: widget.delivery.deliveryId,
                                      ),
                                    ),
                                  );
                                  setModalState(() => loading = false);

                                  if (!res.hasException) {
                                    Navigator.of(ctx).pop(true);
                                  }
                                },
                              ),
                            ],
                          )
                        ],
                      ),
                    );
                  },
                );
              },
            );

            if (confirmed == true && mounted) {
              Navigator.pushAndRemoveUntil(
                context,
                MaterialPageRoute(
                  builder: (ctx) => DeliveryDetailsScreen(
                    deliveryId: widget.delivery.deliveryId,
                  ),
                ),
                ModalRoute.withName('/home'),
              );
            }
          },
        ),
      ],
    );

    // Query$GetAllOffersByDelivery$Widget(
    //   options: Options$Query$GetAllOffersByDelivery(
    //     variables: Variables$Query$GetAllOffersByDelivery(
    //       deliveryId: widget.delivery.id,
    //     ),
    //   ),
    //   builder: (result, {fetchMore, refetch}) {
    //     if (result.hasException) {
    //       // Optional: handle error state
    //       return Center(
    //         child: Text(
    //           "Failed to load deliveries",
    //           style: Theme.of(context).textTheme.bodyMedium,
    //         ),
    //       );
    //     }

    //     final initialItems = result.parsedData?.getAllOffersByDelivery ?? [];

    //     if (!_seededInitial && !result.isLoading) {
    //       WidgetsBinding.instance.addPostFrameCallback((_) {
    //         if (!mounted) return;
    //         setState(() {
    //           availableOffers = List<
    //               Query$GetAllOffersByDelivery$getAllOffersByDelivery>.from(
    //             initialItems,
    //           );
    //           _seededInitial = true;
    //         });
    //       });
    //     }

    //     final item = _seededInitial ? availableOffers : initialItems;

    //     if (result.isLoading && !_seededInitial) {
    //       return loader();
    //     }
    //     return;
    //   },
    // );
  }
}

Widget loader() {
  return Column(
    spacing: 8,
    children: [
      const LoadingCircles(),
      const Text(
        'Waiting for available riders',
        textAlign: TextAlign.center,
        style: TextStyle(
          fontWeight: FontWeight.w500,
          color: Colors.green,
          fontSize: 16,
          height: 1.4,
          letterSpacing: -0.001,
        ),
      ),
      const Text(
        'We’re looking for delivery partners close to your location, this shouldn’t take long',
        textAlign: TextAlign.center,
        style: TextStyle(
          fontWeight: FontWeight.w400,
          fontSize: 12,
          height: 1.4,
          color: Color(0xFF7D827D), // fixed valid hex
          letterSpacing: -0.001,
        ),
      ),
    ],
  );
}
