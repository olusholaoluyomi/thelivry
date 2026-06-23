import 'package:flutter/material.dart';
import 'package:iconsax_flutter/iconsax_flutter.dart';
import 'package:mapbox_maps_flutter/mapbox_maps_flutter.dart';
import 'package:geolocator/geolocator.dart' as geo;

class MapScreenWidget extends StatefulWidget {
  const MapScreenWidget({super.key, this.width, this.height});
  final double? width;
  final double? height;

  @override
  State<StatefulWidget> createState() => _MapScreenWidgetState();
}

class _MapScreenWidgetState extends State<MapScreenWidget> {
  MapboxMap? mapboxMap;

  void _onMapCreated(MapboxMap mapboxMap) async {
    this.mapboxMap = mapboxMap;
    mapboxMap.location.updateSettings(
      LocationComponentSettings(enabled: true),
    );
    mapboxMap.location.updateSettings(
      LocationComponentSettings(puckBearingEnabled: true),
    );
    await mapboxMap.setCamera(CameraOptions(zoom: 16.0));

    var permission = await geo.Geolocator.requestPermission();
    if (permission == geo.LocationPermission.denied) {
      permission = await geo.Geolocator.requestPermission();
    }

    if (permission == geo.LocationPermission.denied) {
      return null;
    }
    if (permission == geo.LocationPermission.deniedForever) {
      return null;
    }

    var pos = await geo.Geolocator.getCurrentPosition();
    await mapboxMap.setCamera(
      CameraOptions(
        center: Point(coordinates: Position(pos.longitude, pos.latitude)),
        zoom: 16.0,
      ),
    );
  }

  // void _getPermission() async {
  //   var status = await Geolocator.requestPermission();
  //   print("Location granted : $status");
  // }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Center(
          child: SizedBox(
            width: widget.width ?? MediaQuery.of(context).size.width,
            height: widget.height ?? MediaQuery.of(context).size.height,
            child: MapWidget(
              key: ValueKey("mapWidget"),
              onMapCreated: _onMapCreated,
            ),
          ),
        ),
        Positioned(
          right: 10,
          bottom: 10,
          child: GestureDetector(
            onTap: () async {
              await geo.Geolocator.requestPermission();
              mapboxMap?.location.updateSettings(
                LocationComponentSettings(enabled: true),
              );
              mapboxMap?.location.updateSettings(
                LocationComponentSettings(puckBearingEnabled: true),
              );
              var pos = await geo.Geolocator.getCurrentPosition();
              await mapboxMap?.setCamera(
                CameraOptions(
                  center:
                      Point(coordinates: Position(pos.longitude, pos.latitude)),
                  zoom: 16.0,
                ),
              );
            },
            child: Container(
              width: 119,
              height: 32,
              padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(8),
                boxShadow: [
                  BoxShadow(
                    color: Color(0x0D000000), // #0000000D
                    offset: Offset(0, 8), // x: 0, y: 8
                    blurRadius: 30,
                    spreadRadius: 5,
                  ),
                ],
              ),
              child: Row(
                spacing: 10,
                children: [
                  Text(
                    "Locate me",
                    style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                          fontWeight: FontWeight.w500,
                          color: Color(0xFF7D827D),
                        ),
                  ),
                  Container(
                    width: 24,
                    height: 24,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(24),
                      boxShadow: [
                        BoxShadow(
                          color: Color(0x14000000),
                          offset: Offset(0, 4), // x: 0, y: 4
                          blurRadius: 8,
                          spreadRadius: 0,
                        ),
                      ],
                    ),
                    child: Icon(Iconsax.gps),
                  )
                ],
              ),
            ),
          ),
        )
      ],
    );
  }
}
