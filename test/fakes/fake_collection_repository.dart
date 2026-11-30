import 'package:dartz/dartz.dart';
import 'package:pokemon_app/features/pokemon/domain/entities/pokemon.dart';
import 'package:pokemon_app/features/pokemon/domain/repositories/collection_repository.dart';

class FakeCollectionRepository implements CollectionRepository {
  final saved = <int, Pokemon>{};
  bool failWrites = false;
  bool failReads = false;
  bool failUpdates = false;
  bool failRemovals = false;
  int writeCalls = 0;

  @override
  Future<Either<CollectionFailure, bool>> addIfAbsent(Pokemon pokemon) async {
    writeCalls++;
    if (failWrites) return const Left(CollectionFailure.storageUnavailable);
    if (saved.containsKey(pokemon.apiId)) return const Right(false);
    saved[pokemon.apiId] = pokemon;
    return const Right(true);
  }

  @override
  Future<Either<CollectionFailure, List<Pokemon>>> getAll() async {
    if (failReads) return const Left(CollectionFailure.storageUnavailable);
    return Right(List.unmodifiable(saved.values));
  }

  @override
  Future<Either<CollectionFailure, bool>> updateStats(Pokemon pokemon) async {
    writeCalls++;
    if (failUpdates) return const Left(CollectionFailure.storageUnavailable);
    final current = saved[pokemon.apiId];
    if (current == null) return const Right(false);
    saved[pokemon.apiId] = Pokemon(
      apiId: current.apiId,
      name: current.name,
      types: current.types,
      portraitUrl: current.portraitUrl,
      hp: pokemon.hp,
      attack: pokemon.attack,
      defense: pokemon.defense,
      specialAttack: pokemon.specialAttack,
      specialDefense: pokemon.specialDefense,
      speed: pokemon.speed,
    );
    return const Right(true);
  }

  @override
  Future<Either<CollectionFailure, bool>> remove(int apiId) async {
    writeCalls++;
    if (failRemovals) return const Left(CollectionFailure.storageUnavailable);
    return Right(saved.remove(apiId) != null);
  }
}
