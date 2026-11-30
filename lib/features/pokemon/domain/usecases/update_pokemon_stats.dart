import 'package:dartz/dartz.dart';

import '../entities/pokemon.dart';
import '../repositories/collection_repository.dart';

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
