import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

import '../../domain/entities/pokemon.dart';
import '../../domain/repositories/collection_repository.dart';
import '../datasources/pokemon_local_data_source.dart';

@LazySingleton(as: CollectionRepository)
class CollectionRepositoryImpl implements CollectionRepository {
  const CollectionRepositoryImpl(this.local);
  final PokemonLocalDataSource local;

  @override
  Future<Either<CollectionFailure, bool>> addIfAbsent(Pokemon pokemon) async {
    try {
      return Right(await local.addIfAbsent(pokemon));
    } catch (_) {
      return const Left(CollectionFailure.storageUnavailable);
    }
  }

  @override
  Future<Either<CollectionFailure, List<Pokemon>>> getAll() async {
    try {
      return Right(await local.getAll());
    } catch (_) {
      return const Left(CollectionFailure.storageUnavailable);
    }
  }

  @override
  Future<Either<CollectionFailure, bool>> updateStats(Pokemon pokemon) async {
    try {
      return Right(await local.updateStats(pokemon));
    } catch (_) {
      return const Left(CollectionFailure.storageUnavailable);
    }
  }

  @override
  Future<Either<CollectionFailure, bool>> remove(int apiId) async {
    try {
      return Right(await local.remove(apiId));
    } catch (_) {
      return const Left(CollectionFailure.storageUnavailable);
    }
  }
}
