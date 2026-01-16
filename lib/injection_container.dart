import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';
import 'package:rickandmorty_app/data/datasources/local/character_local_data_source.dart';
import 'package:rickandmorty_app/data/datasources/remote/character_remote_data_source.dart';
import 'package:rickandmorty_app/data/repositories_impl/character_repository_impl.dart';
import 'package:rickandmorty_app/domain/repositories/character_repository.dart';
import 'package:rickandmorty_app/domain/usecases/characters/add_favorite_usecase.dart';
import 'package:rickandmorty_app/domain/usecases/characters/get_all_character_usecase.dart';
import 'package:rickandmorty_app/domain/usecases/characters/get_favorite_characters_usecase.dart';
import 'package:rickandmorty_app/domain/usecases/characters/remove_favorite_usecase.dart';
import 'package:rickandmorty_app/domain/usecases/characters/search_character_usecase.dart';
import 'package:rickandmorty_app/presentation/bloc/character/character_bloc.dart';
import 'package:rickandmorty_app/presentation/bloc/favorite/favorite_bloc.dart';

final di = GetIt.instance;
void init() {
  di.registerLazySingleton(() => Dio());

  di.registerFactory(
    () => CharacterBloc(getAllCharacter: di(), searchCharacter: di()),
  );
  di.registerFactory(
    () => FavoriteBloc(
      addFavoriteUsecase: di(),
      removeFavoriteUsecase: di(),
      getFavoriteCharactersUsecase: di(),
    ),
  );

  di.registerLazySingleton(() => GetFavoriteCharactersUsecase(di()));
  di.registerLazySingleton(() => AddFavoriteUsecase(di()));
  di.registerLazySingleton(() => RemoveFavoriteUsecase(di()));

  di.registerLazySingleton(() => GetAllCharacterUseCase(di()));
  di.registerLazySingleton(() => SearchCharacterUseCase(di()));

  di.registerLazySingleton<CharacterRemoteDataSource>(
    () => CharacterRemoteDataSourceImpl(dio: di()),
  );
  di.registerLazySingleton<CharacterLocalDataSource>(
    () => CharacterLocalDataSourceImpl(),
  );

  di.registerLazySingleton<CharacterRepository>(
    () => CharacterRepositoryImpl(
      characterRemoteDataSource: di(),
      characterLocalDataSource: di(),
    ),
  );
}
