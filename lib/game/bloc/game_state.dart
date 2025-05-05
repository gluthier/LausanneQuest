part of 'game_bloc.dart';

class GameState extends Equatable {
  final List<POI> POIs;
  final int currentIndex;
  final bool hasReset;

  const GameState({
    required this.POIs,
    required this.currentIndex,
    required this.hasReset,
  });

  @override
  List<Object> get props => [POIs, currentIndex, hasReset];
}
