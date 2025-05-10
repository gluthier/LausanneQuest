import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:geolocator/geolocator.dart';
import 'package:lausanne_quest/game/bloc/game_bloc.dart';
import 'package:lausanne_quest/geolocation/api/geolocator_api.dart';
import 'package:lausanne_quest/geolocation/bloc/geolocation_bloc.dart';
import 'package:lausanne_quest/geolocation/repository/geolocation_repository.dart';
import 'package:lausanne_quest/panels/end_panel.dart';
import 'package:lausanne_quest/panels/home_panel.dart';
import 'package:sliding_up_panel/sliding_up_panel.dart';

import 'package:lausanne_quest/geolocation/views/game_map_view.dart';

class CustomSlidingPanel extends StatelessWidget {
  const CustomSlidingPanel({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create:
          (_) => GeolocationBloc(
            geolocationRepository: GeolocationRepository(
              geolocationAPI: GeolocationGeolocatorAPI(
                accuracy: GeolocationAccuracy.high,
                distanceFilter: 1,
              ),
            ),
          )..add(const GeolocationSubscriptionRequested()),
      child: const CustomSlidingPanelView(),
    );
  }
}

class CustomSlidingPanelView extends StatelessWidget {
  const CustomSlidingPanelView({super.key});

  final double RADIUS = 50.0;

  @override
  Widget build(BuildContext context) {
    final isLandscape =
        MediaQuery.of(context).orientation == Orientation.landscape;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Lausanne Quest'),
        backgroundColor: Theme.of(context).scaffoldBackgroundColor,
        foregroundColor: Theme.of(context).appBarTheme.foregroundColor,
        actions: [
          Builder(
            builder:
                (context) => IconButton(
                  icon: const Icon(Icons.menu),
                  onPressed: () => Scaffold.of(context).openEndDrawer(),
                ),
          ),
        ],
      ),
      endDrawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            DrawerHeader(
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.primary,
              ),
              child: Text(
                'Actions',
                style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                  color: Theme.of(context).colorScheme.onPrimary,
                ),
              ),
            ),
            ListTile(
              leading: const Icon(Icons.home),
              title: const Text('Aller à l\'accueil'),
              onTap: () {
                Navigator.pop(context);
                context.read<GameBloc>().add(const ResetGame());
                Navigator.of(context).pushAndRemoveUntil(
                  MaterialPageRoute(builder: (_) => HomePanel()),
                  (route) => false,
                );
              },
            ),
            ListTile(
              leading: const Icon(Icons.autorenew),
              title: const Text('Recommencer'),
              onTap: () {
                Navigator.pop(context);
                context.read<GameBloc>().add(const ResetGame());
              },
            ),
            ListTile(
              leading: const Icon(Icons.next_plan_outlined),
              title: const Text('Valider le chapitre'),
              onTap: () {
                Navigator.pop(context);
                GameBloc bloc = context.read<GameBloc>();
                int currentIndex = bloc.state.currentIndex;

                if (currentIndex >= bloc.state.POIs.length - 1) {
                  WidgetsBinding.instance.addPostFrameCallback((_) {
                    Navigator.of(
                      context,
                    ).push(MaterialPageRoute(builder: (_) => const EndPanel()));
                  });
                } else {
                  bloc.add(POI_IsVisited(currentIndex));
                }
              },
            ),
          ],
        ),
      ),
      body: BlocBuilder<GameBloc, GameState>(
        builder: (context, state) {
          final pois = state.POIs;
          final currentPoi = pois[state.currentIndex];

          final chapterPanel = Padding(
            padding: const EdgeInsets.all(16.0),
            child: SingleChildScrollView(
              child: BlocBuilder<GeolocationBloc, GeolocationState>(
                builder: (context, geoState) {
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
                        currentPoi.chapter,
                        style: const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        isWithinRadius || currentPoi.isVisited
                            ? currentPoi.description
                            : "Atteignez le point d'intérêt \"${currentPoi.locationName}\" pour découvrir les indices",
                        style: const TextStyle(
                          fontSize: 16,
                          color: Colors.black87,
                        ),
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
                                    if (state.currentIndex + 1 >=
                                        state.POIs.length) {
                                      WidgetsBinding.instance
                                          .addPostFrameCallback((_) {
                                            Navigator.of(context).push(
                                              MaterialPageRoute(
                                                builder:
                                                    (_) => const EndPanel(),
                                              ),
                                            );
                                          });
                                    }
                                  }
                                  : null,
                          style: ElevatedButton.styleFrom(
                            backgroundColor:
                                !isWithinRadius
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
                            'Valider',
                            style: Theme.of(
                              context,
                            ).textTheme.labelLarge?.copyWith(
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

          if (isLandscape) {
            return Row(
              children: [
                const Expanded(flex: 3, child: GameMap()),
                const VerticalDivider(width: 1, color: Colors.black12),
                Expanded(flex: 2, child: chapterPanel),
              ],
            );
          }

          return SlidingUpPanel(
            borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
            boxShadow: const [
              BoxShadow(color: Colors.black26, blurRadius: 10.0),
            ],
            panel: chapterPanel,
            collapsed: Container(
              decoration: BoxDecoration(
                // color: Theme.of(context).colorScheme.surfaceContainerHighest,
                color: Theme.of(context).colorScheme.primary,
                borderRadius: const BorderRadius.vertical(
                  top: Radius.circular(24),
                ),
              ),
              child: Center(
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 12),
                  child: Text(
                    currentPoi.chapter,
                    style: Theme.of(context).textTheme.labelLarge?.copyWith(
                      color: Theme.of(context).colorScheme.onPrimary,
                    ),
                  ),
                ),
              ),
            ),
            body: const GameMap(),
          );
        },
      ),
    );
  }
}
