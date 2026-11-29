import 'package:dartz/dartz.dart';

import '../../domain/entities/pokemon.dart';
import '../../domain/repositories/pokemon_repository.dart';

/// Offline fixture for the first learning milestone.
class DemoPokemonRepository implements PokemonRepository {
  const DemoPokemonRepository();

  @override
  Future<Either<SearchFailure, Pokemon>> findByName(String name) async {
    return name == 'pikachu'
        ? const Right(Pokemon(apiId: 25, name: 'pikachu'))
        : const Left(SearchFailure.notFound);
  }
}
