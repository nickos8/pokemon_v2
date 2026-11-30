import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pokemon_app/features/pokemon/domain/entities/pokemon.dart';
import 'package:pokemon_app/features/pokemon/domain/repositories/collection_repository.dart';
import 'package:pokemon_app/features/pokemon/domain/usecases/remove_pokemon_from_collection.dart';
import 'package:pokemon_app/features/pokemon/domain/usecases/update_pokemon_stats.dart';

import '../../../fakes/fake_collection_repository.dart';

void main() {
  const pikachu = Pokemon(apiId: 25, name: 'pikachu', hp: 35);
  const edited = Pokemon(
    apiId: 25,
    name: 'pikachu',
    hp: 0,
    attack: 100,
    defense: 101,
    specialAttack: 102,
    specialDefense: 103,
    speed: 104,
  );

  test(
    'valid stats including zero update the selected collection entry',
    () async {
      final repository = FakeCollectionRepository()..saved[25] = pikachu;
      expect(await UpdatePokemonStats(repository)(edited), const Right(true));
      expect(repository.saved[25], edited);
      expect(
        await RemovePokemonFromCollection(repository)(25),
        const Right(true),
      );
      expect(repository.saved, isEmpty);
    },
  );

  test('missing entries return false instead of creating a row', () async {
    final repository = FakeCollectionRepository();
    expect(await UpdatePokemonStats(repository)(edited), const Right(false));
    expect(
      await RemovePokemonFromCollection(repository)(25),
      const Right(false),
    );
    expect(repository.saved, isEmpty);
  });

  test('failed mutations preserve data and expose storage failure', () async {
    final repository = FakeCollectionRepository()
      ..saved[25] = pikachu
      ..failUpdates = true
      ..failRemovals = true;
    expect(
      await UpdatePokemonStats(repository)(edited),
      const Left(CollectionFailure.storageUnavailable),
    );
    expect(
      await RemovePokemonFromCollection(repository)(25),
      const Left(CollectionFailure.storageUnavailable),
    );
    expect(repository.saved[25], pikachu);
  });

  const invalid = [
    Pokemon(apiId: 25, name: 'pikachu', hp: -1),
    Pokemon(apiId: 25, name: 'pikachu', attack: -1),
    Pokemon(apiId: 25, name: 'pikachu', defense: -1),
    Pokemon(apiId: 25, name: 'pikachu', specialAttack: -1),
    Pokemon(apiId: 25, name: 'pikachu', specialDefense: -1),
    Pokemon(apiId: 25, name: 'pikachu', speed: -1),
  ];
  for (var index = 0; index < invalid.length; index++) {
    test('negative stat ${index + 1} is rejected before storage', () async {
      final repository = FakeCollectionRepository()..saved[25] = pikachu;
      expect(
        await UpdatePokemonStats(repository)(invalid[index]),
        const Left(CollectionFailure.invalidStats),
      );
      expect(repository.writeCalls, 0);
      expect(repository.saved[25], pikachu);
    });
  }
}
