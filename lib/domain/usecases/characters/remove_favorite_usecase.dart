import 'package:rickandmorty_app/domain/repositories/character_repository.dart';

class RemoveFavoriteUsecase {
  final CharacterRepository repository;
  RemoveFavoriteUsecase(this.repository);

  Future<void> call(int characterId) async {
    return await repository.removeFavorite(characterId);
  }
}
