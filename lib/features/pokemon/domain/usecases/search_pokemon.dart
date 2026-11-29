import 'package:dartz/dartz.dart';

import '../entities/pokemon.dart';
import '../repositories/pokemon_repository.dart';

class SearchPokemon {
  const SearchPokemon(this.repository);

  final PokemonRepository repository;

  Future<Either<SearchFailure, Pokemon>> call(String input) async {
    final name = input.trim().toLowerCase();
    if (name.isEmpty) return const Left(SearchFailure.emptyName);
    return repository.findByName(name);
  }
}
