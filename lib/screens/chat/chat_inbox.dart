import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hugeicons/hugeicons.dart';
import 'package:thelivry_mobile_app/generated/chat/queries.gql.dart';
import 'package:thelivry_mobile_app/providers/chat.dart';
import 'package:thelivry_mobile_app/providers/home.dart';
import 'package:thelivry_mobile_app/utils/initials.dart';
import 'package:thelivry_mobile_app/widgets/button/index.dart';
import 'package:thelivry_mobile_app/widgets/chat/call_dialog.dart';
import 'package:thelivry_mobile_app/widgets/chat/chat_header.dart';
import 'package:thelivry_mobile_app/widgets/chat/chat_input.dart';
import 'package:thelivry_mobile_app/widgets/chat/date_separator.dart';

class ChatInboxScreen extends ConsumerStatefulWidget {
  final Query$GetUserDeliveryDms$getUserDeliveryDms dm;
  const ChatInboxScreen({super.key, required this.dm});

  @override
  ConsumerState<ChatInboxScreen> createState() => _ChatInboxScreenState();
}

class _ChatInboxScreenState extends ConsumerState<ChatInboxScreen> {
  final _scrollController = ScrollController();

  String? replyMessage;

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScrollTopLoadOlder);
  }

  @override
  void dispose() {
    _scrollController.removeListener(_onScrollTopLoadOlder);
    _scrollController.dispose();
    super.dispose();
  }

  void _onScrollTopLoadOlder() {
    if (!_scrollController.hasClients) return;
    if (_scrollController.position.pixels <= 24) {
      ref.read(messagesByDmProvider(widget.dm.id).notifier).loadMoreOlder();
      // Force a rebuild to reflect isLoadingMore/hasMore (non-reactive flags)
      setState(() {});
    }
  }

  @override
  Widget build(BuildContext context) {
    final user = ref.read(userProvider);
    final other = widget.dm.participants.firstWhere(
      (p) => p.id != user?.id,
      orElse: () => widget.dm.participants.first,
    );
    final name = "${other.firstName} ${other.lastName}";
    final otherName = "${initial(other.firstName)} ${initial(other.lastName)}";

    final msgs = ref.read(messagesByDmProvider(widget.dm.id));
    final messagesNotifier =
        ref.read(messagesByDmProvider(widget.dm.id).notifier);
    final isLoadingMore = messagesNotifier.isLoadingMore;
    final hasMore = messagesNotifier.hasMore;

    return Scaffold(
        body: SafeArea(
            child: GestureDetector(
      onTap: () {
        FocusScope.of(context).requestFocus(FocusNode());
      },
      child: SizedBox(
        height: double.infinity,
        child: Column(children: [
          ChatHeader(
            initials: otherName,
            name: name,
            time: '5:30',
            onBack: Navigator.of(context).pop,
            onCall: () {
              showDialog(
                context: context,
                builder: (context) => CallDialog(
                  initials: otherName,
                  name: name,
                ),
              );
            },
            onMenuSelect: (value) {
              if (value == "Delete chat") {}
            },
          ),
          Expanded(
            child: msgs.isEmpty
                ? const Center(
                    child: Text(
                      'No messages yet',
                      style: TextStyle(color: Color(0xFFA7AAA7)),
                    ),
                  )
                : Column(
                    children: [
                      // DateSeparator(label: 'Today'),
                      Expanded(
                        child: ListView.builder(
                          controller: _scrollController,
                          reverse: false,
                          padding: const EdgeInsets.symmetric(
                            horizontal: 15,
                            vertical: 20,
                          ),
                          itemCount:
                              msgs.length + (isLoadingMore && hasMore ? 1 : 0),
                          itemBuilder: (context, index) {
                            final message = msgs[index];
                            final isMe = message.sender.id == user?.id;

                            return GestureDetector(
                              // onLongPressStart: (details) async {
                              //   final selected = await showMenu<String>(
                              //     context: context,
                              //     color: Colors.white,
                              //     position: RelativeRect.fromLTRB(
                              //       details.globalPosition.dx,
                              //       details.globalPosition.dy,
                              //       MediaQuery.of(context).size.width -
                              //           details.globalPosition.dx,
                              //       MediaQuery.of(context).size.height -
                              //           details.globalPosition.dy,
                              //     ),
                              //     items: [
                              //       PopupMenuItem(
                              //         value: "Reply",
                              //         child: GestureDetector(
                              //           onTap: () {
                              //             setState(() {
                              //               replyMessage = message["text"];
                              //             });
                              //           },
                              //           child: Padding(
                              //             padding: const EdgeInsets.only(
                              //                 top: 12, right: 8, bottom: 12, left: 8),
                              //             child: Row(
                              //               children: [
                              //                 HugeIcon(
                              //                   icon: HugeIcons
                              //                       .strokeRoundedArrowMoveUpLeft,
                              //                   size: 16,
                              //                   color: Color(0xFFA7AAA7),
                              //                 ),
                              //                 SizedBox(
                              //                   width: 10,
                              //                 ),
                              //                 const Text(
                              //                   "Reply",
                              //                   style: TextStyle(
                              //                     fontWeight: FontWeight.w400,
                              //                     fontSize: 16,
                              //                     height: 1.2,
                              //                     letterSpacing: -0.001,
                              //                   ),
                              //                 ),
                              //               ],
                              //             ),
                              //           ),
                              //         ),
                              //       ),
                              //       const PopupMenuItem(
                              //         value: "Forward",
                              //         child: Padding(
                              //           padding: EdgeInsets.only(
                              //               top: 12, right: 8, bottom: 12, left: 8),
                              //           child: Row(
                              //             children: [
                              //               HugeIcon(
                              //                 icon: HugeIcons
                              //                     .strokeRoundedArrowMoveUpRight,
                              //                 size: 24,
                              //                 color: Color(0xFFA7AAA7),
                              //               ),
                              //               SizedBox(
                              //                 width: 10,
                              //               ),
                              //               Text(
                              //                 "Forward ",
                              //                 style: TextStyle(
                              //                   fontWeight: FontWeight.w400,
                              //                   fontSize: 16,
                              //                   height: 1.2,
                              //                   letterSpacing: -0.001,
                              //                 ),
                              //               ),
                              //             ],
                              //           ),
                              //         ),
                              //       ),
                              //       const PopupMenuItem(
                              //         value: "Copy",
                              //         child: Padding(
                              //           padding: EdgeInsets.only(
                              //               top: 12, right: 8, bottom: 12, left: 8),
                              //           child: Row(
                              //             children: [
                              //               HugeIcon(
                              //                 icon: HugeIcons.strokeRoundedCopy01,
                              //                 size: 24,
                              //                 color: Color(0xFFA7AAA7),
                              //               ),
                              //               SizedBox(
                              //                 width: 10,
                              //               ),
                              //               Text(
                              //                 "Copy ",
                              //                 style: TextStyle(
                              //                   fontWeight: FontWeight.w400,
                              //                   fontSize: 16,
                              //                   height: 1.2,
                              //                   letterSpacing: -0.001,
                              //                 ),
                              //               ),
                              //             ],
                              //           ),
                              //         ),
                              //       ),
                              //       const PopupMenuItem(
                              //         value: "Report",
                              //         child: Padding(
                              //           padding: EdgeInsets.only(
                              //               top: 12, right: 8, bottom: 12, left: 8),
                              //           child: Row(
                              //             children: [
                              //               HugeIcon(
                              //                 icon: HugeIcons.strokeRoundedAlert02,
                              //                 size: 24,
                              //                 color: Color(0xFFA7AAA7),
                              //               ),
                              //               SizedBox(
                              //                 width: 10,
                              //               ),
                              //               Text(
                              //                 "Report",
                              //                 style: TextStyle(
                              //                   fontWeight: FontWeight.w400,
                              //                   fontSize: 16,
                              //                   height: 1.2,
                              //                   letterSpacing: -0.001,
                              //                 ),
                              //               ),
                              //             ],
                              //           ),
                              //         ),
                              //       ),
                              //       PopupMenuItem(
                              //         value: "Delete chat",
                              //         child: GestureDetector(
                              //           onTap: () {
                              //             Navigator.pop(context);
                              //             showDialog(
                              //               context: context,
                              //               builder: (context) => AlertDialog(
                              //                 shape: RoundedRectangleBorder(
                              //                   borderRadius:
                              //                       BorderRadius.circular(24),
                              //                 ),
                              //                 titlePadding: const EdgeInsets.only(
                              //                     top: 40, right: 18),
                              //                 title: Align(
                              //                   alignment: Alignment.topRight,
                              //                   child: GestureDetector(
                              //                     onTap: () => Navigator.pop(context),
                              //                     child: const Icon(Icons.close,
                              //                         color: Color(0xFF5A5E5A)),
                              //                   ),
                              //                 ),
                              //                 content: Column(
                              //                   mainAxisSize: MainAxisSize.min,
                              //                   mainAxisAlignment:
                              //                       MainAxisAlignment.center,
                              //                   crossAxisAlignment:
                              //                       CrossAxisAlignment.center,
                              //                   children: [
                              //                     const Text(
                              //                       'Delete message?',
                              //                       style: TextStyle(
                              //                           fontSize: 20,
                              //                           fontWeight: FontWeight.w500),
                              //                     ),
                              //                     const SizedBox(height: 30),
                              //                     Button(
                              //                       text: 'Delete',
                              //                       variant: Variant.red,
                              //                       type: Type.outline,
                              //                       onPressed: () {
                              //                         Navigator.pop(context);
                              //                       },
                              //                     ),
                              //                   ],
                              //                 ),
                              //               ),
                              //             );
                              //           },
                              //           child: Padding(
                              //             padding: const EdgeInsets.only(
                              //               top: 12,
                              //               right: 8,
                              //               bottom: 12,
                              //               left: 8,
                              //             ),
                              //             child: Row(
                              //               children: [
                              //                 HugeIcon(
                              //                   icon: HugeIcons.strokeRoundedDelete02,
                              //                   size: 24,
                              //                   color: const Color(0xFFA7AAA7),
                              //                 ),
                              //                 const SizedBox(width: 10),
                              //                 const Text(
                              //                   "Delete",
                              //                   style: TextStyle(
                              //                     fontWeight: FontWeight.w400,
                              //                     fontSize: 16,
                              //                     height: 1.2,
                              //                     letterSpacing: -0.001,
                              //                   ),
                              //                 ),
                              //               ],
                              //             ),
                              //           ),
                              //         ),
                              //       ),
                              //     ],
                              //   );

                              //   if (selected != null) {
                              //     debugPrint("Selected: $selected");
                              //   }
                              // },
                              child: Padding(
                                padding:
                                    const EdgeInsets.only(top: 5, bottom: 5),
                                child: Align(
                                  alignment: isMe
                                      ? Alignment.centerRight
                                      : Alignment.centerLeft,
                                  child: Column(
                                    crossAxisAlignment: isMe
                                        ? CrossAxisAlignment.end
                                        : CrossAxisAlignment.start,
                                    children: [
                                      Container(
                                        padding: const EdgeInsets.all(12),
                                        constraints:
                                            const BoxConstraints(maxWidth: 280),
                                        decoration: BoxDecoration(
                                          color: isMe
                                              ? const Color(0xFF003D00)
                                              : const Color(0xFFF5F5F5),
                                          borderRadius:
                                              BorderRadius.circular(12),
                                        ),
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            // if (message["replyTo"] == true)
                                            //   Container(
                                            //     padding: const EdgeInsets.symmetric(
                                            //         horizontal: 8, vertical: 6),
                                            //     margin:
                                            //         const EdgeInsets.only(bottom: 6),
                                            //     decoration: BoxDecoration(
                                            //       color: Colors.grey[200],
                                            //       borderRadius:
                                            //           const BorderRadius.only(
                                            //         topLeft: Radius.circular(8),
                                            //         topRight: Radius.circular(8),
                                            //         bottomLeft: Radius.circular(8),
                                            //       ),
                                            //     ),
                                            //     child: Row(
                                            //       crossAxisAlignment:
                                            //           CrossAxisAlignment.start,
                                            //       children: [
                                            //         Container(
                                            //           width: 3,
                                            //           height: 40,
                                            //           decoration: BoxDecoration(
                                            //             color: Colors.green,
                                            //             borderRadius:
                                            //                 BorderRadius.circular(2),
                                            //           ),
                                            //         ),
                                            //         const SizedBox(width: 6),
                                            //         Expanded(
                                            //           child: Column(
                                            //             crossAxisAlignment:
                                            //                 CrossAxisAlignment.start,
                                            //             children: const [
                                            //               Text(
                                            //                 "Alan",
                                            //                 style: TextStyle(
                                            //                   fontWeight:
                                            //                       FontWeight.bold,
                                            //                   fontSize: 13,
                                            //                   color: Colors.black87,
                                            //                 ),
                                            //               ),
                                            //               Text(
                                            //                 "So the package is just a bedsheet.",
                                            //                 maxLines: 2,
                                            //                 overflow:
                                            //                     TextOverflow.ellipsis,
                                            //                 style: TextStyle(
                                            //                   fontSize: 13,
                                            //                   color: Colors.black87,
                                            //                 ),
                                            //               )
                                            //             ],
                                            //           ),
                                            //         ),
                                            //       ],
                                            //     ),
                                            //   ),
                                            Text(
                                              message.message ?? "",
                                              style: TextStyle(
                                                color: isMe
                                                    ? Colors.white
                                                    : Colors.black,
                                                fontSize: 14,
                                                fontWeight: FontWeight.w400,
                                                height: 1.2,
                                                letterSpacing: -0.001,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                      const SizedBox(height: 4),
                                      const Text(
                                        "5:30 PM",
                                        style: TextStyle(
                                          fontSize: 10,
                                          fontWeight: FontWeight.w400,
                                          height: 1.4,
                                          letterSpacing: -0.001,
                                          color: Color(0xFFA7AAA7),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            );
                          },
                        ),
                      ),
                      ChatInput(
                        controller: TextEditingController(),
                        // replyMessage: replyMessage,
                        // onCancelReply: () => setState(() => replyMessage = null),
                        onSend: () {},
                        onAttachImage: () {},
                        onOpenCamera: () {},
                        onEmoji: () {},
                      )
                    ],
                  ),
          ),
        ]),
      ),
    )));
  }
}
