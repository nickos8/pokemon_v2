import 'dart:async';

import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pokemon_app/features/pokemon/domain/entities/pokemon.dart';
import 'package:pokemon_app/features/pokemon/domain/repositories/pokemon_repository.dart';
import 'package:pokemon_app/features/pokemon/domain/usecases/search_pokemon.dart';
import 'package:pokemon_app/features/pokemon/presentation/bloc/pokemon_bloc.dart';

class PendingRepository implements PokemonRepository {
  final calls = <String, Completer<Either<SearchFailure, Pokemon>>>{};
  @override
  Future<Either<SearchFailure, Pokemon>> findByName(String name) {
    final completer = Completer<Either<SearchFailure, Pokemon>>();
    calls[name] = completer;
    return completer.future;
  }
}

void main() {
  test('older responses do not overwrite a newer search', () async {
    final repository = PendingRepository();
    final bloc = PokemonBloc(SearchPokemon(repository));
    addTearDown(bloc.close);
    bloc.add(const SearchSubmitted('pikachu'));
    await Future<void>.delayed(Duration.zero);
    bloc.add(const SearchSubmitted('charmander'));
    await Future<void>.delayed(Duration.zero);
    final latest = bloc.stream.firstWhere((s) => s is SearchFound);
    repository.calls['charmander']!.complete(
      const Right(Pokemon(apiId: 4, name: 'charmander')),
    );
    await latest;
    repository.calls['pikachu']!.complete(
      const Right(Pokemon(apiId: 25, name: 'pikachu')),
    );
    await Future<void>.delayed(Duration.zero);
    expect((bloc.state as SearchFound).pokemon.name, 'charmander');
  });
}
