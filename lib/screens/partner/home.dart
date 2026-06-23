import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:thelivry_mobile_app/generated/delivery/queries.gql.dart';
import 'package:thelivry_mobile_app/generated/schema.graphql.dart';
import 'package:thelivry_mobile_app/providers/partner.dart';
import 'package:thelivry_mobile_app/widgets/button/swipe_button.dart';
import 'package:thelivry_mobile_app/widgets/map/map.dart';
import 'package:thelivry_mobile_app/widgets/partner/home_bottom.dart';

class PartnerHomeScreen extends ConsumerStatefulWidget {
  const PartnerHomeScreen({super.key});
  static const route = '/partner';

  @override
  ConsumerState<PartnerHomeScreen> createState() => _PartnerHomeScreenState();
}

class _PartnerHomeScreenState extends ConsumerState<PartnerHomeScreen> {
  Future<void> Function()? _refreshOngoing;

  // Panel drag state
  final GlobalKey _panelKey = GlobalKey();
  double? _panelOverridePx;

  // Handle visuals
  static const double handleBarHeight = 5;
  static const double handleBarVMargin = 10;

  // Height stops (based on screen height to match ConstrainedBox)
  double get _minPx => 0.2 * MediaQuery.sizeOf(context).height;
  double get _defaultPx => 0.5 * MediaQuery.sizeOf(context).height;
  double get _maxPx => 0.7 * MediaQuery.sizeOf(context).height;

  double _nearestSnap(double current) {
    final snaps = [_minPx, _defaultPx, _maxPx];
    snaps.sort((a, b) => (a - current).abs().compareTo((b - current).abs()));
    return snaps.first;
  }

  void _snapPanel({double? to}) {
    final target = (to ?? _nearestSnap(_panelOverridePx ?? _defaultPx))
        .clamp(_minPx, _maxPx);
    setState(() => _panelOverridePx = target);
  }

  @override
  Widget build(BuildContext context) {
    final isOnline = ref.watch(isPartnerOnline);

    return GestureDetector(
      onTap: () {
        FocusScope.of(context).requestFocus(FocusNode());
      },
      child: SizedBox(
        height: double.infinity,
        child: Column(
          children: [
            Expanded(
              child: MapScreenWidget(
                height: double.infinity,
              ),
            ),
            Query$GetAllPartnerDeliveries$Widget(
              options: Options$Query$GetAllPartnerDeliveries(
                variables: Variables$Query$GetAllPartnerDeliveries(
                  page: 1,
                  limit: 1, // only one result
                  filterDeliveryInput: Input$FilterDeliveryInput(
                    inProgress: true,
                  ),
                ),
              ),
              builder: (result, {fetchMore, refetch}) {
                _refreshOngoing =
                    refetch != null ? () async => await refetch() : null;

                if (result.isLoading || result.hasException) {
                  return const SizedBox.shrink();
                }
                final items =
                    result.parsedData?.getAllPartnerDeliveries.items ?? [];

                if (items.isEmpty) {
                  return Column(
                    children: [
                      SwipeToStart(
                        isOnline: isOnline,
                        onComplete: () {
                          ref.read(isPartnerOnline.notifier).set(!isOnline);
                        },
                      ),
                      if (isOnline) const HomeBottom()
                    ],
                  );
                }

                return ConstrainedBox(
                  constraints: BoxConstraints(
                    minHeight: _minPx,
                    maxHeight: _maxPx,
                  ),
                  child: AnimatedSize(
                    duration: const Duration(milliseconds: 200),
                    curve: Curves.easeInOut,
                    alignment: Alignment.topCenter,
                    child: Container(
                      key: _panelKey,
                      color: Colors.white,
                      height: (_panelOverridePx ?? _defaultPx)
                          .clamp(_minPx, _maxPx), // keep within constraints
                      child: Column(
                        children: [
                          GestureDetector(
                            behavior: HitTestBehavior.translucent,
                            onVerticalDragStart: (_) {
                              final h = _panelKey.currentContext?.size?.height;
                              setState(() {
                                _panelOverridePx =
                                    (h ?? _defaultPx).clamp(_minPx, _maxPx);
                              });
                            },
                            onVerticalDragUpdate: (d) {
                              setState(() {
                                _panelOverridePx =
                                    ((_panelOverridePx ?? _defaultPx) -
                                            d.delta.dy)
                                        .clamp(_minPx, _maxPx);
                              });
                            },
                            onVerticalDragEnd: (details) {
                              final v = details.primaryVelocity ?? 0.0;
                              // Flick up -> expand, flick down -> collapse
                              if (v < -600) {
                                _snapPanel(to: _maxPx);
                              } else if (v > 600) {
                                _snapPanel(to: _minPx);
                              } else {
                                _snapPanel(); // nearest of min/default/max
                              }
                            },
                            onDoubleTap: () {
                              // Toggle between min and max
                              final current = _panelOverridePx ?? _defaultPx;
                              final toMax = (current - _minPx).abs() < 8;
                              _snapPanel(to: toMax ? _maxPx : _minPx);
                            },
                            child: Center(
                              child: Container(
                                width: 40,
                                height: handleBarHeight,
                                margin: const EdgeInsets.symmetric(
                                  vertical: handleBarVMargin,
                                ),
                                decoration: BoxDecoration(
                                  color: Colors.grey[300],
                                  borderRadius: BorderRadius.circular(10),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
