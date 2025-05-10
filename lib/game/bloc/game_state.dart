part of 'game_bloc.dart';

class GameState extends Equatable {
  final List<POI> POIs;
  final int currentIndex;

  const GameState({
    required this.POIs,
    required this.currentIndex,
  });

  @override
  List<Object> get props => [POIs, currentIndex];
}
