import 'package:dio/dio.dart';
import 'package:rickandmorty_app/core/constant/api.dart';
import 'package:rickandmorty_app/core/error/exception.dart';
import 'package:rickandmorty_app/data/models/character_model.dart';
import 'package:rickandmorty_app/domain/entities/character.dart';

abstract class CharacterRemoteDataSource {
  Future<List<Character>> getAllCharacter(int page);
  Future<List<Character>> searchCharacter(String query);
}

class CharacterRemoteDataSourceImpl implements CharacterRemoteDataSource {
  final Dio dio;

  CharacterRemoteDataSourceImpl({required this.dio});

  @override
  Future<List<Character>> getAllCharacter(int page) async {
    try {
      final response = await dio.get(
        '$baseURL/$characterEndpoint',
        queryParameters: {'page': page},
      );

      if (response.statusCode == 200) {
        final results = response.data['results'] as List;
        return results
            .map((characterJson) => CharacterModel.fromJson(characterJson))
            .toList();
      } else {
        throw ServerException();
      }
    } catch (e) {
      throw ServerException();
    }
  }

  @override
  Future<List<Character>> searchCharacter(String query) async {
    final response = await dio.get(
      '$baseURL/$characterEndpoint',
      queryParameters: {'name': query},
    );

    if (response.statusCode == 200) {
      final results = response.data['results'] as List;
      return results
          .map((characterJson) => CharacterModel.fromJson(characterJson))
          .toList();
    } else {
      throw ServerException();
    }
  }
}
