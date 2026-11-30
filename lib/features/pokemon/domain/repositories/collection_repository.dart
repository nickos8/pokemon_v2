import 'package:dartz/dartz.dart';

import '../entities/pokemon.dart';

enum CollectionFailure { storageUnavailable, invalidStats }

abstract interface class CollectionRepository {
  /// Returns true only when a new entry is stored; duplicates remain unchanged.
  Future<Either<CollectionFailure, bool>> addIfAbsent(Pokemon pokemon);

  Future<Either<CollectionFailure, List<Pokemon>>> getAll();

  /// Updates only the six stats; returns false if the API ID is not collected.
  Future<Either<CollectionFailure, bool>> updateStats(Pokemon pokemon);

  /// Removes only the local entry; returns false if the API ID is not collected.
  Future<Either<CollectionFailure, bool>> remove(int apiId);
}
