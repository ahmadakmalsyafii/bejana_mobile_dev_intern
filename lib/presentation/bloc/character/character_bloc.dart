import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:rickandmorty_app/domain/usecases/characters/get_all_character_usecase.dart';
import 'package:rickandmorty_app/domain/usecases/characters/search_character_usecase.dart';
import 'package:rickandmorty_app/presentation/bloc/character/character_event.dart';
import 'package:rickandmorty_app/presentation/bloc/character/character_state.dart';

class CharacterBloc extends Bloc<CharacterEvent, CharacterState> {
  final GetAllCharacterUseCase getAllCharacter;
  final SearchCharacterUseCase searchCharacter;

  CharacterBloc({required this.getAllCharacter, required this.searchCharacter})
    : super(CharacterInitialState()) {
    on<GetAllCharacterEvent>(_onFetchCharacters);
    on<SearchCharacterEvent>(_onSearchCharacters);
  }

  Future<void> _onFetchCharacters(
    GetAllCharacterEvent event,
    Emitter<CharacterState> emit,
  ) async {
    if (state is CharacterLoadedState &&
        (state as CharacterLoadedState).hasReachedMax) {
      return;
    }
    try {
      if (state is CharacterInitialState) {
        emit(CharacterLoadingState());
        final characters = await getAllCharacter(1);
        emit(CharacterLoadedState(characters, page: 1, hasReachedMax: false));
        return;
      } else if (state is CharacterLoadedState) {
        final currentState = state as CharacterLoadedState;
        final nextPage = currentState.page + 1;
        final characters = await getAllCharacter(nextPage);

        if (characters.isEmpty) {
          emit(currentState.copyWith(hasReachedMax: true));
        } else {
          emit(
            CharacterLoadedState(
              currentState.characters + characters,
              page: nextPage,
              hasReachedMax: false,
            ),
          );
        }
      }
    } catch (e) {
      emit(CharacterErrorState(e.toString()));
    }
  }

  Future<void> _onSearchCharacters(
    SearchCharacterEvent event,
    Emitter<CharacterState> emit,
  ) async {
    emit(CharacterLoadingState());
    try {
      final characters = await searchCharacter(event.query);
      emit(CharacterLoadedState(characters, page: 1, hasReachedMax: true));
    } catch (e) {
      emit(
        e.toString().isEmpty
            ? CharacterLoadedState([], page: 1, hasReachedMax: true)
            : CharacterErrorState("No Character Found"),
      );
    }
  }
}
