import 'package:injectable/injectable.dart';
import 'package:sqflite/sqflite.dart';

import '../../features/pokemon/data/datasources/pokemon_collection_database.dart';

@module
abstract class StorageModule {
  @preResolve
  Future<Database> get database => openPokemonCollectionDatabase();
}
