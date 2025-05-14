import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:geolocator/geolocator.dart';
import 'package:lausanne_quest/game/bloc/game_bloc.dart';
import 'package:lausanne_quest/geolocation/bloc/geolocation_bloc.dart';
import 'package:lausanne_quest/l10n/app_localizations.dart';
import 'package:lausanne_quest/panels/end_panel.dart';

class ChapterView extends StatelessWidget {
  final double RADIUS = 50.0;

  const ChapterView({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: SingleChildScrollView(
        child: BlocBuilder<GeolocationBloc, GeolocationState>(
          builder: (context, geoState) {
            GameBloc gameBloc = context.read<GameBloc>();
            final pois = gameBloc.state.POIs;
            final currentPoi = pois[gameBloc.state.currentIndex];

            bool isWithinRadius = false;

            if (geoState.status == GeolocationStatus.success) {
              final playerLat = geoState.latitude;
              final playerLng = geoState.longitude;
              final poiLat = currentPoi.location.latitude;
              final poiLng = currentPoi.location.longitude;

              final distance = Geolocator.distanceBetween(
                playerLat,
                playerLng,
                poiLat,
                poiLng,
              );
              isWithinRadius = distance < RADIUS;
            }

            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: <Widget>[
                Center(
                  child: Container(
                    width: 40,
                    height: 5,
                    margin: const EdgeInsets.only(bottom: 16),
                    decoration: BoxDecoration(
                      color: Colors.grey[300],
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),
                Text(
                  "${currentPoi.chapter} - ${currentPoi.locationName}",
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  isWithinRadius || currentPoi.isVisited
                      ? currentPoi.description
                      : AppLocalizations.of(context)!.gameReachPOIMessage,
                  style: const TextStyle(fontSize: 16, color: Colors.black87),
                ),
                const SizedBox(height: 20),
                Center(
                  child: ElevatedButton(
                    onPressed:
                        isWithinRadius
                            ? () {
                              final bloc = context.read<GameBloc>();

                              if (!currentPoi.isVisited) {
                                bloc.add(POI_IsVisited(currentPoi.index));
                              }

                              final state = bloc.state;
                              if (state.currentIndex + 1 >= state.POIs.length) {
                                WidgetsBinding.instance.addPostFrameCallback((
                                  _,
                                ) {
                                  Navigator.of(context).push(
                                    MaterialPageRoute(
                                      builder: (_) => const EndPanel(),
                                    ),
                                  );
                                });
                              }
                            }
                            : null,
                    style: ElevatedButton.styleFrom(
                      backgroundColor:
                          !isWithinRadius || currentPoi.isVisited
                              ? Theme.of(context).disabledColor
                              : Theme.of(context).colorScheme.primary,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 40,
                        vertical: 14,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    child: Text(
                      AppLocalizations.of(context)!.gameValidate,
                      style: Theme.of(context).textTheme.labelLarge?.copyWith(
                        color: Theme.of(context).colorScheme.onPrimary,
                        fontSize: 16,
                      ),
                    ),
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
