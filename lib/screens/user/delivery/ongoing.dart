import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:thelivry_mobile_app/generated/delivery/queries.gql.dart';
import 'package:thelivry_mobile_app/generated/delivery/subscriptions.gql.dart';
import 'package:thelivry_mobile_app/generated/schema.graphql.dart';
import 'package:thelivry_mobile_app/screens/user/delivery/order_created.dart';
import 'package:thelivry_mobile_app/screens/user/search_driver.dart';
import 'package:thelivry_mobile_app/widgets/map/map.dart';

class OngoingDeliveryScreen extends StatefulWidget {
  final String deliveryId;
  const OngoingDeliveryScreen({super.key, required this.deliveryId});

  @override
  State<OngoingDeliveryScreen> createState() => _OngoingDeliveryScreenState();
}

class _OngoingDeliveryScreenState extends State<OngoingDeliveryScreen> {
  static const double _minPanelFraction = 0.2; // 20% min
  static const double _maxPanelFraction = 0.7; // 70% max

  final GlobalKey _panelKey = GlobalKey();
  final GlobalKey _contentKey = GlobalKey(); // measure content height
  double? _panelOverridePx; // null => follow effective max
  double? _contentHeight; // measured content height

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final minPx = size.height * _minPanelFraction;
    final hardMaxPx = size.height * _maxPanelFraction;

    // Chrome above/below the content inside the scroll area
    const double handleBarHeight = 5.0;
    const double handleBarVMargin = 12.0;
    const double topPaddingInScroll = 12.0;
    const double bottomPaddingInScroll = 12.0;
    final double chrome = handleBarHeight +
        2 * handleBarVMargin +
        topPaddingInScroll +
        bottomPaddingInScroll;

    // Measure content height after layout (natural height of the scroll content)
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final h = _contentKey.currentContext?.size?.height;
      if (h != null &&
          (_contentHeight == null || (h - _contentHeight!).abs() > 0.5)) {
        // Recompute the effective max against the new content height
        final measuredMax = math.min(hardMaxPx, h + chrome);
        final effMax = math.max(minPx, measuredMax);
        setState(() {
          _contentHeight = h;
          if (_panelOverridePx != null) {
            _panelOverridePx = _panelOverridePx!.clamp(minPx, effMax);
          }
        });
      }
    });

    // Max height is the smaller of (content+chrome) and 70% of the screen, but never below min
    final contentMaxByMeasure = _contentHeight != null
        ? math.min(hardMaxPx, _contentHeight! + chrome)
        : hardMaxPx;
    final effectiveMaxPx = math.max(minPx, contentMaxByMeasure);

    return Scaffold(
      body: GestureDetector(
        onTap: () => FocusScope.of(context).requestFocus(FocusNode()),
        child: Stack(
          children: [
            Column(
              children: [
                Expanded(child: MapScreenWidget(height: double.infinity)),
                // SafeArea at the panel level (top false), bottom padding handled here, not duplicated in scroll
                SafeArea(
                  top: false,
                  child: ConstrainedBox(
                    constraints: BoxConstraints(
                      minHeight: minPx,
                      maxHeight: effectiveMaxPx,
                    ),
                    child: AnimatedSize(
                      duration: const Duration(milliseconds: 200),
                      curve: Curves.easeInOut,
                      alignment: Alignment.topCenter,
                      child: Container(
                        key: _panelKey,
                        // Default to effectiveMaxPx (max by default); allow drag overrides
                        height: _panelOverridePx ?? effectiveMaxPx,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          // borderRadius: const BorderRadius.vertical(
                          //   top: Radius.circular(24),
                          // ),
                        ),
                        child: Column(
                          children: [
                            // Handle
                            GestureDetector(
                              behavior: HitTestBehavior.translucent,
                              onVerticalDragStart: (_) {
                                final h =
                                    _panelKey.currentContext?.size?.height;
                                setState(() {
                                  _panelOverridePx =
                                      (h ?? minPx).clamp(minPx, effectiveMaxPx);
                                });
                              },
                              onVerticalDragUpdate: (d) {
                                setState(() {
                                  _panelOverridePx =
                                      (_panelOverridePx ?? minPx) - d.delta.dy;
                                  _panelOverridePx = _panelOverridePx!
                                      .clamp(minPx, effectiveMaxPx);
                                });
                              },
                              onDoubleTap: () {
                                // toggle between min and max
                                setState(() {
                                  final current =
                                      _panelOverridePx ?? effectiveMaxPx;
                                  final toMax = (current - minPx).abs() < 8;
                                  _panelOverridePx =
                                      toMax ? effectiveMaxPx : minPx;
                                });
                              },
                              child: Center(
                                child: Container(
                                  width: 40,
                                  height: handleBarHeight,
                                  margin: const EdgeInsets.symmetric(
                                      vertical: handleBarVMargin),
                                  decoration: BoxDecoration(
                                    color: Colors.grey[300],
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                ),
                              ),
                            ),
                            // Scrollable content bounded to panel height
                            Expanded(
                              child: SingleChildScrollView(
                                primary: false,
                                padding: const EdgeInsets.only(
                                  left: 20,
                                  right: 20,
                                  top: topPaddingInScroll,
                                  // SafeArea already applied; avoid double bottom padding
                                  bottom: bottomPaddingInScroll,
                                ),
                                child: SizedBox(
                                  key: _contentKey, // measure this
                                  child: Query$GetDelivery$Widget(
                                    options: Options$Query$GetDelivery(
                                      variables: Variables$Query$GetDelivery(
                                        getDeliveryId: widget.deliveryId,
                                      ),
                                    ),
                                    builder: (result, {fetchMore, refetch}) {
                                      if (result.isLoading) {
                                        return const SizedBox.shrink();
                                      }

                                      final item =
                                          result.parsedData?.getDelivery;
                                      if (result.hasException || item == null) {
                                        return const SizedBox.shrink();
                                      }

                                      return Subscription$DeliveryChangeById$Widget(
                                        options:
                                            Options$Subscription$DeliveryChangeById(
                                          variables:
                                              Variables$Subscription$DeliveryChangeById(
                                            deliveryId: item.id,
                                          ),
                                        ),
                                        builder: (subResult) {
                                          final itm = subResult
                                              .parsedData?.deliveryChangeById;
                                          final latest = itm != null
                                              ? Query$GetDelivery$getDelivery
                                                  .fromJson(itm.toJson())
                                              : item;

                                          return Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.stretch,
                                            children: [
                                              if (latest.status ==
                                                  Enum$DeliveryStatus.Created)
                                                SearchDriver(
                                                  delivery: latest,
                                                  shopAndDelivery:
                                                      latest.type ==
                                                          Enum$DeliveryType
                                                              .ShopAndDeliver,
                                                ),
                                              if (latest.status !=
                                                  Enum$DeliveryStatus.Created)
                                                OrderCreated(delivery: latest),
                                            ],
                                          );
                                        },
                                      );
                                    },
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
            // close button overlay
            Positioned(
              right: 20,
              child: SafeArea(
                child: Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(40),
                    color: Colors.white,
                  ),
                  child: Ink(
                    height: 40,
                    width: 40,
                    decoration: const ShapeDecoration(
                        shape: CircleBorder(), color: Colors.white),
                    child: IconButton(
                      icon: const Icon(Icons.close, size: 15),
                      onPressed: () => Navigator.pop(context),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
