import 'package:flutter/material.dart';
import 'package:thelivry_mobile_app/widgets/map/map.dart';

class MapScreen extends StatelessWidget {
  const MapScreen({super.key});
  static const route = '/map';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: GestureDetector(
        onTap: () {
          FocusScope.of(context).requestFocus(FocusNode());
        },
        child: MapScreenWidget(),
      ),
    );
  }
}
