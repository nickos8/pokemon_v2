import 'package:dartz/dartz.dart';

import '../entities/pokemon.dart';

enum CollectionFailure { storageUnavailable }

abstract interface class CollectionRepository {
  /// Returns true only when a new entry is stored; duplicates remain unchanged.
  Future<Either<CollectionFailure, bool>> addIfAbsent(Pokemon pokemon);

  Future<Either<CollectionFailure, List<Pokemon>>> getAll();
}
