// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes

import 'package:dio/dio.dart' as _i361;
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;
import 'package:pokemon_app/core/di/network_module.dart' as _i307;
import 'package:pokemon_app/core/di/storage_module.dart' as _i710;
import 'package:pokemon_app/features/pokemon/data/datasources/pokemon_local_data_source.dart'
    as _i12;
import 'package:pokemon_app/features/pokemon/data/datasources/pokemon_remote_data_source.dart'
    as _i566;
import 'package:pokemon_app/features/pokemon/data/repositories/collection_repository_impl.dart'
    as _i831;
import 'package:pokemon_app/features/pokemon/data/repositories/pokemon_repository_impl.dart'
    as _i626;
import 'package:pokemon_app/features/pokemon/domain/repositories/collection_repository.dart'
    as _i129;
import 'package:pokemon_app/features/pokemon/domain/repositories/pokemon_repository.dart'
    as _i33;
import 'package:pokemon_app/features/pokemon/domain/usecases/search_pokemon.dart'
    as _i391;
import 'package:pokemon_app/features/pokemon/presentation/bloc/pokemon_bloc.dart'
    as _i758;
import 'package:sqflite/sqflite.dart' as _i779;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  Future<_i174.GetIt> init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) async {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    final storageModule = _$StorageModule();
    final networkModule = _$NetworkModule();
    await gh.factoryAsync<_i779.Database>(
      () => storageModule.database,
      preResolve: true,
    );
    gh.lazySingleton<_i361.Dio>(() => networkModule.dio);
    gh.lazySingleton<_i12.PokemonLocalDataSource>(
      () => _i12.PokemonLocalDataSource(gh<_i779.Database>()),
    );
    gh.lazySingleton<_i566.PokemonRemoteDataSource>(
      () => _i566.PokemonRemoteDataSource(gh<_i361.Dio>()),
    );
    gh.lazySingleton<_i129.CollectionRepository>(
      () => _i831.CollectionRepositoryImpl(gh<_i12.PokemonLocalDataSource>()),
    );
    gh.lazySingleton<_i33.PokemonRepository>(
      () => _i626.PokemonRepositoryImpl(gh<_i566.PokemonRemoteDataSource>()),
    );
    gh.lazySingleton<_i391.SearchPokemon>(
      () => networkModule.searchPokemon(gh<_i33.PokemonRepository>()),
    );
    gh.factory<_i758.PokemonBloc>(
      () => _i758.PokemonBloc(gh<_i391.SearchPokemon>()),
    );
    return this;
  }
}

class _$StorageModule extends _i710.StorageModule {}

class _$NetworkModule extends _i307.NetworkModule {}
