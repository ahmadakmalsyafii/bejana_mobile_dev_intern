import 'package:rickandmorty_app/domain/repositories/character_repository.dart';

class IsFavoriteUsecase {
  final CharacterRepository repository;
  IsFavoriteUsecase(this.repository);

  Future<bool> call(int characterId) async {
    return await repository.isFavorite(characterId);
  }
}
