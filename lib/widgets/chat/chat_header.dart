import 'package:flutter/material.dart';

class ChatHeader extends StatelessWidget {
  final String initials;
  final String name;
  final String time;
  final VoidCallback onBack;
  final VoidCallback onCall;
  final void Function(String) onMenuSelect;

  const ChatHeader({
    super.key,
    required this.initials,
    required this.name,
    required this.time,
    required this.onBack,
    required this.onCall,
    required this.onMenuSelect,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
      decoration: const BoxDecoration(
        color: Colors.white,
        border: Border(
          bottom: BorderSide(width: 1, color: Color(0xFFF5F5F5)),
        ),
      ),
      child: Row(
        children: [
          Ink(
            height: 40,
            width: 40,
            decoration: const ShapeDecoration(
              shape: CircleBorder(),
              color: Colors.white,
            ),
            child: IconButton(
              icon: const Icon(Icons.arrow_back_ios_new, size: 15),
              onPressed: onBack,
            ),
          ),
          Expanded(
            flex: 1,
            child: Row(
              children: [
                Expanded(
                  child: Row(
                    spacing: 15,
                    children: [
                      Stack(
                        children: [
                          CircleAvatar(
                            radius: 24,
                            backgroundColor: const Color(0xFFF5F5F5),
                            child: Text(
                              initials,
                              style: Theme.of(context).textTheme.bodySmall,
                            ),
                          ),
                          Positioned(
                            bottom: 2,
                            right: 2,
                            child: Container(
                              width: 12,
                              height: 12,
                              decoration: BoxDecoration(
                                color: Colors.green,
                                shape: BoxShape.circle,
                                border: Border.all(
                                  color: Colors.white,
                                  width: 2,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                      Column(
                        spacing: 4,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            name,
                            style: Theme.of(context)
                                .textTheme
                                .bodyMedium!
                                .copyWith(
                                  color: const Color(0xFF1A1A1A),
                                  fontWeight: FontWeight.w500,
                                ),
                          ),
                          Text(
                            time,
                            style: Theme.of(context)
                                .textTheme
                                .bodySmall!
                                .copyWith(color: const Color(0xFFA7AAA7)),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                Ink(
                  height: 40,
                  width: 40,
                  decoration: const ShapeDecoration(
                    shape: CircleBorder(),
                    color: Colors.white,
                  ),
                  child: IconButton(
                    icon: const Icon(Icons.call, size: 20),
                    onPressed: onCall,
                  ),
                ),
                Ink(
                  height: 40,
                  width: 40,
                  decoration: const ShapeDecoration(
                    shape: CircleBorder(),
                    color: Colors.white,
                  ),
                  child: PopupMenuButton<String>(
                    elevation: 1,
                    shape: const RoundedRectangleBorder(
                      borderRadius: BorderRadius.only(
                        topRight: Radius.circular(12),
                        bottomLeft: Radius.circular(12),
                      ),
                    ),
                    color: Colors.white,
                    padding: const EdgeInsets.all(8),
                    icon: const Icon(Icons.more_vert, color: Color(0xFF1A1A1A)),
                    onSelected: onMenuSelect,
                    itemBuilder: (context) => const [
                      PopupMenuItem(
                        value: "Search",
                        child: Padding(
                          padding: EdgeInsets.all(12.0),
                          child: Text(
                            "Search",
                            style: TextStyle(
                              fontWeight: FontWeight.w400,
                              fontFamily: "Inter",
                              fontSize: 14,
                              height: 1.2,
                              letterSpacing: -0.001,
                            ),
                          ),
                        ),
                      ),
                      PopupMenuItem(
                        value: "Clear chat",
                        child: Padding(
                          padding: EdgeInsets.all(12.0),
                          child: Text(
                            "Clear chat",
                            style: TextStyle(
                              fontWeight: FontWeight.w400,
                              fontFamily: "Inter",
                              fontSize: 14,
                              height: 1.2,
                              letterSpacing: -0.001,
                            ),
                          ),
                        ),
                      ),
                      PopupMenuItem(
                        value: "Delete chat",
                        child: Padding(
                          padding: EdgeInsets.all(12.0),
                          child: Text(
                            "Delete chat",
                            style: TextStyle(
                              fontWeight: FontWeight.w400,
                              fontFamily: "Inter",
                              fontSize: 14,
                              height: 1.2,
                              letterSpacing: -0.001,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
