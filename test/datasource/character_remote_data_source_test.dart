import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:rickandmorty_app/core/error/exception.dart';
import 'package:rickandmorty_app/data/datasources/remote/character_remote_data_source.dart';
import 'package:rickandmorty_app/data/models/character_model.dart';

class FakeDio with DioMixin implements Dio {
  bool isError = false;

  @override
  Future<Response<T>> get<T>(
    String path, {
    Object? data,
    Map<String, dynamic>? queryParameters,
    Options? options,
    CancelToken? cancelToken,
    ProgressCallback? onReceiveProgress,
  }) async {
    if (isError) {
      throw DioException(
        requestOptions: RequestOptions(path: path),
        response: Response(
          requestOptions: RequestOptions(path: path),
          statusCode: 404,
          statusMessage: 'Not Found',
        ),
      );
    }

    return Response(
      requestOptions: RequestOptions(path: path),
      statusCode: 200,
      data:
          {
                "results": [
                  {
                    "id": 1,
                    "name": "Rick Simple",
                    "status": "Alive",
                    "species": "Human",
                    "type": "",
                    "gender": "Male",
                    "origin": {"name": "Earth", "url": ""},
                    "location": {"name": "Earth", "url": ""},
                    "image": "img.jpg",
                    "episode": [],
                    "url": "url",
                    "created": "2017-11-04T18:48:46.250Z",
                  },
                ],
              }
              as T,
    );
  }
}

void main() {
  late CharacterRemoteDataSourceImpl dataSource;
  late FakeDio fakeDio;

  setUp(() {
    fakeDio = FakeDio();
    dataSource = CharacterRemoteDataSourceImpl(dio: fakeDio);
  });

  test('Harus berhasil mengambil data karakter (Success Case)', () async {
    fakeDio.isError = false;
    final result = await dataSource.getAllCharacter(1);

    expect(result, isA<List<CharacterModel>>());
    expect(result.first.name, 'Rick Simple');
  });

  test(
    'Harus melempar ServerException jika terjadi error (Error Case)',
    () async {
      fakeDio.isError = true;

      expect(
        () => dataSource.getAllCharacter(1),
        throwsA(isA<ServerException>()),
      );
    },
  );
}
