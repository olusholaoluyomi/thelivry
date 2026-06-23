import 'package:flutter/material.dart';
import 'package:thelivry_mobile_app/widgets/appbar/appbar_wt.dart';

class ChatSupportScreen extends StatelessWidget {
  const ChatSupportScreen({super.key});
  static const route = '/chat-support';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBarWithTitle(title: 'Chat Support'),
      body: GestureDetector(
        onTap: () {
          FocusScope.of(context).requestFocus(FocusNode());
        },
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: 15, vertical: 30),
          child: Column(spacing: 12, children: []),
        ),
      ),
    );
  }
}
