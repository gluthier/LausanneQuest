part of 'game_bloc.dart';

abstract class GameEvent extends Equatable {
  const GameEvent();

  @override
  List<Object> get props => [];
}

class InitializeGame extends GameEvent {
  final BuildContext context;

  const InitializeGame(this.context);

  @override
  List<Object> get props => [context];
}

class POI_IsVisited extends GameEvent {
  final int index;

  const POI_IsVisited(this.index);

  @override
  List<Object> get props => [index];
}

class POI_SelectByIndex extends GameEvent {
  final int index;
  const POI_SelectByIndex(this.index);
}

class FinishAllPOIs extends GameEvent {
  const FinishAllPOIs();
}

class ResetGame extends GameEvent {
  const ResetGame();
}