import 'package:dartz/dartz.dart';

import '../entities/pokemon.dart';
import '../repositories/collection_repository.dart';

enum CollectResult { added, alreadyCollected }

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
