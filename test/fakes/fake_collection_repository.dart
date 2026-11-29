import 'package:dartz/dartz.dart';
import 'package:pokemon_app/features/pokemon/domain/entities/pokemon.dart';
import 'package:pokemon_app/features/pokemon/domain/repositories/collection_repository.dart';

class FakeCollectionRepository implements CollectionRepository {
  final saved = <int, Pokemon>{};
  bool failWrites = false;
  bool failReads = false;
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
}
