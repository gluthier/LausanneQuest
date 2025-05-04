import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lausanne_quest/game/bloc/game_bloc.dart';
import 'package:lausanne_quest/game/model/poi.dart';
import 'package:lausanne_quest/panels/end_panel.dart';
import 'package:sliding_up_panel/sliding_up_panel.dart';

import 'package:lausanne_quest/geolocation/views/game_map_view.dart';

class CustomSlidingPanel extends StatefulWidget  {
  CustomSlidingPanel({super.key});

  @override
  State<CustomSlidingPanel> createState() => _CustomSlidingPanelState();
}

class _CustomSlidingPanelState extends State<CustomSlidingPanel> {
  int currentIndex = 0;
  bool _hasReset = false;

  void _markCurrentPoiAsVisited(BuildContext context, List<POI> pois) {
    final poi = pois[currentIndex];
    if (!poi.isVisited) {
      context.read<GameBloc>().add(POI_IsVisited(poi.index));
    }

    setState(() {
      currentIndex = (currentIndex + 1).clamp(0, pois.length);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Lausanne Quest')),
      body: BlocBuilder<GameBloc, GameState>(
        builder: (context, state) {
          final pois = state.POIs;

          if (currentIndex >= pois.length) {
            if (!_hasReset) {
              _hasReset = true;

              WidgetsBinding.instance.addPostFrameCallback((_) {
                context.read<GameBloc>().add(const ResetGame());

                Navigator.of(context).pushReplacement(
                  MaterialPageRoute(builder: (_) => const EndPanel()),
                );
              });
            }

            return const Center(child: CircularProgressIndicator());
          }

          final currentPoi = pois[currentIndex];

          return SlidingUpPanel(
            panel: Center(
              child: Column(
                children: <Widget>[
                  Text(
                    currentPoi.description,
                    style: TextStyle(fontSize: 14),
                  ),
                  ElevatedButton(
                    onPressed: () => _markCurrentPoiAsVisited(context, pois),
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