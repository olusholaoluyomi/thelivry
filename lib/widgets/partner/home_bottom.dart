import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:thelivry_mobile_app/generated/delivery/queries.gql.dart';
import 'package:thelivry_mobile_app/generated/delivery/subscriptions.gql.dart';
import 'package:thelivry_mobile_app/generated/schema.graphql.dart';
import 'package:thelivry_mobile_app/graphql/client.dart';
import 'package:thelivry_mobile_app/widgets/button/partner_deivery_card.dart';
import 'package:thelivry_mobile_app/widgets/partner/loading_circles.dart';

class HomeBottom extends ConsumerStatefulWidget {
  const HomeBottom({super.key});

  @override
  ConsumerState<HomeBottom> createState() => _HomeBottomState();
}

class _HomeBottomState extends ConsumerState<HomeBottom> {
  List<Query$GetAllDeliveries$getAllDeliveries$items> availableDel = [];
  StreamSubscription? _deliveryChangeSub;
  bool _seededInitial = false;

  @override
  void initState() {
    super.initState();
    // Run after the first frame (component mounted)
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _subscribe();
    });
  }

  @override
  void dispose() {
    _deliveryChangeSub?.cancel();
    _deliveryChangeSub = null;
    super.dispose();
  }

  void _subscribe() async {
    await _deliveryChangeSub?.cancel();
    _deliveryChangeSub = client.subscribe$DeliveryChange().listen(
      (result) {
        if (result.hasException) {
          return;
        }
        final change = result.parsedData?.deliveryChange;
        if (change == null) return;

        final newItem = Query$GetAllDeliveries$getAllDeliveries$items.fromJson(
          change.delivery.toJson(),
        );

        if (!mounted) return;
        setState(
          () {
            final idx = availableDel.indexWhere((d) => d.id == newItem.id);

            if (change.action == Enum$DeliveryActions.CREATE) {
              if (idx == -1) {
                availableDel = [newItem, ...availableDel];
              }
            } else if (change.action == Enum$DeliveryActions.UPDATE) {
              if (idx != -1) {
                final next = [...availableDel];
                next[idx] = newItem;
                availableDel = next;
              }
            } else if (change.action == Enum$DeliveryActions.DELETE) {
              if (idx != -1) {
                final next = [...availableDel]..removeAt(idx);
                availableDel = next;
              }
            }
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 280,
      child: Query$GetAllDeliveries$Widget(
          builder: (result, {fetchMore, refetch}) {
        if (result.isLoading) {
          return Container(
            padding: EdgeInsets.symmetric(horizontal: 16),
            child: Column(
              children: [
                LoadingCircles(),
                Column(
                  spacing: 12,
                  children: [
                    Text(
                      "Searching for available deliveries",
                      style: Theme.of(context).textTheme.bodyLarge!.copyWith(
                            color: Theme.of(context).colorScheme.primary,
                            fontWeight: FontWeight.w500,
                          ),
                    ),
                    Text(
                      "We’re looking for delivery package close to your location, this shouldn’t take long",
                      textAlign: TextAlign.center,
                      style: Theme.of(context).textTheme.bodySmall!.copyWith(
                            color: Color(0xFF7D827D),
                          ),
                    ),
                  ],
                )
              ],
            ),
          );
        }

        if (result.hasException) {
          // Optional: handle error state
          return Center(
            child: Text(
              "Failed to load deliveries",
              style: Theme.of(context).textTheme.bodyMedium,
            ),
          );
        }

        final initialItems = result.parsedData?.getAllDeliveries.items ??
            const <Query$GetAllDeliveries$getAllDeliveries$items>[];
        if (!_seededInitial) {
          WidgetsBinding.instance.addPostFrameCallback((_) {
            if (!mounted) return;
            setState(() {
              availableDel =
                  List<Query$GetAllDeliveries$getAllDeliveries$items>.from(
                initialItems,
              );
              _seededInitial = true;
            });
          });
        }

        final items = _seededInitial ? availableDel : initialItems;

        return SingleChildScrollView(
          child: Column(
            spacing: 16,
            children: items.map(
              (del) {
                return PartnerDeliveryCard(
                  key: Key(del.id),
                  delivery: del,
                );
              },
            ).toList(),
          ),
        );
      }),
    );
  }
}
