import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lausanne_quest/game/bloc/game_bloc.dart';
import 'package:lausanne_quest/geolocation/bloc/geolocation_bloc.dart';
import 'package:lausanne_quest/geolocation/widgets/geolocation.dart';
import 'package:lausanne_quest/geolocation/repository/geolocation_repository.dart';
import 'package:lausanne_quest/geolocation/api/geolocator_api.dart';
import 'package:latlong2/latlong.dart';

class GameMap extends StatelessWidget {
  const GameMap({ super.key });

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
        create: (context) => GeolocationBloc(
            geolocationRepository: GeolocationRepository(
                geolocationAPI: GeolocationGeolocatorAPI(accuracy: GeolocationAccuracy.high, distanceFilter: 50)
            ),
        )..add(const GeolocationSubscriptionRequested()),
        child: GameMapView(),
    );
  }
}

class GameMapView extends StatelessWidget {
  const GameMapView({ super.key });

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
             return BlocBuilder<GameBloc, GameState>(
               builder: (context, gameState) {
                 return GeolocationWidget(
                   longitude: state.longitude,
                   latitude: state.latitude,
                   pois: gameState.POIs,
                   currentIndex: gameState.currentIndex,
                 );
               },
             );
           }
        }
    );
  }
}