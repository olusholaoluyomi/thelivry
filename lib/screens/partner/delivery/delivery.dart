import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:graphql_flutter/graphql_flutter.dart';
import 'package:thelivry_mobile_app/generated/delivery/queries.gql.dart';
import 'package:thelivry_mobile_app/generated/schema.graphql.dart';
import 'package:thelivry_mobile_app/widgets/delivery/delivery_partner.dart';
import 'package:thelivry_mobile_app/widgets/delivery/history_partner.dart';
import 'package:thelivry_mobile_app/widgets/empty_state/empty_state.dart';

class PartnerDeliveriesScreen extends ConsumerStatefulWidget {
  const PartnerDeliveriesScreen({super.key});
  static const route = '/deliveries';

  @override
  ConsumerState<PartnerDeliveriesScreen> createState() =>
      _PartnerDeliveriesScreenState();
}

class _PartnerDeliveriesScreenState
    extends ConsumerState<PartnerDeliveriesScreen> {
  final ScrollController _scrollCtrl = ScrollController();

  // Capture refresh callbacks
  Future<void> Function()? _refreshOngoing;
  Future<void> Function()? _refreshHistory;

  // Pagination config
  static const int _limit = 20;
  static const double _paginationThreshold = 200;

  // History pagination state
  int _historyPage = 1;
  bool _historyHasMore = true;
  bool _historyLoadingMore = false;
  int _historyPrevLen = 0;
  bool _awaitingHistoryAppend = false;
  Future<void> Function()? _fetchMoreHistory;

  // Shared empty-state tracking
  bool _ongoingLoaded = false;
  bool _historyLoaded = false;
  bool _ongoingIsEmpty = false;
  bool _historyIsEmpty = false;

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
      // Only paginate history
      _fetchMoreHistory?.call();
    }
  }

  // Removed: _resetOngoingState (not needed)

  void _resetHistoryState() {
    _historyPage = 1;
    _historyHasMore = true;
    _historyLoadingMore = false;
    _historyPrevLen = 0;
    _awaitingHistoryAppend = false;
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        FocusScope.of(context).requestFocus(FocusNode());
      },
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16.0),
        child: Column(
          spacing: 10,
          children: [
            Expanded(
              child: RefreshIndicator(
                onRefresh: () async {
                  // Removed: _resetOngoingState();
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
                    Query$GetAllPartnerDeliveries$Widget(
                      options: Options$Query$GetAllPartnerDeliveries(
                        variables: Variables$Query$GetAllPartnerDeliveries(
                          page: 1,
                          limit: 1, // only one result
                          filterDeliveryInput: Input$FilterDeliveryInput(
                            inProgress: true,
                          ),
                        ),
                        fetchPolicy: FetchPolicy.cacheAndNetwork,
                      ),
                      builder: (result, {fetchMore, refetch}) {
                        // Refresh only (no pagination for ongoing)
                        _refreshOngoing = refetch != null
                            ? () async => await refetch()
                            : null;

                        if (result.isLoading || result.hasException) {
                          return const SizedBox.shrink();
                        }
                        final items =
                            result.parsedData?.getAllPartnerDeliveries.items ??
                                [];

                        // Update shared empty-state flags
                        WidgetsBinding.instance.addPostFrameCallback((_) {
                          if (!mounted) return;
                          final loaded = true;
                          final isEmpty = items.isEmpty;
                          if (_ongoingLoaded != loaded ||
                              _ongoingIsEmpty != isEmpty) {
                            setState(() {
                              _ongoingLoaded = loaded;
                              _ongoingIsEmpty = isEmpty;
                            });
                          }
                        });

                        if (items.isEmpty) {
                          // No per-section empty state; defer to shared one.
                          return const SizedBox.shrink();
                        }

                        return DeliveryPartner(items: items);
                      },
                    ),
                    Query$GetAllPartnerDeliveries$Widget(
                      options: Options$Query$GetAllPartnerDeliveries(
                        variables: Variables$Query$GetAllPartnerDeliveries(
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
                        // Refresh history via fetchMore(page:1) replace, pagination remains for history
                        _refreshHistory = (fetchMore == null)
                            ? null
                            : () async {
                                _resetHistoryState();
                                await fetchMore(
                                  FetchMoreOptions$Query$GetAllPartnerDeliveries(
                                    variables:
                                        Variables$Query$GetAllPartnerDeliveries(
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
                                          (fetched?['getAllPartnerDeliveries']
                                                  ?['items'] as List?) ??
                                              <dynamic>[];
                                      final prevRoot =
                                          Map<String, dynamic>.from(
                                              previous ?? {});
                                      final prevEnvelope =
                                          Map<String, dynamic>.from(
                                        (previous?['getAllPartnerDeliveries']
                                                as Map?) ??
                                            {},
                                      );
                                      final nextEnvelope =
                                          Map<String, dynamic>.from(
                                        (fetched?['getAllPartnerDeliveries']
                                                as Map?) ??
                                            {},
                                      );
                                      return {
                                        ...prevRoot,
                                        'getAllPartnerDeliveries': {
                                          ...prevEnvelope,
                                          ...nextEnvelope,
                                          'items': nextList,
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
                            result.parsedData?.getAllPartnerDeliveries.items ??
                                [];

                        // Update shared empty-state flags
                        WidgetsBinding.instance.addPostFrameCallback((_) {
                          if (!mounted) return;
                          final loaded = true;
                          final isEmpty = items.isEmpty;
                          if (_historyLoaded != loaded ||
                              _historyIsEmpty != isEmpty) {
                            setState(() {
                              _historyLoaded = loaded;
                              _historyIsEmpty = isEmpty;
                            });
                          }
                        });

                        // hasMore logic (history only)
                        if (_historyPage == 1 && !_awaitingHistoryAppend) {
                          _historyHasMore = items.length >= _limit;
                        }
                        if (_awaitingHistoryAppend) {
                          final added = items.length - _historyPrevLen;
                          if (added < _limit) _historyHasMore = false;
                          _awaitingHistoryAppend = false;
                        }

                        // capture fetchMore with merge for next pages (history only)
                        _fetchMoreHistory = (fetchMore == null)
                            ? null
                            : () async {
                                if (_historyLoadingMore || !_historyHasMore) {
                                  return;
                                }
                                final currentLen = items.length;
                                setState(() {
                                  _historyLoadingMore = true;
                                  _awaitingHistoryAppend = true;
                                  _historyPrevLen = currentLen;
                                });
                                final nextPage = _historyPage + 1;
                                try {
                                  await fetchMore(
                                    FetchMoreOptions$Query$GetAllPartnerDeliveries(
                                      variables:
                                          Variables$Query$GetAllPartnerDeliveries(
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
                                        final prevList = (previous?[
                                                    'getAllPartnerDeliveries']
                                                ?['items'] as List?) ??
                                            <dynamic>[];
                                        final nextList =
                                            (fetched?['getAllPartnerDeliveries']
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
                                          (previous?['getAllPartnerDeliveries']
                                                  as Map?) ??
                                              {},
                                        );
                                        final nextEnvelope =
                                            Map<String, dynamic>.from(
                                          (fetched?['getAllPartnerDeliveries']
                                                  as Map?) ??
                                              {},
                                        );
                                        return {
                                          ...prevRoot,
                                          'getAllPartnerDeliveries': {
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
                          // No per-section empty state; defer to shared one.
                          return const SizedBox.shrink();
                        }

                        return Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            DeliveryHistoryPartner(items: items),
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
                    if (_ongoingLoaded &&
                        _historyLoaded &&
                        _ongoingIsEmpty &&
                        _historyIsEmpty)
                      const Padding(
                        padding: EdgeInsets.only(top: 75),
                        child: EmptyState(message: 'No deliveries yet'),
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
