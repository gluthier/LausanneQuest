import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lausanne_quest/game/bloc/game_bloc.dart';
import 'package:lausanne_quest/geolocation/bloc/geolocation_bloc.dart';
import 'package:lausanne_quest/geolocation/widgets/geolocation.dart';
import 'package:lausanne_quest/l10n/app_localizations.dart';

class GameMap extends StatelessWidget {
  const GameMap({super.key});

  @override
  Widget build(BuildContext context) {
    return const GameMapView();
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
             return Center(
               child: Text(AppLocalizations.of(context)!.gameErrorGettingGeolocation),
             );
           } else {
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