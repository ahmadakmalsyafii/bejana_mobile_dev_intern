import 'package:rickandmorty_app/domain/entities/character.dart';
import 'package:rickandmorty_app/domain/repositories/character_repository.dart';

class AddFavoriteUsecase {
  final CharacterRepository repository;
  AddFavoriteUsecase(this.repository);

  Future<void> call(Character character) async {
    return await repository.addFavorite(character);
  }
}
