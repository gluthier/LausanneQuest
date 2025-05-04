part of 'game_bloc.dart';

class GameState extends Equatable {
  final List<POI> POIs;

  const GameState({required this.POIs});

  @override
  List<Object> get props => [POIs];
}
