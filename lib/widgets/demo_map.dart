import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';

class DemoMap extends StatelessWidget {
  const DemoMap({super.key});

  @override
  Widget build(BuildContext context) {
    return FlutterMap(
      options: MapOptions(
        initialCenter: LatLng(
          46.520402444009065,
          6.632412904576592,
        ), // Center the map over London
        initialZoom: 14,
        keepAlive:
        true, // If the map is displayed lazily in something like a PageView, changing the page and unloading the map will cause it to reset to its initial positioning.
      ),
      children: [
        TileLayer(
          // Bring your own tiles
          urlTemplate:
          'https://tile.openstreetmap.org/{z}/{x}/{y}.png', // For demonstration only
          userAgentPackageName: 'com.example.app', // Add your app identifier
          // And many more recommended properties!
        ),
        RichAttributionWidget(
          // Include a stylish prebuilt attribution widget that meets all requirments
          attributions: [
            // TextSourceAttribution(
            //   'OpenStreetMap contributors',
            //   onTap:
            //       () => launchUrl(
            //     Uri.parse('https://openstreetmap.org/copyright'),
            //   ), // (external)
            // ),
            // Also add images...
          ],
        ),
        // MarkerLayer(
        //   markers: [
        //     Marker(
        //       point: LatLng(46.520402444009065, 6.632412904576592),
        //       width: 200,
        //       height: 200,
        //       child: FlutterLogo(),
        //     ),
        //   ],
        // ),
      ],
    );
  }
}
