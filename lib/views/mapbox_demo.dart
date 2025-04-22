import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

class MapboxDemo extends StatelessWidget {
  const MapboxDemo({super.key});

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

    return FlutterMap(
      options: MapOptions(
        initialCenter: LatLng(46.5197, 6.6323), // Lausanne coordinates
        initialZoom: 14.0,
      ),
      children: [
        TileLayer(
          urlTemplate:
            'https://api.mapbox.com/styles/v1/${mapboxUsername}/${mapboxStyleId}/tiles/256/{z}/{x}/{y}@2x?access_token=${mapboxKey}',
          additionalOptions: {'accessToken': mapboxKey, 'id': mapboxStyleId},
        ),
      ],
    );
  }
}
