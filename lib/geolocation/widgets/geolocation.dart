import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

class GeolocationWidget extends StatelessWidget {
  const GeolocationWidget({
    Key? key,
    required this.longitude,
    required this.latitude,
    required this.poiPoints,
  }): super(key: key);

  final double longitude;
  final double latitude;
  final List<LatLng> poiPoints;

  @override
  Widget build(BuildContext context) {
    final mapboxKey = dotenv.env['MAPBOX_KEY'];
    if (mapboxKey == null) {
      throw Exception('MAPBOX_KEY is not set in the environment variables');
    }

    final mapboxUsername = dotenv.env['MAPBOX_USERNAME'];
    if (mapboxUsername == null) {
      throw Exception(
        'MAPBOX_USERNAME is not set in the environment variables',
      );
    }

    final mapboxStyleId = dotenv.env['MAPBOX_STYLE_ID'];
    if (mapboxStyleId == null) {
      throw Exception(
        'MAPBOX_STYLE_ID is not set in the environment variables',
      );
    }

    // Add POI points markers
    List<Marker> markers = poiPoints.asMap().entries.map((entry) {
      final index = entry.key;
      final LatLng point = entry.value;
      final String label = (index + 1).toString();

      return Marker(
        point: point,
        width: 60,
        height: 60,
        child: Row(
          children: [
            Text(
              label,
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.bold,
                color: Colors.deepPurple,
                backgroundColor: Colors.transparent,
              ),
            ),
            Icon(
              Icons.adjust,
              color: Colors.deepPurple,
              size: 40,
            ),
          ],
        ),
      );
    }).toList();

    // Then add the user's location marker
    markers.add(Marker(
      point: LatLng(
        latitude,
        longitude,
      ),
      width: 50,
      height: 50,
      child: Icon(
        Icons.location_pin,
        color: Colors.red,
        size: 50,
      ),
    ));

    return FlutterMap(
      options: MapOptions(
        initialCenter: LatLng(
          latitude,
          longitude,
        ),
        initialZoom: 16,
        keepAlive: true, // If the map is displayed lazily in something like a PageView, changing the page and unloading
      ),
      children: [
        TileLayer(
          // Bring your own tiles
          urlTemplate:
          'https://tile.openstreetmap.org/{z}/{x}/{y}.png', // For demonstration only
          userAgentPackageName: 'ch.lausanne-quest.app', // Add your app identifier
          // And many more recommended properties!
        ),
        MarkerLayer(
          markers: markers,
        ),
      ],
    );
  }
}

