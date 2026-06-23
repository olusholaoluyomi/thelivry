import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:thelivry_mobile_app/generated/chat/queries.gql.dart';
import 'package:thelivry_mobile_app/generated/chat/subscriptions.gql.dart';
import 'package:thelivry_mobile_app/generated/chat/mutations.gql.dart';
import 'package:thelivry_mobile_app/generated/schema.graphql.dart';
import 'package:thelivry_mobile_app/graphql/client.dart';
import 'package:thelivry_mobile_app/providers/home.dart';
import 'package:thelivry_mobile_app/db/chat_db.dart';
import 'package:thelivry_mobile_app/providers/partner_mode.dart';

typedef DM = Query$GetUserDeliveryDms$getUserDeliveryDms;
typedef ChatMessage = Query$GetMessageByDm$getMessageByDm;
typedef ChatChange = Subscription$ChatChange$chatChange;

// Tunables for memory footprint
// Removed: const kMaxDmsInMemory = 100;
const kMaxMessagesInMemory = 200;
// New: page size for messages
const kDmsPageSize = 50;
const kMessagesPageSize = 50;

// Create a DB instance per mode. Old instance is closed on switch.
final chatDbProvider = Provider<ChatDb>((ref) {
  final isPartner = ref.watch(partnerModeProvider);
  final db = ChatDb(isPartner ? 'chat_partner.db' : 'chat_user.db');
  ref.onDispose(() {
    // close the DB when provider is disposed (e.g., mode switched)
    unawaited(db.close());
  });
  return db;
});

final chatChangesProvider = StreamProvider<ChatChange>((ref) {
  final userId = ref.watch(userProvider)?.id;
  if (userId == null || userId.isEmpty) {
    return const Stream.empty();
  }

  return client
      .subscribe$ChatChange(
        Options$Subscription$ChatChange(
          variables: Variables$Subscription$ChatChange(userId: userId),
        ),
      )
      .map((r) => r.parsedData?.chatChange)
      .where((e) => e != null)
      .map((e) => e!);
});

class DmsNotifier extends Notifier<List<DM>> {
  // Pagination state
  bool _isLoadingMore = false;
  bool _hasMore = true;
  int _page = 1; // 1-based page index

  bool get isLoadingMore => _isLoadingMore;
  bool get hasMore => _hasMore;

  @override
  List<DM> build() {
    final userId = ref.watch(userProvider)?.id;
    // Watch partner mode to reload from its DB when toggled
    ref.watch(partnerModeProvider);

    // reset pagination flags on rebuild (e.g., user/mode change)
    _isLoadingMore = false;
    _hasMore = true;
    _page = 1;

    if (userId == null || userId.isEmpty) return [];

    // Initial load (and re-load after mode switches)
    Future.microtask(() async {
      state = [];
      await _loadFirstPageFromDb();
      // Fetch latest DMs from the server and upsert into SQLite,
      // then reload first page from DB
      unawaited(_refreshFromServer());
    });

    // Live subscription
    ref.listen<AsyncValue<ChatChange>>(
      chatChangesProvider,
      (prev, next) {
        next.whenData((change) {
          if (change.action == Enum$ChatActions.NewMessage) {
            final dm = change.dm;
            if (dm == null) return;

            _upsert(DM.fromJson(dm.toJson()));

            final msg = change.message;
            if (msg != null) {
              final chatMsg = ChatMessage.fromJson(msg.toJson());
              Future.microtask(
                () => ref.read(chatDbProvider).upsertMessage(dm.id, chatMsg),
              );
            }
          } else if (change.action == Enum$ChatActions.ReadMessage) {
            final msg = change.message;
            if (msg != null) {
              final chatMsg = ChatMessage.fromJson(msg.toJson());
              Future.microtask(
                () => ref.read(chatDbProvider).updateMessageById(chatMsg),
              );
            }
          }
        });
      },
    );

    return [];
  }

  // Loads only the first page from SQLite
  Future<void> _loadFirstPageFromDb() async {
    final db = ref.read(chatDbProvider);
    final firstPage = await db.getDms(limit: kDmsPageSize, page: 1);
    state = firstPage;
    _page = 1;
    _hasMore = firstPage.length == kDmsPageSize;
    _isLoadingMore = false;
  }

