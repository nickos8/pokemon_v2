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

  Future<bool> updateStats(Pokemon pokemon) async {
    final count = await database.update(
      'collected_pokemon',
      {
        'hp': pokemon.hp,
        'attack': pokemon.attack,
        'defense': pokemon.defense,
        'special_attack': pokemon.specialAttack,
        'special_defense': pokemon.specialDefense,
        'speed': pokemon.speed,
      },
      where: 'api_id = ?',
      whereArgs: [pokemon.apiId],
    );
    return count == 1;
  }

  Future<bool> remove(int apiId) async {
    final count = await database.delete(
      'collected_pokemon',
      where: 'api_id = ?',
      whereArgs: [apiId],
    );
    return count == 1;
  }
}
