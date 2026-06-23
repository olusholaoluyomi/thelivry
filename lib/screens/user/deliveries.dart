import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:graphql_flutter/graphql_flutter.dart';
import 'package:thelivry_mobile_app/generated/delivery/queries.gql.dart';
import 'package:thelivry_mobile_app/generated/schema.graphql.dart';
import 'package:thelivry_mobile_app/providers/home.dart';
import 'package:thelivry_mobile_app/widgets/delivery/delivery.dart';
import 'package:thelivry_mobile_app/widgets/delivery/history.dart';
import 'package:thelivry_mobile_app/widgets/empty_state/empty_state.dart';

class DeliveriesScreen extends ConsumerStatefulWidget {
  const DeliveriesScreen({super.key});
  static const route = '/deliveries';

  @override
  ConsumerState<DeliveriesScreen> createState() => _DeliveriesScreenState();
}

class _DeliveriesScreenState extends ConsumerState<DeliveriesScreen> {
  final ScrollController _scrollCtrl = ScrollController();

  // Capture refresh callbacks (now implemented with fetchMore(page:1))
  Future<void> Function()? _refreshOngoing;
  Future<void> Function()? _refreshHistory;

  // Pagination config
  static const int _limit = 20;
  static const double _paginationThreshold = 200;

  // Ongoing pagination state
  int _ongoingPage = 1;
  bool _ongoingHasMore = true;
  bool _ongoingLoadingMore = false;
  int _ongoingPrevLen = 0;
  bool _awaitingOngoingAppend = false;
  Future<void> Function()? _fetchMoreOngoing;

  // History pagination state
  int _historyPage = 1;
  bool _historyHasMore = true;
  bool _historyLoadingMore = false;
  int _historyPrevLen = 0;
  bool _awaitingHistoryAppend = false;
  Future<void> Function()? _fetchMoreHistory;

  // Track active tab for scroll paging
  bool _isDeliveredTab = false;

  @override
  void initState() {
    super.initState();
    _scrollCtrl.addListener(_onScroll);
  }

  @override
  void dispose() {
    _scrollCtrl.removeListener(_onScroll);
    _scrollCtrl.dispose();
    super.dispose();
  }

  void _onScroll() {
    if (!_scrollCtrl.hasClients) return;
    final pos = _scrollCtrl.position;
    if (pos.pixels >= pos.maxScrollExtent - _paginationThreshold) {
      // Only page the visible tab
      if (_isDeliveredTab) {
        _fetchMoreHistory?.call();
      } else {
        _fetchMoreOngoing?.call();
      }
    }
  }

  void _resetOngoingState() {
    _ongoingPage = 1;
    _ongoingHasMore = true;
    _ongoingLoadingMore = false;
    _ongoingPrevLen = 0;
    _awaitingOngoingAppend = false;
  }

  void _resetHistoryState() {
    _historyPage = 1;
    _historyHasMore = true;
    _historyLoadingMore = false;
    _historyPrevLen = 0;
    _awaitingHistoryAppend = false;
  }