  // Paginate more from SQLite (call from UI on scroll)
  Future<void> loadMore() async {
    if (_isLoadingMore || !_hasMore) return;
    _isLoadingMore = true;
    try {
      if (state.isEmpty) {
        await _loadFirstPageFromDb();
        return;
      }
      final db = ref.read(chatDbProvider);
      final nextPageIndex = _page + 1;
      final nextPage =
          await db.getDms(limit: kDmsPageSize, page: nextPageIndex);
      if (nextPage.isEmpty) {
        _hasMore = false;
        return;
      }
      final existingIds = state.map((e) => e.id).toSet();
      state = [...state, ...nextPage.where((d) => !existingIds.contains(d.id))];
      _page = nextPageIndex;
      _hasMore = nextPage.length == kDmsPageSize;
    } finally {
      _isLoadingMore = false;
    }
  }

  // Fetch fresh DMs from backend, persist to SQLite, then reload first page.
  Future<void> _refreshFromServer() async {
    try {
      final res = await client.query$GetUserDeliveryDms(
        Options$Query$GetUserDeliveryDms(
            // variables: Variables$Query$GetUserDeliveryDms(userId: ref.read(userProvider)!.id),
            // fetchPolicy: FetchPolicy.networkOnly,
            ),
      );
      final serverItems = res.parsedData?.getUserDeliveryDms ?? const <DM>[];
      if (serverItems.isEmpty) return;

      // Upsert into SQLite
      final db = ref.read(chatDbProvider);
      await db.upsertDms(serverItems);

      // Reset pagination and reload first page from DB
      await _loadFirstPageFromDb();
    } catch (_) {
      // Swallow errors to avoid breaking UI; cached DMs remain visible.
    }
  }

  void _upsert(DM dm) {
    final idx = state.indexWhere((d) => d.id == dm.id);
    if (idx == -1) {
      // New/updated DM to the top
      state = [dm, ...state];
    } else {
      final copy = [...state];
      copy.removeAt(idx);
      state = [dm, ...copy];
    }

    // Persist update
    Future.microtask(() => ref.read(chatDbProvider).upsertDm(dm));
  }

  void clear() => state = [];

  /// Ensure a DM exists for the given participants (and optional delivery).
  /// Returns the matching or newly created DM.
  Future<DM> ensureDm(
    String deliveryId,
    String participantId, // excludes current user
  ) async {
    final me = ref.read(userProvider)?.id;
    if (me == null || me.isEmpty) {
      throw StateError('User not available');
    }
    final wanted = [participantId, me];

    // 1) Try to reuse an existing DM from memory
    DM? existing;
    for (final d in state) {
      final ids = d.participants.map((p) => p.id).toSet();
      final deliveryOk = (d.delivery != null && d.delivery!.id == deliveryId);
      if (ids.length == wanted.length &&
          ids.containsAll(wanted) &&
          deliveryOk) {
        existing = d;
        break;
      }
    }
    if (existing != null) return existing;

    // 2) Create on server (adapt the mutation/variables to your schema)
    // NOTE: Replace CreateDm with your actual operation and variables
    final res = await client.mutate$CreateDm(
      Options$Mutation$CreateDm(
        variables: Variables$Mutation$CreateDm(
          participantId: participantId,
          deliveryId: deliveryId, // if your schema accepts it
        ),
      ),
    );

    final created = res.parsedData?.createDm;
    if (created == null) {
      throw StateError('Failed to create DM');
    }

    final dm = DM.fromJson(created.toJson());

    // 3) Persist and update state
    await ref.read(chatDbProvider).upsertDm(dm);
    _upsert(dm);

    return dm;
  }

  /// Convenience helper for 1:1 chats
  // Future<DM> ensureDmWithUser(String otherUserId, String deliveryId) {
  //   return ensureDm(deliveryId: deliveryId, participantIds: [otherUserId]);
  // }
}

final dmsProvider = NotifierProvider<DmsNotifier, List<DM>>(DmsNotifier.new);

// Messages by DM (per-mode)
class MessagesByDmNotifier extends Notifier<List<ChatMessage>> {
  MessagesByDmNotifier(this.dmId);
  final String dmId;

  // Pagination state for older messages
  bool _isLoadingMore = false;
  bool _hasMore = true;
  int _page = 1; // 1-based page index

  bool get isLoadingMore => _isLoadingMore;
  bool get hasMore => _hasMore;

