import 'package:dartz/dartz.dart';

import '../entities/pokemon.dart';

enum SearchFailure { emptyName, notFound }

abstract interface class PokemonRepository {
  Future<Either<SearchFailure, Pokemon>> findByName(String name);
}
