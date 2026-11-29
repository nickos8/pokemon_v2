import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';

import '../../features/pokemon/domain/repositories/pokemon_repository.dart';
import '../../features/pokemon/domain/usecases/search_pokemon.dart';

@module
abstract class NetworkModule {
  @lazySingleton
  Dio get dio => Dio(
    BaseOptions(
      baseUrl: 'https://pokeapi.co/api/v2',
      connectTimeout: const Duration(seconds: 15),
      receiveTimeout: const Duration(seconds: 15),
    ),
  );

  @lazySingleton
  SearchPokemon searchPokemon(PokemonRepository repository) =>
      SearchPokemon(repository);
}
