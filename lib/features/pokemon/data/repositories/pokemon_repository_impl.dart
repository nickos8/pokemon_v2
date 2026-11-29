import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';

import '../../domain/entities/pokemon.dart';
import '../../domain/repositories/pokemon_repository.dart';
import '../datasources/pokemon_remote_data_source.dart';

@LazySingleton(as: PokemonRepository)
class PokemonRepositoryImpl implements PokemonRepository {
  const PokemonRepositoryImpl(this._remote);
  final PokemonRemoteDataSource _remote;

  @override
  Future<Either<SearchFailure, Pokemon>> findByName(String name) async {
    try {
      return Right((await _remote.findByName(name)).toEntity());
    } on DioException catch (error) {
      return Left(
        error.response?.statusCode == 404
            ? SearchFailure.notFound
            : SearchFailure.serviceUnavailable,
      );
    } catch (_) {
      return const Left(SearchFailure.serviceUnavailable);
    }
  }
}
