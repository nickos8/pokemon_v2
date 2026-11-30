import 'package:dartz/dartz.dart';

import '../repositories/collection_repository.dart';

class RemovePokemonFromCollection {
  const RemovePokemonFromCollection(this.repository);

  final CollectionRepository repository;

  Future<Either<CollectionFailure, bool>> call(int apiId) =>
      repository.remove(apiId);
}
