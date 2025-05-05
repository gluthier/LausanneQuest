part of 'game_bloc.dart';

abstract class GameEvent extends Equatable {
  const GameEvent();

  @override
  List<Object> get props => [];
}

class POI_IsVisited extends GameEvent {
  final int index;

  const POI_IsVisited(this.index);

  @override
  List<Object> get props => [index];
}

class PrepareForReset extends GameEvent {
  const PrepareForReset();
}

class ResetGame extends GameEvent {
  const ResetGame();
}