  @override
  List<ChatMessage> build() {
    final userId = ref.watch(userProvider)?.id;
    // Watch partner mode to switch DB
    ref.watch(partnerModeProvider);

    // reset pagination on rebuild
    _isLoadingMore = false;
    _hasMore = true;
    _page = 1;

    if (userId == null || userId.isEmpty) return [];

    // Silently fetch first page from DB on open, then refresh from server
    Future.microtask(() async {
      await _loadFirstPageFromDb();
      unawaited(_refreshFromServer());
    });

    // Live subscription: append new incoming message
    ref.listen<AsyncValue<ChatChange>>(
      chatChangesProvider,
      (prev, next) {
        next.whenData((e) {
          if (e.action == Enum$ChatActions.NewMessage) {
            final lm = e.dm?.lastMessage;
            if (e.dm?.id != dmId || lm == null) return;
            final msg = ChatMessage.fromJson(lm.toJson());
            append(msg);
            Future.microtask(
              () => ref.read(chatDbProvider).upsertMessage(dmId, msg),
            );
          } else if (e.action == Enum$ChatActions.ReadMessage) {
            final m = e.message;
            if (m == null) return;
            final msg = ChatMessage.fromJson(m.toJson());
            update(msg);
            Future.microtask(
              () => ref.read(chatDbProvider).updateMessageById(msg),
            );
          }
        });
      },
    );

    return [];
  }

  // Loads only the first page from SQLite
  Future<void> _loadFirstPageFromDb() async {
    final db = ref.read(chatDbProvider);
    final page1 = await db.getMessagesPage(
      dmId,
      limit: kMessagesPageSize,
      page: 1,
    );
    state = page1;
    _page = 1;
    _hasMore = page1.length == kMessagesPageSize;
    _isLoadingMore = false;
  }

  // Refresh latest messages from backend, persist to SQLite, then reload first page.
  Future<void> _refreshFromServer() async {
    try {
      final res = await client.query$GetMessageByDm(
        Options$Query$GetMessageByDm(
          variables: Variables$Query$GetMessageByDm(
            dmId: dmId,
          ),
        ),
      );
      final serverItems =
          res.parsedData?.getMessageByDm ?? const <ChatMessage>[];
      if (serverItems.isEmpty) return;

      final db = ref.read(chatDbProvider);
      await db.upsertMessages(dmId, serverItems);

      // Reload from DB so ordering matches persisted data
      await _loadFirstPageFromDb();
    } catch (_) {
      // Keep cached messages visible on error
    }
  }

  // Fetch older messages (call when user scrolls to top)
  Future<void> loadMoreOlder() async {
    if (_isLoadingMore || !_hasMore) return;
    _isLoadingMore = true;
    try {
      if (state.isEmpty) {
        await _loadFirstPageFromDb();
        return;
      }

      final db = ref.read(chatDbProvider);
      final nextPageIndex = _page + 1;
      final nextPage = await db.getMessagesPage(
        dmId,
        limit: kMessagesPageSize,
        page: nextPageIndex,
      );

      if (nextPage.isEmpty) {
        _hasMore = false;
        return;
      }

      final existingIds = state.map((m) => m.id).toSet();
      final older = nextPage.where((m) => !existingIds.contains(m.id)).toList();
      state = [...older, ...state];

      _page = nextPageIndex;
      _hasMore = nextPage.length == kMessagesPageSize;

      if (state.length > kMaxMessagesInMemory) {
        state = state.sublist(state.length - kMaxMessagesInMemory);
      }
    } finally {
      _isLoadingMore = false;
    }
  }

  void append(ChatMessage msg) {
    if (state.any((m) => m.id == msg.id)) return;
    final next = [...state, msg];
    state = next.length <= kMaxMessagesInMemory
        ? next
        : next.sublist(next.length - kMaxMessagesInMemory);
  }

  void update(ChatMessage msg) {
    final i = state.indexWhere((m) => m.id == msg.id);
    if (i == -1) return;
    final next = [...state];
    next[i] = msg;
    state = next;
  }
}

final messagesByDmProvider = NotifierProvider.family
    .autoDispose<MessagesByDmNotifier, List<ChatMessage>, String>(
  MessagesByDmNotifier.new,
);

/// Eagerly initialize chat (DMs + subscription) for the current user.
// Stays the same; it will use the active mode's DB via chatDbProvider.
final chatBootstrapProvider = Provider<void>((ref) {
  ref.watch(dmsProvider);
  ref.watch(chatChangesProvider);
});
