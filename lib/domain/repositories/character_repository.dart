import 'package:rickandmorty_app/domain/entities/character.dart';

abstract class CharacterRepository {
  Future<List<Character>> getAllCharacter(int page);
  Future<List<Character>> searchCharacter(String query);

  Future<List<Character>> getFavorite();
  Future<void> addFavorite(Character character);
  Future<bool> isFavorite(int id);
  Future<void> removeFavorite(int id);
}
