import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lausanne_quest/game/bloc/game_bloc.dart';
import 'package:lausanne_quest/geolocation/api/geolocator_api.dart';
import 'package:lausanne_quest/geolocation/bloc/geolocation_bloc.dart';
import 'package:lausanne_quest/geolocation/repository/geolocation_repository.dart';
import 'package:lausanne_quest/widgets/chapter_view.dart';
import 'package:lausanne_quest/widgets/quick_action_drawer.dart';
import 'package:sliding_up_panel/sliding_up_panel.dart';

import 'package:lausanne_quest/geolocation/views/game_map_view.dart';

class GamePanel extends StatelessWidget {
  const GamePanel({super.key});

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
      endDrawer: QuickActionDrawer(),
      body: BlocBuilder<GameBloc, GameState>(
        builder: (context, state) {
          final pois = state.POIs;
          final currentPoi = pois[state.currentIndex];

          final chapterPanel = ChapterView();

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
                    "${currentPoi.chapter} - ${currentPoi.locationName}",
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
