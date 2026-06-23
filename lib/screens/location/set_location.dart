import 'package:flutter/material.dart';
import 'package:thelivry_mobile_app/widgets/appbar/appbar_wt.dart';

class SetLocationScreen extends StatelessWidget {
  const SetLocationScreen({super.key});
  static const route = '/location';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBarWithTitle(title: 'Set Location'),
      body: GestureDetector(
        onTap: () {
          FocusScope.of(context).requestFocus(FocusNode());
        },
        child: SingleChildScrollView(
          padding: EdgeInsets.all(15),
          child: Column(
            spacing: 20,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [],
          ),
        ),
      ),
    );
  }
}
