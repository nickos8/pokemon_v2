import 'package:dartz/dartz.dart';

import '../entities/pokemon.dart';
import '../repositories/collection_repository.dart';

/// Outcome of attempting to add a Pokemon to the collection.
enum CollectResult { added, alreadyCollected }

/// Adds a Pokemon to the collection if it is not already saved.
class CollectPokemon {
  const CollectPokemon(this.repository);
  final CollectionRepository repository;

  Future<Either<CollectionFailure, CollectResult>> call(Pokemon pokemon) async {
    final result = await repository.addIfAbsent(pokemon);
    return result.map(
      (added) => added ? CollectResult.added : CollectResult.alreadyCollected,
    );
  }
}

/// Retrieves all Pokemon saved in the local collection.
class GetCollection {
  const GetCollection(this.repository);
  final CollectionRepository repository;

  Future<Either<CollectionFailure, List<Pokemon>>> call() =>
      repository.getAll();
}

/// Validates and updates editable stats for a collected Pokemon.
class UpdatePokemonStats {
  const UpdatePokemonStats(this.repository);

  final CollectionRepository repository;

  Future<Either<CollectionFailure, bool>> call(Pokemon pokemon) async {
    final stats = [
      pokemon.hp,
      pokemon.attack,
      pokemon.defense,
      pokemon.specialAttack,
      pokemon.specialDefense,
      pokemon.speed,
    ];
    if (stats.any((value) => value < 0)) {
      return const Left(CollectionFailure.invalidStats);
    }
    return repository.updateStats(pokemon);
  }
}

/// Removes a saved Pokemon from the local collection by API ID.
class RemovePokemonFromCollection {
  const RemovePokemonFromCollection(this.repository);

  final CollectionRepository repository;

  Future<Either<CollectionFailure, bool>> call(int apiId) =>
      repository.remove(apiId);
}