  @override
  Widget build(BuildContext context) {
    final isDelivered = ref.watch(selectedDeliveryTabProvider);
    _isDeliveredTab = isDelivered;

    return GestureDetector(
      onTap: () {
        FocusScope.of(context).requestFocus(FocusNode());
      },
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16.0),
        child: Column(
          spacing: 10,
          children: [
            Container(
              padding: EdgeInsets.all(4),
              height: 42,
              decoration: BoxDecoration(
                border: BoxBorder.all(
                  width: 1,
                  color: Color(0xFF76BC76),
                ),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                children: [
                  Expanded(
                    flex: 1,
                    child: GestureDetector(
                      onTap: () => setState(() {
                        // completed tab
                        ref
                            .watch(selectedDeliveryTabProvider.notifier)
                            .set(true);
                        _resetHistoryState(); // reset the tab you’re switching into
                      }),
                      child: Container(
                        height: 34,
                        decoration: BoxDecoration(
                          color: isDelivered ? Color(0xFF76BC76) : Colors.white,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Center(
                          child: Text(
                            "Completed",
                            style: Theme.of(context)
                                .textTheme
                                .bodyMedium!
                                .copyWith(
                                  color: isDelivered
                                      ? Colors.white
                                      : Color(0xFF7D827D),
                                  fontWeight: FontWeight.w500,
                                ),
                          ),
                        ),
                      ),
                    ),
                  ),
                  Expanded(
                    flex: 1,
                    child: GestureDetector(
                      onTap: () => setState(() {
                        // ongoing tab
                        ref
                            .watch(selectedDeliveryTabProvider.notifier)
                            .set(false);
                        _resetOngoingState(); // reset the tab you’re switching into
                      }),
                      child: Container(
                        height: 34,
                        decoration: BoxDecoration(
                          color:
                              !isDelivered ? Color(0xFF76BC76) : Colors.white,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Center(
                          child: Text(
                            "Ongoing",
                            style: Theme.of(context)
                                .textTheme
                                .bodyMedium!
                                .copyWith(
                                  color: !isDelivered
                                      ? Colors.white
                                      : Color(0xFF7D827D),
                                  fontWeight: FontWeight.w500,
                                ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              child: RefreshIndicator(
                onRefresh: () async {
                  _resetOngoingState();
                  _resetHistoryState();

                  final tasks = <Future<void>>[];
                  if (_refreshOngoing != null) tasks.add(_refreshOngoing!());
                  if (_refreshHistory != null) tasks.add(_refreshHistory!());
                  if (tasks.isEmpty) {
                    await Future<void>.delayed(
                        const Duration(milliseconds: 250));
                  } else {
                    await Future.wait(tasks);
                  }
                },
                child: ListView(
                  controller: _scrollCtrl,
                  physics: const AlwaysScrollableScrollPhysics(),
                  padding: const EdgeInsets.only(bottom: 30),
                  children: [
                    if (!isDelivered)
                      Query$GetAllUserDeliveries$Widget(
                        options: Options$Query$GetAllUserDeliveries(
                          variables: Variables$Query$GetAllUserDeliveries(
                            page: 1,
                            limit: _limit,
                            filterDeliveryInput: Input$FilterDeliveryInput(
                              inProgress: true,
                            ),
                          ),
                          fetchPolicy: FetchPolicy.cacheAndNetwork,
                        ),
                        builder: (result, {fetchMore, refetch}) {
                          // Build a refetch-safe refresh using fetchMore(page:1) that REPLACES items
                          _refreshOngoing = (fetchMore == null)
                              ? null
                              : () async {
                                  _resetOngoingState();
                                  await fetchMore(
                                    FetchMoreOptions$Query$GetAllUserDeliveries(
                                      variables:
                                          Variables$Query$GetAllUserDeliveries(
                                        page: 1,
                                        limit: _limit,
                                        filterDeliveryInput:
                                            Input$FilterDeliveryInput(
                                          inProgress: true,
                                        ),
                                      ),
                                      updateQuery: (previous, fetched) {
                                        final nextList =
                                            (fetched?['getAllUserDeliveries']
                                                    ?['items'] as List?) ??
                                                <dynamic>[];
                                        final prevRoot =
                                            Map<String, dynamic>.from(
                                                previous ?? {});
                                        final prevEnvelope =
                                            Map<String, dynamic>.from(
                                          (previous?['getAllUserDeliveries']
                                                  as Map?) ??
                                              {},
                                        );
                                        final nextEnvelope =
                                            Map<String, dynamic>.from(
                                          (fetched?['getAllUserDeliveries']
                                                  as Map?) ??
                                              {},
                                        );
                                        return {
                                          ...prevRoot,
                                          'getAllUserDeliveries': {
                                            ...prevEnvelope,
                                            ...nextEnvelope,
                                            'items':
                                                nextList, // replace, not append
                                          },
                                        };
                                      },
                                    ),
                                  );
                                };

                          if (result.isLoading || result.hasException) {
                            return const SizedBox.shrink();
                          }
                          final items =
                              result.parsedData?.getAllUserDeliveries.items ??
                                  [];

                          // hasMore logic
                          if (_ongoingPage == 1 && !_awaitingOngoingAppend) {
                            _ongoingHasMore = items.length >= _limit;
                          }
                          if (_awaitingOngoingAppend) {
                            final added = items.length - _ongoingPrevLen;
                            if (added < _limit) _ongoingHasMore = false;
                            _awaitingOngoingAppend = false;
                          }

                          // capture fetchMore with merge for next pages
                          _fetchMoreOngoing = (fetchMore == null)
                              ? null
                              : () async {
                                  if (_ongoingLoadingMore || !_ongoingHasMore)
                                    return;
                                  final currentLen = items.length;
                                  setState(() {
                                    _ongoingLoadingMore = true;
                                    _awaitingOngoingAppend = true;
                                    _ongoingPrevLen = currentLen;
                                  });
                                  final nextPage = _ongoingPage + 1;
                                  try {
                                    await fetchMore(
                                      FetchMoreOptions$Query$GetAllUserDeliveries(
                                        variables:
                                            Variables$Query$GetAllUserDeliveries(
                                          page: nextPage,
                                          limit: _limit,
                                          filterDeliveryInput:
                                              Input$FilterDeliveryInput(
                                            inProgress: true,
                                          ),
                                        ),
                                        updateQuery: (previous, fetched) {
                                          final prevList =
                                              (previous?['getAllUserDeliveries']
                                                      ?['items'] as List?) ??
                                                  <dynamic>[];
                                          final nextList =
                                              (fetched?['getAllUserDeliveries']
                                                      ?['items'] as List?) ??
                                                  <dynamic>[];
                                          final merged = [
                                            ...prevList,
                                            ...nextList
                                          ];

                                          final prevRoot =
                                              Map<String, dynamic>.from(
                                                  previous ?? {});
                                          final prevEnvelope =
                                              Map<String, dynamic>.from(
                                            (previous?['getAllUserDeliveries']
                                                    as Map?) ??
                                                {},
                                          );
                                          final nextEnvelope =
                                              Map<String, dynamic>.from(
                                            (fetched?['getAllUserDeliveries']
                                                    as Map?) ??
                                                {},
                                          );
                                          return {
                                            ...prevRoot,
                                            'getAllUserDeliveries': {
                                              ...prevEnvelope,
                                              ...nextEnvelope,
                                              'items': merged,
                                            },
                                          };
                                        },
                                      ),
                                    );
                                    _ongoingPage = nextPage;
                                  } finally {
                                    if (mounted) {
                                      setState(() {
                                        _ongoingLoadingMore = false;
                                      });
                                    }
                                  }
                                };

                          if (items.isEmpty) {
                            return const Padding(
                              padding: EdgeInsets.only(top: 75),
                              child: EmptyState(
                                  message: 'You have no ongoing delivery'),
                            );
                          }

                          return Column(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              Delivery(items: items),
                              if (_ongoingLoadingMore)
                                const Padding(
                                  padding: EdgeInsets.symmetric(vertical: 12),
                                  child: Center(
                                    child: SizedBox(
                                      width: 20,
                                      height: 20,
                                      child: CircularProgressIndicator(
                                          strokeWidth: 2),
                                    ),
                                  ),
                                ),
                            ],
                          );
                        },
                      ),
                    if (isDelivered)
                      Query$GetAllUserDeliveries$Widget(
                        options: Options$Query$GetAllUserDeliveries(
                          variables: Variables$Query$GetAllUserDeliveries(
                            page: 1,
                            limit: _limit,
                            filterDeliveryInput:
                                Input$FilterDeliveryInput(status: [
                              Enum$DeliveryStatus.Delivered,
                              Enum$DeliveryStatus.Cancelled,
                            ]),
                          ),
                          fetchPolicy: FetchPolicy.cacheAndNetwork,
                        ),
                        builder: (result, {fetchMore, refetch}) {
                          // Build a refetch-safe refresh using fetchMore(page:1) that REPLACES items
                          _refreshHistory = (fetchMore == null)
                              ? null
                              : () async {
                                  _resetHistoryState();
                                  await fetchMore(
                                    FetchMoreOptions$Query$GetAllUserDeliveries(
                                      variables:
                                          Variables$Query$GetAllUserDeliveries(
                                        page: 1,
                                        limit: _limit,
                                        filterDeliveryInput:
                                            Input$FilterDeliveryInput(
                                          status: [
                                            Enum$DeliveryStatus.Delivered,
                                            Enum$DeliveryStatus.Cancelled,
                                          ],
                                        ),
                                      ),
                                      updateQuery: (previous, fetched) {
                                        final nextList =
                                            (fetched?['getAllUserDeliveries']
                                                    ?['items'] as List?) ??
                                                <dynamic>[];
                                        final prevRoot =
                                            Map<String, dynamic>.from(
                                                previous ?? {});
                                        final prevEnvelope =
                                            Map<String, dynamic>.from(
                                          (previous?['getAllUserDeliveries']
                                                  as Map?) ??
                                              {},
                                        );
                                        final nextEnvelope =
                                            Map<String, dynamic>.from(
                                          (fetched?['getAllUserDeliveries']
                                                  as Map?) ??
                                              {},
                                        );
                                        return {
                                          ...prevRoot,
                                          'getAllUserDeliveries': {
                                            ...prevEnvelope,
                                            ...nextEnvelope,
                                            'items':
                                                nextList, // replace, not append
                                          },
                                        };
                                      },
                                    ),
                                  );
                                };

                          if (result.isLoading || result.hasException) {
                            return const SizedBox.shrink();
                          }
                          final items =
                              result.parsedData?.getAllUserDeliveries.items ??
                                  [];

                          // hasMore logic
                          if (_historyPage == 1 && !_awaitingHistoryAppend) {
                            _historyHasMore = items.length >= _limit;
                          }
                          if (_awaitingHistoryAppend) {
                            final added = items.length - _historyPrevLen;
                            if (added < _limit) _historyHasMore = false;
                            _awaitingHistoryAppend = false;
                          }

                          // capture fetchMore with merge for next pages
                          _fetchMoreHistory = (fetchMore == null)
                              ? null
                              : () async {
                                  if (_historyLoadingMore || !_historyHasMore)
                                    return;
                                  final currentLen = items.length;
                                  setState(() {
                                    _historyLoadingMore = true;
                                    _awaitingHistoryAppend = true;
                                    _historyPrevLen = currentLen;
                                  });
                                  final nextPage = _historyPage + 1;
                                  try {
                                    await fetchMore(
                                      FetchMoreOptions$Query$GetAllUserDeliveries(
                                        variables:
                                            Variables$Query$GetAllUserDeliveries(
                                          page: nextPage,
                                          limit: _limit,
                                          filterDeliveryInput:
                                              Input$FilterDeliveryInput(
                                            status: [
                                              Enum$DeliveryStatus.Delivered,
                                              Enum$DeliveryStatus.Cancelled,
                                            ],
                                          ),
                                        ),
                                        updateQuery: (previous, fetched) {
                                          final prevList =
                                              (previous?['getAllUserDeliveries']
                                                      ?['items'] as List?) ??
                                                  <dynamic>[];
                                          final nextList =
                                              (fetched?['getAllUserDeliveries']
                                                      ?['items'] as List?) ??
                                                  <dynamic>[];
                                          final merged = [
                                            ...prevList,
                                            ...nextList
                                          ];

                                          final prevRoot =
                                              Map<String, dynamic>.from(
                                                  previous ?? {});
                                          final prevEnvelope =
                                              Map<String, dynamic>.from(
                                            (previous?['getAllUserDeliveries']
                                                    as Map?) ??
                                                {},
                                          );
                                          final nextEnvelope =
                                              Map<String, dynamic>.from(
                                            (fetched?['getAllUserDeliveries']
                                                    as Map?) ??
                                                {},
                                          );
                                          return {
                                            ...prevRoot,
                                            'getAllUserDeliveries': {
                                              ...prevEnvelope,
                                              ...nextEnvelope,
                                              'items': merged,
                                            },
                                          };
                                        },
                                      ),
                                    );
                                    _historyPage = nextPage;
                                  } finally {
                                    if (mounted) {
                                      setState(() {
                                        _historyLoadingMore = false;
                                      });
                                    }
                                  }
                                };

                          if (items.isEmpty) {
                            return const Padding(
                              padding: EdgeInsets.only(top: 75),
                              child: EmptyState(
                                  message: 'You have no delivery history'),
                            );
                          }

                          return Column(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              DeliveryHistory(items: items),
                              if (_historyLoadingMore)
                                const Padding(
                                  padding: EdgeInsets.symmetric(vertical: 12),
                                  child: Center(
                                    child: SizedBox(
                                      width: 20,
                                      height: 20,
                                      child: CircularProgressIndicator(
                                          strokeWidth: 2),
                                    ),
                                  ),
                                ),
                            ],
                          );
                        },
                      ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
