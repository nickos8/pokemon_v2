import 'dart:io';

import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:path/path.dart' as path;
import 'package:sqflite_common_ffi/sqflite_ffi.dart';
import 'package:pokemon_app/features/pokemon/data/datasources/pokemon_database.dart';
import 'package:pokemon_app/features/pokemon/data/datasources/pokemon_local_data_source.dart';
import 'package:pokemon_app/features/pokemon/data/repositories/collection_repository_impl.dart';
import 'package:pokemon_app/features/pokemon/domain/entities/pokemon.dart';
import 'package:pokemon_app/features/pokemon/domain/repositories/collection_repository.dart';
import 'package:pokemon_app/features/pokemon/domain/usecases/collect_pokemon.dart';
import 'package:pokemon_app/features/pokemon/domain/usecases/get_collection.dart';

const pikachu = Pokemon(
  apiId: 25,
  name: 'pikachu',
  types: ['electric'],
  hp: 35,
  attack: 55,
  defense: 40,
  specialAttack: 50,
  specialDefense: 50,
  speed: 90,
  portraitUrl: 'https://example.test/25.png',
);
const bulbasaur = Pokemon(
  apiId: 1,
  name: 'bulbasaur',
  types: ['grass', 'poison'],
  hp: 45,
  attack: 49,
  defense: 49,
  specialAttack: 65,
  specialDefense: 65,
  speed: 45,
);

Future<List<Pokemon>> savedPokemon(CollectionRepository repository) async =>
    (await GetCollection(repository)()).fold(
      (failure) => throw StateError('Unexpected read failure: $failure'),
      (pokemon) => pokemon,
    );

void main() {
  sqfliteFfiInit();
  late Database database;
  late CollectionRepository repository;

  setUp(() async {
    database = await databaseFactoryFfi.openDatabase(
      inMemoryDatabasePath,
      options: OpenDatabaseOptions(version: 1, onCreate: createPokemonTables),
    );
    repository = CollectionRepositoryImpl(PokemonLocalDataSource(database));
  });
  tearDown(() async {
    if (database.isOpen) await database.close();
  });

  test('collection starts empty', () async {
    expect(await savedPokemon(repository), isEmpty);
  });

  test(
    'collect and read preserve all fields, null portrait and ID ordering',
    () async {
      expect(
        await CollectPokemon(repository)(pikachu),
        const Right(CollectResult.added),
      );
      await CollectPokemon(repository)(bulbasaur);
      expect(await savedPokemon(repository), [bulbasaur, pikachu]);
    },
  );

  test('duplicate ID does not overwrite the existing Pokémon', () async {
    final collect = CollectPokemon(repository);
    await collect(pikachu);
    expect(
      await collect(const Pokemon(apiId: 25, name: 'renamed')),
      const Right(CollectResult.alreadyCollected),
    );
    expect(await savedPokemon(repository), [pikachu]);
  });

  test(
    'concurrent duplicate inserts produce exactly one added result',
    () async {
      final collect = CollectPokemon(repository);
      final results = await Future.wait([collect(pikachu), collect(pikachu)]);
      expect(
        results
            .where(
              (r) =>
                  r ==
                  const Right<CollectionFailure, CollectResult>(
                    CollectResult.added,
                  ),
            )
            .length,
        1,
      );
      expect(
        results
            .where(
              (r) =>
                  r ==
                  const Right<CollectionFailure, CollectResult>(
                    CollectResult.alreadyCollected,
                  ),
            )
            .length,
        1,
      );
      expect(await savedPokemon(repository), [pikachu]);
    },
  );

  test(
    'closed database returns storage failure on both save and read',
    () async {
      await database.close();
      expect(
        await CollectPokemon(repository)(pikachu),
        const Left(CollectionFailure.storageUnavailable),
      );
      expect(
        await GetCollection(repository)(),
        const Left(CollectionFailure.storageUnavailable),
      );
    },
  );

  test(
    'saved Pokémon survive closing and reopening the file database',
    () async {
      final directory = await Directory.systemTemp.createTemp(
        'pokemon_collection_test_',
      );
      final file = path.join(directory.path, 'collection.db');
      try {
        var db = await databaseFactoryFfi.openDatabase(
          file,
          options: OpenDatabaseOptions(
            version: 1,
            onCreate: createPokemonTables,
          ),
        );
        var repo = CollectionRepositoryImpl(PokemonLocalDataSource(db));
        await CollectPokemon(repo)(pikachu);
        await db.close();
        db = await databaseFactoryFfi.openDatabase(
          file,
          options: OpenDatabaseOptions(
            version: 1,
            onCreate: createPokemonTables,
          ),
        );
        try {
          repo = CollectionRepositoryImpl(PokemonLocalDataSource(db));
          expect(await savedPokemon(repo), [pikachu]);
        } finally {
          await db.close();
        }
      } finally {
        await directory.delete(recursive: true);
      }
    },
  );
}
