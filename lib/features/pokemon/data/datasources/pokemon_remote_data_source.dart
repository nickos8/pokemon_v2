import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';

import '../models/pokemon_model.dart';

@lazySingleton
class PokemonRemoteDataSource {
  const PokemonRemoteDataSource(this._dio);
  final Dio _dio;

  Future<PokemonModel> findByName(String name) async {
    final response = await _dio.get<Map<String, dynamic>>(
      '/pokemon/${Uri.encodeComponent(name)}',
    );
    return PokemonModel.fromJson(response.data!);
  }
}
