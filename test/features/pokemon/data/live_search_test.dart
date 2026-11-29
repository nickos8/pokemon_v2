import 'package:dio/dio.dart';
import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:pokemon_app/features/pokemon/data/datasources/pokemon_remote_data_source.dart';
import 'package:pokemon_app/features/pokemon/data/models/pokemon_model.dart';
import 'package:pokemon_app/features/pokemon/data/repositories/pokemon_repository_impl.dart';
import 'package:pokemon_app/features/pokemon/domain/repositories/pokemon_repository.dart';

class MockDio extends Mock implements Dio {}

void main() {
  final json = <String, dynamic>{
    'id': 4,
    'name': 'charmander',
    'types': [
      {
        'type': {'name': 'fire'},
      },
    ],
    'stats': [
      for (final entry in {
        'speed': 65,
        'hp': 39,
        'attack': 52,
        'defense': 43,
        'special-attack': 60,
        'special-defense': 50,
      }.entries)
        {
          'base_stat': entry.value,
          'stat': {'name': entry.key},
        },
    ],
    'sprites': {
      'front_default': 'https://example.test/sprite.png',
      'other': {
        'official-artwork': {'front_default': 'https://example.test/art.png'},
      },
    },
  };

  test('maps named stats regardless of order and prefers official artwork', () {
    final pokemon = PokemonModel.fromJson(json).toEntity();
    expect(pokemon.apiId, 4);
    expect(pokemon.name, 'charmander');
    expect(pokemon.types, ['fire']);
    expect(
      [
        pokemon.hp,
        pokemon.attack,
        pokemon.defense,
        pokemon.specialAttack,
        pokemon.specialDefense,
        pokemon.speed,
      ],
      [39, 52, 43, 60, 50, 65],
    );
    expect(pokemon.portraitUrl, 'https://example.test/art.png');
  });

  test('uses sprite fallback when official artwork is unavailable', () {
    final pokemon = PokemonModel.fromJson({
      ...json,
      'sprites': {'front_default': 'https://example.test/sprite.png'},
    }).toEntity();
    expect(pokemon.portraitUrl, 'https://example.test/sprite.png');
  });

  test(
    'live repository requests the exact resource and returns its entity',
    () async {
      final dio = MockDio();
      when(() => dio.get<Map<String, dynamic>>('/pokemon/charmander'))
          .thenAnswer(
            (_) async => Response(data: json, requestOptions: RequestOptions()),
          );
      final result = await PokemonRepositoryImpl(PokemonRemoteDataSource(dio))
          .findByName('charmander');
      expect(result.fold((_) => null, (p) => p.name), 'charmander');
    },
  );

  for (final status in [404, 403, 500]) {
    test('maps HTTP $status to the correct failure', () async {
      final dio = MockDio();
      when(() => dio.get<Map<String, dynamic>>('/pokemon/missing')).thenThrow(
        DioException(
          requestOptions: RequestOptions(),
          response: Response(
            statusCode: status,
            requestOptions: RequestOptions(),
          ),
        ),
      );
      final result = await PokemonRepositoryImpl(PokemonRemoteDataSource(dio))
          .findByName('missing');
      expect(
        result,
        Left(
          status == 404
              ? SearchFailure.notFound
              : SearchFailure.serviceUnavailable,
        ),
      );
    });
  }

  test('maps timeout to serviceUnavailable', () async {
    final dio = MockDio();
    when(() => dio.get<Map<String, dynamic>>('/pokemon/pikachu')).thenThrow(
      DioException(
        requestOptions: RequestOptions(),
        type: DioExceptionType.receiveTimeout,
      ),
    );
    expect(
      await PokemonRepositoryImpl(PokemonRemoteDataSource(dio))
          .findByName('pikachu'),
      const Left(SearchFailure.serviceUnavailable),
    );
  });

  test(
    'missing required stats are a service failure, not zero values',
    () async {
      final dio = MockDio();
      when(() => dio.get<Map<String, dynamic>>('/pokemon/pikachu')).thenAnswer(
        (_) async => Response(
          data: {...json, 'stats': <Object>[]},
          requestOptions: RequestOptions(),
        ),
      );
      expect(
        await PokemonRepositoryImpl(PokemonRemoteDataSource(dio))
            .findByName('pikachu'),
        const Left(SearchFailure.serviceUnavailable),
      );
    },
  );

  test('maps malformed responses to serviceUnavailable', () async {
    final dio = MockDio();
    when(() => dio.get<Map<String, dynamic>>('/pokemon/pikachu')).thenAnswer(
      (_) async =>
          Response(data: {'id': 'bad'}, requestOptions: RequestOptions()),
    );
    expect(
      await PokemonRepositoryImpl(PokemonRemoteDataSource(dio))
          .findByName('pikachu'),
      const Left(SearchFailure.serviceUnavailable),
    );
  });
}
