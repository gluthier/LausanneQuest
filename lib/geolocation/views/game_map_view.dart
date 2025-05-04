import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lausanne_quest/geolocation/bloc/geolocation_bloc.dart';
import 'package:lausanne_quest/geolocation/widgets/geolocation.dart';
import 'package:lausanne_quest/geolocation/repository/geolocation_repository.dart';
import 'package:lausanne_quest/geolocation/api/geolocator_api.dart';
import 'package:latlong2/latlong.dart';

class GameMap extends StatelessWidget {
  const GameMap({
    super.key,
    required this.poiPoints
  });

  final List<LatLng> poiPoints;


  @override
  Widget build(BuildContext context) {
    return BlocProvider(
        create: (context) => GeolocationBloc(
            geolocationRepository: GeolocationRepository(
                geolocationAPI: GeolocationGeolocatorAPI(accuracy: GeolocationAccuracy.high, distanceFilter: 50)
            ),
        )..add(const GeolocationSubscriptionRequested()),
        child: GameMapView(poiPoints: poiPoints),
    );
  }
}

class GameMapView extends StatelessWidget {
  const GameMapView({
    super.key,
    required this.poiPoints
  });

  final List<LatLng> poiPoints;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<GeolocationBloc, GeolocationState>(
        builder: (context, state) {
           if (state.status == GeolocationStatus.loading) {
             return const Center(
               child: CircularProgressIndicator(),
             );
           } else if (state.status == GeolocationStatus.failure) {
             return const Center(
               child: Text("Error getting geolocation!"),
             );
           } else {
             // print("Position: lat:${state.latitude}, long:${state.longitude}");
             return GeolocationWidget(
               longitude: state.longitude,
               latitude: state.latitude,
               poiPoints: poiPoints,
            );
           }
        }
    );
  }
}