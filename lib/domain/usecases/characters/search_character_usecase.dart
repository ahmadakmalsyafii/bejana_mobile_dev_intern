import 'package:rickandmorty_app/domain/entities/character.dart';
import 'package:rickandmorty_app/domain/repositories/character_repository.dart';

class SearchCharacterUseCase {
  final CharacterRepository repository;

  SearchCharacterUseCase(this.repository);

  Future<List<Character>> call(String query) {
    return repository.searchCharacter(query);
  }
}
