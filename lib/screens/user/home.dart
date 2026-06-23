import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:thelivry_mobile_app/generated/delivery/queries.gql.dart';
import 'package:thelivry_mobile_app/generated/schema.graphql.dart';
import 'package:thelivry_mobile_app/screens/user/delivery/request_delivery.dart';
import 'package:thelivry_mobile_app/widgets/empty_state/empty_state.dart';
import 'package:thelivry_mobile_app/widgets/home/delivery_button.dart';
import 'package:thelivry_mobile_app/widgets/delivery/history.dart';
import 'package:thelivry_mobile_app/widgets/delivery/delivery.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});
  static const route = '/home';

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  bool _isdEmpty = false;
  bool _is0dEmpty = false;

  Future<void> Function()? _refreshOngoing;
  Future<void> Function()? _refreshHistory;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        FocusScope.of(context).requestFocus(FocusNode());
      },
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 16),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          spacing: 20,
          children: [
            Column(
              spacing: 10,
              children: [
                StartDelivryButton(
                  onTap: () {
                    showModalBottomSheet(
                      context: context,
                      isScrollControlled: true,
                      showDragHandle: true,
                      useSafeArea: true,
                      backgroundColor: Colors.white,
                      builder: (BuildContext context) => Padding(
                        padding: EdgeInsets.only(
                          bottom: MediaQuery.of(context).viewInsets.bottom,
                        ),
                        child: RequestDelivery(),
                      ),
                    );
                  },
                  heading: 'Instant Delivery',
                  description:
                      'Dispatch picks your package and delivers instantly',
                  image: SvgPicture.asset(
                    'assets/images/hp-ind.svg',
                    width: 49,
                    height: 56,
                  ),
                ),
                StartDelivryButton(
                  heading: 'Scheduled Delivery',
                  description:
                      'Dispatch picks your package and delivers on your specified date and time',
                  titleColor: Theme.of(context).colorScheme.secondary,
                  bgColor: Color(0xFFFEFAF5),
                  image: SvgPicture.asset(
                    'assets/images/hp-drd.svg',
                    width: 51,
                    height: 56,
                  ),
                ),
              ],
            ),
            Expanded(
              child: RefreshIndicator(
                onRefresh: () async {
                  final tasks = <Future<void>>[];
                  if (_refreshOngoing != null) tasks.add(_refreshOngoing!());
                  if (_refreshHistory != null) tasks.add(_refreshHistory!());
                  if (tasks.isEmpty) {
                    await Future<void>.delayed(
                        const Duration(milliseconds: 200));
                  } else {
                    await Future.wait(tasks);
                  }
                },
                child: LayoutBuilder(
                  builder: (context, constraints) {
                    return SingleChildScrollView(
                      physics: const AlwaysScrollableScrollPhysics(),
                      child: ConstrainedBox(
                        constraints:
                            BoxConstraints(minHeight: constraints.maxHeight),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          spacing: 20,
                          children: [
                            Query$GetAllUserDeliveries$Widget(
                              options: Options$Query$GetAllUserDeliveries(
                                variables: Variables$Query$GetAllUserDeliveries(
                                  page: 1,
                                  limit: 5,
                                  filterDeliveryInput:
                                      Input$FilterDeliveryInput(
                                    inProgress: true,
                                  ),
                                ),
                              ),
                              builder: (result, {fetchMore, refetch}) {
                                _refreshOngoing = refetch != null
                                    ? () async {
                                        await refetch!();
                                      }
                                    : null;
                                if (result.isLoading || result.hasException) {
                                  return const SizedBox.shrink();
                                }
                                final items = result.parsedData
                                        ?.getAllUserDeliveries.items ??
                                    [];
                                WidgetsBinding.instance
                                    .addPostFrameCallback((_) {
                                  if (!mounted) return;
                                  final isEmpty = items.isEmpty;
                                  if (_is0dEmpty != isEmpty) {
                                    setState(() => _is0dEmpty = isEmpty);
                                  }
                                });
                                if (items.isEmpty) {
                                  return const SizedBox.shrink();
                                }
                                return Delivery(toPage: true, items: items);
                              },
                            ),
                            Query$GetAllUserDeliveries$Widget(
                              options: Options$Query$GetAllUserDeliveries(
                                variables: Variables$Query$GetAllUserDeliveries(
                                  page: 1,
                                  limit: 10,
                                  filterDeliveryInput:
                                      Input$FilterDeliveryInput(status: [
                                    Enum$DeliveryStatus.Delivered,
                                    Enum$DeliveryStatus.Cancelled,
                                  ]),
                                ),
                              ),
                              builder: (result, {fetchMore, refetch}) {
                                _refreshHistory = refetch != null
                                    ? () async {
                                        await refetch!();
                                      }
                                    : null;
                                if (result.isLoading || result.hasException) {
                                  return const SizedBox.shrink();
                                }
                                final items = result.parsedData
                                        ?.getAllUserDeliveries.items ??
                                    [];
                                WidgetsBinding.instance
                                    .addPostFrameCallback((_) {
                                  if (!mounted) return;
                                  final isEmpty = items.isEmpty;
                                  if (_isdEmpty != isEmpty) {
                                    setState(() => _isdEmpty = isEmpty);
                                  }
                                });
                                if (items.isEmpty) {
                                  return const SizedBox.shrink();
                                }
                                return DeliveryHistory(
                                    toPage: true, items: items);
                              },
                            ),
                            if (_isdEmpty && _is0dEmpty)
                              const EmptyState(
                                message:
                                    'You have no delivery history, click any of the buttons above to start a new order',
                              ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}
