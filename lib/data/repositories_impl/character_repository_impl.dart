import 'package:rickandmorty_app/core/error/exception.dart';
import 'package:rickandmorty_app/core/error/failures.dart';
import 'package:rickandmorty_app/data/datasources/local/character_local_data_source.dart';
import 'package:rickandmorty_app/data/datasources/remote/character_remote_data_source.dart';
import 'package:rickandmorty_app/data/models/character_model.dart';
import 'package:rickandmorty_app/domain/entities/character.dart';
import 'package:rickandmorty_app/domain/repositories/character_repository.dart';

class CharacterRepositoryImpl implements CharacterRepository {
  final CharacterRemoteDataSource characterRemoteDataSource;
  final CharacterLocalDataSource characterLocalDataSource;

  CharacterRepositoryImpl({
    required this.characterRemoteDataSource,
    required this.characterLocalDataSource,
  });

  @override
  Future<List<Character>> getAllCharacter(int page) async {
    try {
      final characters = await characterRemoteDataSource.getAllCharacter(page);
      return characters;
    } on ServerException {
      throw ServerException();
    } catch (e) {
      throw ServerFailure();
    }
  }

  @override
  Future<List<Character>> searchCharacter(String query) async {
    try {
      final characters = await characterRemoteDataSource.searchCharacter(query);
      return characters;
    } on ServerException {
      throw ServerException();
    } catch (e) {
      throw ServerFailure();
    }
  }

  @override
  Future<void> addFavorite(Character character) async {
    try {
      final characterModel = CharacterModel(
        id: character.id,
        name: character.name,
        status: character.status,
        species: character.species,
        type: character.type,
        gender: character.gender,
        origin: character.origin,
        location: character.location,
        image: character.image,
        episode: character.episode,
        url: character.url,
        created: character.created,
      );
      await characterLocalDataSource.addFavorite(characterModel);
    } on ServerException {
      throw ServerException();
    } catch (e) {
      throw ServerFailure();
    }
  }

  @override
  Future<List<Character>> getFavorite() async {
    return await characterLocalDataSource.getFavorite();
  }

  @override
  Future<bool> isFavorite(int id) async {
    return await characterLocalDataSource.isFavorite(id);
  }

  @override
  Future<void> removeFavorite(int id) async {
    return await characterLocalDataSource.removeFavorite(id);
  }
}
