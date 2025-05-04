import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:lausanne_quest/game/model/poi.dart';
import 'package:lausanne_quest/game/repository/game_repository.dart';

part 'game_event.dart';
part 'game_state.dart';

class GameBloc extends Bloc<GameEvent, GameState> {
  final GameRepository _gameRepository;

  GameBloc({required GameRepository gameRepository})
      : _gameRepository = gameRepository,
        super(GameState(POIs: gameRepository.fetchPOIs())) {
    on<POI_IsVisited>(_onPOI_IsVisited);
  }

  void _onPOI_IsVisited(POI_IsVisited event, Emitter<GameState> emit) {
    final updatedPOIs = List<POI>.from(state.POIs);

    final targetIndex = updatedPOIs.indexWhere((poi) => poi.index == event.index);

    if (targetIndex != -1) {
      updatedPOIs[targetIndex] =
          updatedPOIs[targetIndex].copyWith(isVisited: true);
    }

    emit(GameState(POIs: updatedPOIs));
  }
}