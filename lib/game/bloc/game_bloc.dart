import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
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
          currentIndex: 0,
          hasReset: false)) {

    on<POI_IsVisited>(_onPOI_IsVisited);
    on<PrepareForReset>(_onPrepareForReset);
    on<ResetGame>(_onResetGame);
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
      currentIndex: state.currentIndex + 1,
      hasReset: state.hasReset
    ));
  }

  void _onPrepareForReset(PrepareForReset event, Emitter<GameState> emit) {
    emit(GameState(
        POIs: state.POIs,
        currentIndex: state.currentIndex,
        hasReset: true
    ));
  }

  void _onResetGame(ResetGame event, Emitter<GameState> emit) {
    final resetPOIs = state.POIs.map((poi) =>
        poi.copyWith(isVisited: false)).toList();

    emit(GameState(
        POIs: resetPOIs,
        currentIndex: 0,
        hasReset: false
    ));
  }
}