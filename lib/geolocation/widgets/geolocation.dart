import 'package:flutter/cupertino.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';

class GeolocationWidget extends StatelessWidget {
  const GeolocationWidget({
    Key? key,
    required this.longitude,
    required this.latitude,
  }): super(key: key);

  final double longitude;
  final double latitude;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Center(
          child: Text("Latitude: $latitude, Longitude: $longitude"),
        ), /*FlutterMap(
          options: MapOptions(
            initialCenter: LatLng(latitude, longitude),
            initialZoom: 14,
            keepAlive:
            true,
          ),
          children: [
            TileLayer(urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png', userAgentPackageName: 'com.example.app'),
            RichAttributionWidget(
              attributions: [],
            ),
          ]
        ),*/
      ],
    );
  }
}

