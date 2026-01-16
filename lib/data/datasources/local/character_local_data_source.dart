import 'package:path/path.dart';
import 'package:rickandmorty_app/data/models/character_model.dart';
import 'package:sqflite/sqflite.dart';

abstract class CharacterLocalDataSource {
  Future<List<CharacterModel>> getFavorite();
  Future<void> addFavorite(CharacterModel character);
  Future<void> removeFavorite(int id);
  Future<bool> isFavorite(int id);
}

class CharacterLocalDataSourceImpl implements CharacterLocalDataSource {
  static Database? _database;

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDB('rickmorty.db');
    return _database!;
  }

  Future<Database> _initDB(String filePath) async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, filePath);

    return await openDatabase(
      path,
      version: 1,
      onCreate: (db, version) async {
        await db.execute('''
          CREATE TABLE favorites (
          id INTEGER PRIMARY KEY,
          name TEXT,
          status TEXT,
          species TEXT,
          type TEXT,
          gender TEXT,
          image TEXT,
          url TEXT,
          created TEXT,
          origin_name TEXT,
          origin_url TEXT,
          location_name TEXT,
          location_url TEXT,
          episode TEXT  
        )
      ''');
      },
    );
  }

  @override
  Future<void> addFavorite(CharacterModel character) async {
    final db = await database;
    await db.insert(
      'favorites',
      character.toJson(),
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  @override
  Future<List<CharacterModel>> getFavorite() async {
    final db = await database;
    final result = await db.query('favorites');

    return result.map((json) {
      final Map<String, dynamic> modifiedJson = Map.of(json);

      modifiedJson['origin'] = {
        'name': json['origin_name'],
        'url': json['origin_url'],
      };
      modifiedJson['location'] = {
        'name': json['location_name'],
        'url': json['location_url'],
      };

      String episodeString = json['episode'] as String? ?? '';
      if (episodeString.isNotEmpty) {
        modifiedJson['episode'] = episodeString.split(',');
      } else {
        modifiedJson['episode'] = <String>[];
      }

      return CharacterModel.fromJson(modifiedJson);
    }).toList();
  }

  @override
  Future<bool> isFavorite(int id) async {
    try {
      final db = await database;
      final result = await db.query(
        'favorites',
        where: 'id = ?',
        whereArgs: [id],
      );
      return result.isNotEmpty;
    } catch (e) {
      return false;
    }
  }

  @override
  Future<void> removeFavorite(int id) async {
    try {
      final db = await database;
      await db.delete('favorites', where: 'id = ?', whereArgs: [id]);
    } catch (e) {
      rethrow;
    }
  }
}
