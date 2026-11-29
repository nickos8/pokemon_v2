import 'package:dartz/dartz.dart';

import '../entities/pokemon.dart';

enum SearchFailure { emptyName, notFound, serviceUnavailable }

abstract interface class PokemonRepository {
  Future<Either<SearchFailure, Pokemon>> findByName(String name);
}
