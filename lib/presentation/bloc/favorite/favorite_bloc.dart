import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:rickandmorty_app/domain/usecases/characters/add_favorite_usecase.dart';
import 'package:rickandmorty_app/domain/usecases/characters/get_favorite_characters_usecase.dart';
import 'package:rickandmorty_app/domain/usecases/characters/is_favorite_usecase.dart';
import 'package:rickandmorty_app/domain/usecases/characters/remove_favorite_usecase.dart';
import 'package:rickandmorty_app/presentation/bloc/favorite/favorite_event.dart';
import 'package:rickandmorty_app/presentation/bloc/favorite/favorite_state.dart';

class FavoriteBloc extends Bloc<FavoriteEvent, FavoriteState> {
  final AddFavoriteUsecase addFavoriteUsecase;
  final RemoveFavoriteUsecase removeFavoriteUsecase;
  final GetFavoriteCharactersUsecase getFavoriteCharactersUsecase;

  FavoriteBloc({
    required this.addFavoriteUsecase,
    required this.removeFavoriteUsecase,
    required this.getFavoriteCharactersUsecase,
  }) : super(FavoriteInitial()) {
    on<LoadFavoriteEvent>(_onLoadFavorite);
    on<AddFavoriteEvent>(_onAddFavorite);
    on<RemoveFavoriteEvent>(_onRemoveFavorite);
  }

  Future<void> _onLoadFavorite(
    LoadFavoriteEvent event,
    Emitter<FavoriteState> emit,
  ) async {
    emit(FavoriteLoading());
    try {
      final favorites = await getFavoriteCharactersUsecase();
      emit(FavoriteLoaded(favorites));
    } catch (e) {
      emit(FavoriteError("Failed to load favorites"));
    }
  }

  Future<void> _onAddFavorite(
    AddFavoriteEvent event,
    Emitter<FavoriteState> emit,
  ) async {
    try {
      await addFavoriteUsecase(event.character);
      add(LoadFavoriteEvent());
    } catch (e) {
      emit(FavoriteError("Failed to add favorite"));
    }
  }

  Future<void> _onRemoveFavorite(
    RemoveFavoriteEvent event,
    Emitter<FavoriteState> emit,
  ) async {
    try {
      await removeFavoriteUsecase(event.characterId);
      add(LoadFavoriteEvent());
    } catch (e) {
      emit(FavoriteError("Failed to remove favorite"));
    }
  }

  void dispose() {
    close();
  }
}
