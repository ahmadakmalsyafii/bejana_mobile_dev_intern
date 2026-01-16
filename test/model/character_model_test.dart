import 'package:flutter_test/flutter_test.dart';
import 'package:rickandmorty_app/data/models/character_model.dart';
import 'package:rickandmorty_app/domain/entities/character.dart';

void main() {
  final testDummyJson = {
    "id": 1,
    "name": "Rick Sanchez",
    "status": "Alive",
    "species": "Human",
    "type": "",
    "gender": "Male",
    "origin": {
      "name": "Earth (C-137)",
      "url": "https://rickandmortyapi.com/api/location/1"
    },
    "location": {
      "name": "Citadel of Ricks",
      "url": "https://rickandmortyapi.com/api/location/3"
    },
    "image": "https://rickandmortyapi.com/api/character/avatar/1.jpeg",
    "episode": [
      "https://rickandmortyapi.com/api/episode/1",
      "https://rickandmortyapi.com/api/episode/2",
    ],
    "url": "https://rickandmortyapi.com/api/character/1",
    "created": "2017-11-04T18:48:46.250Z"
  };

  test('return a valid CharacterModel from JSON', () {
    final result = CharacterModel.fromJson(testDummyJson);

    expect(result, isA<CharacterModel>());
    expect(result.id, 1);
    expect(result.name, "Rick Sanchez");
    expect(result.origin, isA<CharacterLocation>());
  });
}
