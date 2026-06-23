import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hugeicons/hugeicons.dart';
import 'package:thelivry_mobile_app/providers/chat.dart';
import 'package:thelivry_mobile_app/providers/home.dart';
import 'package:thelivry_mobile_app/screens/chat/chat_inbox.dart';
import 'package:thelivry_mobile_app/utils/initials.dart';
import 'package:thelivry_mobile_app/utils/time_format.dart';
import 'package:thelivry_mobile_app/widgets/empty_state/empty_state.dart';
import 'package:thelivry_mobile_app/widgets/input/input.dart';

class ChatScreen extends ConsumerStatefulWidget {
  const ChatScreen({super.key});
  static const route = '/chat';

  @override
  ConsumerState<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends ConsumerState<ChatScreen> {
  final TextEditingController _searchCtrl = TextEditingController();
  final ScrollController _scrollCtrl = ScrollController();

  @override
  void initState() {
    super.initState();
    _scrollCtrl.addListener(_onScroll);
  }

  @override
  void dispose() {
    _scrollCtrl.removeListener(_onScroll);
    _scrollCtrl.dispose();
    _searchCtrl.dispose();
    super.dispose();
  }

  void _onScroll() {
    final notifier = ref.read(dmsProvider.notifier);
    if (_scrollCtrl.position.pixels >=
            _scrollCtrl.position.maxScrollExtent - 200 &&
        notifier.hasMore &&
        !notifier.isLoadingMore) {
      notifier.loadMore();
    }
  }

  @override
  Widget build(BuildContext context) {
    final dms = ref.watch(dmsProvider);
    final notifier = ref.watch(dmsProvider.notifier);
    final user = ref.read(userProvider);

    return GestureDetector(
      onTap: () {
        FocusScope.of(context).requestFocus(FocusNode());
      },
      child: GestureDetector(
        onTap: () => FocusScope.of(context).unfocus(),
        child: Padding(
          padding: EdgeInsets.fromLTRB(16, 10, 16, 30),
          child: Column(
            spacing: 20,
            children: [
              Input(
                hintText: 'Search',
                prefixIcon: Padding(
                  padding: const EdgeInsets.all(10.0),
                  child: const HugeIcon(
                    icon: HugeIcons.strokeRoundedSearch01,
                    color: Color(0xFFA7AAA7),
                    size: 22,
                  ),
                ),
              ),
              Expanded(
                child: RefreshIndicator(
                  onRefresh: () async {
                    ref.invalidate(dmsProvider);
                  },
                  child: dms.isEmpty
                      ? ListView(
                          physics: const AlwaysScrollableScrollPhysics(),
                          children: const [
                            SizedBox(height: 100),
                            Center(
                              child: EmptyState(
                                message:
                                    'You have no chat history, start an order from the homepage so we can have something to talk about here',
                              ),
                            ),
                          ],
                        )
                      : ListView.separated(
                          controller: _scrollCtrl,
                          padding: const EdgeInsets.only(bottom: 30),
                          itemCount:
                              dms.length + (notifier.isLoadingMore ? 1 : 0),
                          separatorBuilder: (_, __) => const Divider(
                            height: 1,
                            color: Color(0xFFEFEFEF),
                          ),
                          itemBuilder: (context, index) {
                            if (index >= dms.length) {
                              return const Padding(
                                padding: EdgeInsets.symmetric(vertical: 16),
                                child: Center(
                                  child: SizedBox(
                                    height: 20,
                                    width: 20,
                                    child: CircularProgressIndicator(
                                        strokeWidth: 2),
                                  ),
                                ),
                              );
                            }

                            final t = dms[index];
                            final selfId = user?.id;
                            final lmsg = t.lastMessage;

                            final other = t.participants.firstWhere(
                              (p) => p.id != selfId,
                              orElse: () => t.participants.first,
                            );
                            String otherName =
                                "${initial(other.firstName)} ${initial(other.lastName)}";

                            return GestureDetector(
                              onTap: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (ctx) => ChatInboxScreen(dm: t),
                                  ),
                                );
                              },
                              child: Container(
                                padding: EdgeInsets.symmetric(vertical: 12),
                                child: Row(
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  spacing: 16,
                                  children: [
                                    Stack(
                                      children: [
                                        CircleAvatar(
                                          radius: 24,
                                          backgroundColor:
                                              const Color(0xFFF5F5F5),
                                          child: Text(
                                            otherName,
                                            style: Theme.of(context)
                                                .textTheme
                                                .bodySmall,
                                          ),
                                        ),
                                        // Positioned(
                                        //   bottom: 2,
                                        //   right: 2,
                                        //   child: Container(
                                        //     width: 12,
                                        //     height: 12,
                                        //     decoration: BoxDecoration(
                                        //       color: Colors.green,
                                        //       shape: BoxShape.circle,
                                        //       border: Border.all(
                                        //         color: Colors.white,
                                        //         width: 2,
                                        //       ),
                                        //     ),
                                        //   ),
                                        // ),
                                      ],
                                    ),
                                    Expanded(
                                      child: Column(
                                        spacing: 4,
                                        children: [
                                          Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.spaceBetween,
                                            crossAxisAlignment:
                                                CrossAxisAlignment.center,
                                            children: [
                                              Text(
                                                t.delivery?.deliveryId ?? '',
                                                style: Theme.of(context)
                                                    .textTheme
                                                    .labelLarge,
                                              ),
                                              Text(
                                                formatTime(t.updatedAt),
                                                style: Theme.of(context)
                                                    .textTheme
                                                    .bodySmall!
                                                    .copyWith(
                                                      color: Color(0xFFA7AAA7),
                                                    ),
                                              ),
                                            ],
                                          ),
                                          Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.spaceBetween,
                                            crossAxisAlignment:
                                                CrossAxisAlignment.center,
                                            children: [
                                              if (lmsg != null)
                                                Text(
                                                  // TODO - handle the cases of attachment
                                                  lmsg.message ?? '',
                                                  style: Theme.of(context)
                                                      .textTheme
                                                      .bodyMedium!
                                                      .copyWith(
                                                        color: const Color(
                                                            0xFF7D827D),
                                                      ),
                                                ),
                                              if (lmsg != null &&
                                                  lmsg.readIds != null &&
                                                  lmsg.readIds!
                                                      .contains(user!.id))
                                                Container(
                                                  height: 22,
                                                  width: 22,
                                                  decoration:
                                                      const BoxDecoration(
                                                    shape: BoxShape.circle,
                                                    color: Color(0xFF76BC76),
                                                  ),
                                                  // child: const Center(
                                                  //   child: Text(
                                                  //     "2",
                                                  //     style: TextStyle(
                                                  //       fontSize: 12,
                                                  //       color: Colors.white,
                                                  //     ),
                                                  //   ),
                                                  // ),
                                                ),
                                            ],
                                          )
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            );
                          },
                        ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
