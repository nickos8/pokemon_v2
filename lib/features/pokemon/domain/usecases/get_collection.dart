import 'package:dartz/dartz.dart';

import '../entities/pokemon.dart';
import '../repositories/collection_repository.dart';

class GetCollection {
  const GetCollection(this.repository);
  final CollectionRepository repository;

  Future<Either<CollectionFailure, List<Pokemon>>> call() =>
      repository.getAll();
}
