import 'package:injectable/injectable.dart';
import 'package:sqflite/sqflite.dart';

import '../../domain/entities/pokemon.dart';
import '../models/pokemon_row.dart';

@lazySingleton
class PokemonLocalDataSource {
  const PokemonLocalDataSource(this.database);
  final Database database;

  Future<bool> addIfAbsent(Pokemon pokemon) =>
      database.transaction((txn) async {
        await txn.insert(
          'collected_pokemon',
          PokemonRow.toMap(pokemon),
          conflictAlgorithm: ConflictAlgorithm.ignore,
        );
        final changes = await txn.rawQuery('SELECT changes() AS count');
        return changes.single['count'] == 1;
      });

  Future<List<Pokemon>> getAll() async {
    final rows = await database.query(
      'collected_pokemon',
      orderBy: 'api_id ASC',
    );
    return List.unmodifiable(rows.map(PokemonRow.fromMap));
  }
}
