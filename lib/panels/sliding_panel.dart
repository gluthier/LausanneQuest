import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lausanne_quest/game/bloc/game_bloc.dart';
import 'package:lausanne_quest/game/repository/game_repository.dart';
import 'package:lausanne_quest/panels/end_panel.dart';
import 'package:sliding_up_panel/sliding_up_panel.dart';

import 'package:lausanne_quest/geolocation/views/game_map_view.dart';

class CustomSlidingPanel extends StatelessWidget  {
  const CustomSlidingPanel({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => GameBloc(
        gameRepository: GameRepository(),
      ),
      child: CustomSlidingPanelView(),
    );
  }
}

class CustomSlidingPanelView extends StatelessWidget {
  const CustomSlidingPanelView({ super.key });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Lausanne Quest')),
      body: BlocBuilder<GameBloc, GameState>(
        builder: (context, state) {
          final pois = state.POIs;

          if (state.currentIndex >= pois.length) {
            if (!state.hasReset) {
              context.read<GameBloc>().add(const PrepareForReset());

              WidgetsBinding.instance.addPostFrameCallback((_) {
                context.read<GameBloc>().add(const ResetGame());

                Navigator.of(context).pushReplacement(
                  MaterialPageRoute(builder: (_) => const EndPanel()),
                );
              });
            }

            return const Center(child: CircularProgressIndicator());
          }

          final currentPoi = pois[state.currentIndex];

          return SlidingUpPanel(
            panel: Center(
              child: Column(
                children: <Widget>[
                  Text(
                    currentPoi.description,
                    style: TextStyle(fontSize: 14),
                  ),
                  ElevatedButton(
                    onPressed: () => context.read<GameBloc>().add(
                          POI_IsVisited(currentPoi.index)),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.lightGreen.shade100,
                      padding: const EdgeInsets.symmetric(
                          horizontal: 60, vertical: 15),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    child: Text(
                      currentPoi.isVisited ? 'Visited' : 'Mark as Visited',
                      style: TextStyle(fontSize: 18, color: Colors.black),
                    ),
                  )
                ],
              ),
            ),
            collapsed: Container(
              color: Colors.blueGrey,
              child: Center(
                child: Text(
                  currentPoi.chapter,
                  style: const TextStyle(color: Colors.white),
                ),
              ),
            ),
            body: GameMap(),
          );
        },
      ),
    );
  }
}