import 'package:path/path.dart' as path;
import 'package:sqflite/sqflite.dart';

Future<Database> openPokemonCollectionDatabase() async => openDatabase(
  path.join(await getDatabasesPath(), 'pokemon_collection.db'),
  version: 1,
  onCreate: createPokemonCollectionTables,
);

Future<void> createPokemonCollectionTables(
  Database database,
  int version,
) async {
  await database.execute('''
    CREATE TABLE collected_pokemon (
      api_id INTEGER PRIMARY KEY,
      name TEXT NOT NULL,
      types TEXT NOT NULL,
      hp INTEGER NOT NULL,
      attack INTEGER NOT NULL,
      defense INTEGER NOT NULL,
      special_attack INTEGER NOT NULL,
      special_defense INTEGER NOT NULL,
      speed INTEGER NOT NULL,
      portrait_url TEXT
    )
  ''');
}
