import 'package:flutter/material.dart';
import 'package:hugeicons/hugeicons.dart';
import 'package:thelivry_mobile_app/widgets/input/input.dart';

class ChatInput extends StatelessWidget {
  final String? replyMessage;
  final VoidCallback? onCancelReply;
  final VoidCallback? onSend;
  final VoidCallback? onAttachImage;
  final VoidCallback? onOpenCamera;
  final VoidCallback? onEmoji;
  final TextEditingController controller;

  const ChatInput({
    super.key,
    this.replyMessage,
    this.onCancelReply,
    this.onSend,
    this.onAttachImage,
    this.onOpenCamera,
    this.onEmoji,
    required this.controller,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        spacing: 8,
        children: [
          Expanded(
            child: Container(
              decoration: BoxDecoration(
                color: const Color(0xFFF5F5F5),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  if (replyMessage != null)
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 12, vertical: 8),
                      decoration: const BoxDecoration(
                        color: Color(0xFFF5F5F5),
                        borderRadius: BorderRadius.only(
                          topLeft: Radius.circular(12),
                          topRight: Radius.circular(12),
                        ),
                      ),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            width: 2,
                            height: 50,
                            decoration: BoxDecoration(
                              color: const Color(0xFF008000),
                              borderRadius: BorderRadius.circular(2),
                            ),
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Text(
                                  'Alan',
                                  style: TextStyle(
                                    fontWeight: FontWeight.w500,
                                    fontSize: 12,
                                    color: Color(0xFF008000),
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  replyMessage!.length > 40
                                      ? "${replyMessage!.substring(0, 40)}..."
                                      : replyMessage!,
                                  style: const TextStyle(
                                    fontSize: 14,
                                    color: Color(0xFF5A5E5A),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          IconButton(
                            icon: const Icon(Icons.close,
                                size: 18, color: Colors.grey),
                            onPressed: onCancelReply,
                          ),
                        ],
                      ),
                    ),
                  Input(
                    controller: controller,
                    minLines: 1,
                    maxLines: 15,
                    hintText: "write message",
                    suffixIcon: IntrinsicHeight(
                      child: Padding(
                        padding: const EdgeInsets.only(
                            left: 14, right: 20, bottom: 14),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Ink(
                              height: 20,
                              width: 20,
                              child: IconButton(
                                icon: const HugeIcon(
                                  icon: HugeIcons.strokeRoundedImage01,
                                  size: 20,
                                  color: Color(0xFF7D827D),
                                ),
                                onPressed: onAttachImage,
                              ),
                            ),
                            const SizedBox(width: 9),
                            Ink(
                              height: 20,
                              width: 20,
                              child: IconButton(
                                icon: const HugeIcon(
                                  icon: HugeIcons.strokeRoundedCamera02,
                                  size: 20,
                                  color: Color(0xFF7D827D),
                                ),
                                onPressed: onOpenCamera,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    prefixIcon: Ink(
                      height: 24,
                      width: 24,
                      child: IconButton(
                        icon: const HugeIcon(
                          icon: HugeIcons.strokeRoundedSmile,
                          size: 20,
                          color: Color(0xFF7D827D),
                        ),
                        onPressed: onEmoji,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          Ink(
            height: 40,
            width: 40,
            decoration: const ShapeDecoration(
              shape: CircleBorder(),
              color: Color(0xFFF5F5F5),
            ),
            child: IconButton(
              icon: const HugeIcon(
                icon: HugeIcons.strokeRoundedSent,
                size: 20,
                color: Color(0xFF008000),
              ),
              onPressed: onSend,
            ),
          ),
        ],
      ),
    );
  }
}
