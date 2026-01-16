import 'package:flutter_test/flutter_test.dart';
import 'package:rickandmorty_app/domain/entities/character.dart';
import 'package:rickandmorty_app/domain/repositories/character_repository.dart';
import 'package:rickandmorty_app/domain/usecases/characters/get_all_character_usecase.dart';

class FakeRepository implements CharacterRepository {
  @override
  Future<List<Character>> getAllCharacter(int page) async {
    return [
      Character(
        id: 1,
        name: "Rick",
        status: "Alive",
        species: "Human",
        type: "",
        gender: "Male",
        origin: CharacterLocation(name: "Earth", url: ""),
        location: CharacterLocation(name: "Earth", url: ""),
        image: "img",
        episode: [],
        url: "url",
        created: DateTime.timestamp(),
      ),
    ];
  }

  @override
  noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

void main() {
  test('UseCase harus mengambil data dari Repository', () async {
    final repository = FakeRepository();
    final usecase = GetAllCharacterUseCase(repository);

    final result = await usecase(1);

    expect(result.length, 1);
    expect(result.first.name, "Rick");
    expect(result.first.origin, isA<CharacterLocation>());
  });
}
