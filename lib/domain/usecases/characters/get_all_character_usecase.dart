import 'package:rickandmorty_app/domain/entities/character.dart';
import 'package:rickandmorty_app/domain/repositories/character_repository.dart';

class GetAllCharacterUseCase {
  final CharacterRepository repository;

  GetAllCharacterUseCase(this.repository);

  Future<List<Character>> call(int page) {
    return repository.getAllCharacter(page);
  }
}
