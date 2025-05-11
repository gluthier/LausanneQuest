import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import 'package:lausanne_quest/game/bloc/game_bloc.dart';
import 'package:lausanne_quest/game/model/poi.dart';

class GeolocationWidget extends StatelessWidget {
  const GeolocationWidget({
    Key? key,
    required this.longitude,
    required this.latitude,
    required this.pois,
    required this.currentIndex,
  }) : super(key: key);

  final double longitude;
  final double latitude;
  final List<POI> pois;
  final int currentIndex;

  @override
  Widget build(BuildContext context) {
    // Add POI points markers
    List<Marker> markers = pois.map((poi) {
      return Marker(
        point: poi.location,
        width: 70,
        height: 70,
        child: GestureDetector(
          onTap: () {
            context.read<GameBloc>().add(POI_SelectByIndex(poi.index));
          },
          child: Column(
            children: [
              Icon(
                poi.isVisited ? Icons.check_circle : Icons.adjust,
                color: poi.isVisited ? Colors.green :
                currentIndex == poi.index ? Colors.red : Colors.blueAccent,
                size: 35,
              ),
              Text(
                poi.chapter,
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                  color: poi.isVisited ? Colors.green :
                  currentIndex == poi.index ? Colors.red : Colors.blueAccent,
                ),
              ),
            ],
          ),
        )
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

    return Stack(
        children: [
          FlutterMap(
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
                'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
                // For demonstration only
                userAgentPackageName: 'ch.lausanne-quest.app', // Add your app identifier
                // And many more recommended properties!
              ),
              MarkerLayer(
                markers: markers,
              ),
            ],
          ),
        ]
    );
  }
}

