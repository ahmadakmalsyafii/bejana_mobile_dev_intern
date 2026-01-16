import 'package:rickandmorty_app/domain/entities/character.dart';
import 'package:rickandmorty_app/domain/repositories/character_repository.dart';

class GetFavoriteCharactersUsecase {
  CharacterRepository repository;

  GetFavoriteCharactersUsecase(this.repository);

  Future<List<Character>> call() {
    return repository.getFavorite();
  }
}
