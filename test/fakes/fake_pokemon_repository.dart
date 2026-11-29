import 'package:dartz/dartz.dart';
import 'package:pokemon_app/features/pokemon/domain/entities/pokemon.dart';
import 'package:pokemon_app/features/pokemon/domain/repositories/pokemon_repository.dart';

class FakePokemonRepository implements PokemonRepository {
  int calls = 0;
  @override
  Future<Either<SearchFailure, Pokemon>> findByName(String name) async {
    calls++;
    if (name == 'offline') return const Left(SearchFailure.serviceUnavailable);
    return name == 'pikachu'
        ? const Right(
            Pokemon(
              apiId: 25,
              name: 'pikachu',
              types: ['electric'],
              hp: 35,
              attack: 55,
              defense: 40,
              specialAttack: 50,
              specialDefense: 50,
              speed: 90,
            ),
          )
        : const Left(SearchFailure.notFound);
  }
}
