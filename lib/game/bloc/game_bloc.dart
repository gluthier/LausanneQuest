import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import 'dart:math';
import 'package:lausanne_quest/game/model/poi.dart';
import 'package:lausanne_quest/game/repository/game_repository.dart';

part 'game_event.dart';
part 'game_state.dart';

class GameBloc extends Bloc<GameEvent, GameState> {
  final GameRepository _gameRepository;

  GameBloc({required GameRepository gameRepository})
      : _gameRepository = gameRepository,
        super(GameState(
          POIs: gameRepository.fetchPOIs(),
          currentIndex: 0)) {

    on<POI_IsVisited>(_onPOI_IsVisited);
    on<POI_SelectByIndex>(_onPOI_SelectByIndex);
    on<FinishAllPOIs>(_onFinishAllPOIs);
    on<ResetGame>(_onResetGame);
  }

  List<String> getSuspects() {
    return _gameRepository.fetchSuspects();
  }

  List<Map<String, String>> getGameRules() {
    return _gameRepository.fetchGameRules();
  }

  void _onPOI_IsVisited(POI_IsVisited event, Emitter<GameState> emit) {
    final updatedPOIs = List<POI>.from(state.POIs);

    final targetIndex = updatedPOIs.indexWhere((poi) => poi.index == event.index);

    if (targetIndex != -1) {
      updatedPOIs[targetIndex] =
          updatedPOIs[targetIndex].copyWith(isVisited: true);
    }

    emit(GameState(
      POIs: updatedPOIs,
      currentIndex: min(state.currentIndex + 1, state.POIs.length - 1),
    ));
  }

  void _onPOI_SelectByIndex(POI_SelectByIndex event, Emitter<GameState> emit) {
    if (event.index >= 0 && event.index < state.POIs.length) {
      emit(state.copyWith(currentIndex: event.index));
    }
  }

  void _onFinishAllPOIs(FinishAllPOIs event, Emitter<GameState> emit) {
    final finishedPOIs = state.POIs.map((poi) =>
        poi.copyWith(isVisited: true)).toList();

    emit(GameState(
      POIs: finishedPOIs,
      currentIndex: state.POIs.length - 1,
    ));
  }

  void _onResetGame(ResetGame event, Emitter<GameState> emit) {
    final resetPOIs = state.POIs.map((poi) =>
        poi.copyWith(isVisited: false)).toList();

    emit(GameState(
        POIs: resetPOIs,
        currentIndex: 0
    ));
  }
}