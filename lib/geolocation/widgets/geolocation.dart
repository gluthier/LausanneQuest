import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import 'package:lausanne_quest/game/bloc/game_bloc.dart';
import 'package:lausanne_quest/game/model/poi.dart';
import 'dart:math' as math;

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

  double calculateBearing(double lat1, double lon1, double lat2, double lon2) {
    final lat1Rad = lat1 * math.pi / 180;
    final lat2Rad = lat2 * math.pi / 180;
    final deltaLonRad = (lon2 - lon1) * math.pi / 180;

    final y = math.sin(deltaLonRad) * math.cos(lat2Rad);
    final x = math.cos(lat1Rad) * math.sin(lat2Rad) -
        math.sin(lat1Rad) * math.cos(lat2Rad) * math.cos(deltaLonRad);
    final bearingRad = math.atan2(y, x);

    return (bearingRad * 180 / math.pi + 360) % 360;
  }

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
                  size: 50,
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
              interactionOptions: const InteractionOptions(
                  flags: InteractiveFlag.pinchZoom | InteractiveFlag.drag),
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
              Builder(
                  builder: (context) {
                    final targetLocation = pois[currentIndex].location;

                    final camera = MapCamera.of(context);
                    final zoom = camera.zoom;

                    final playerOffset = camera.latLngToScreenOffset(LatLng(latitude, longitude));
                    final poiOffset = camera.latLngToScreenOffset(targetLocation);

                    final dx = poiOffset.dx - playerOffset.dx;
                    final dy = poiOffset.dy - playerOffset.dy;

                    final double distance = math.sqrt(dx * dx + dy * dy);
                    final double radius = 36;

                    final double unitX = dx / distance;
                    final double unitY = dy / distance;

                    final arrowDx = playerOffset.dx + unitX * radius;
                    final arrowDy = playerOffset.dy + unitY * radius;

                    final angle = math.atan2(dy, dx) + math.pi / 2.0;

                    final double iconScale = (zoom - 13).clamp(0.6, 1.8);
                    final double iconSize = 14 * iconScale;

                    final bool isTooCLose = dx.abs() < 2*radius && dy.abs() < 2*radius;

                    return isTooCLose
                        ? Container()
                        : Positioned(
                          left: arrowDx - iconSize / 2,
                          top: arrowDy - iconSize / 2,
                          child: Transform.rotate(
                            angle: angle,
                            child: Icon(
                                Icons.navigation,
                                size: iconSize,
                                color: Colors.red
                            ),
                          ),
                        );
                  }
              )
            ],
          ),
        ]
    );
  }
}

