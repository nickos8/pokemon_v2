import 'dart:convert';

import '../../domain/entities/pokemon.dart';

class PokemonRow {
  static Map<String, Object?> toMap(Pokemon pokemon) => {
    'api_id': pokemon.apiId,
    'name': pokemon.name,
    'types': jsonEncode(pokemon.types),
    'hp': pokemon.hp,
    'attack': pokemon.attack,
    'defense': pokemon.defense,
    'special_attack': pokemon.specialAttack,
    'special_defense': pokemon.specialDefense,
    'speed': pokemon.speed,
    'portrait_url': pokemon.portraitUrl,
  };

  static Pokemon fromMap(Map<String, Object?> row) => Pokemon(
    apiId: row['api_id'] as int,
    name: row['name'] as String,
    types: List<String>.unmodifiable(
      (jsonDecode(row['types'] as String) as List).cast<String>(),
    ),
    hp: row['hp'] as int,
    attack: row['attack'] as int,
    defense: row['defense'] as int,
    specialAttack: row['special_attack'] as int,
    specialDefense: row['special_defense'] as int,
    speed: row['speed'] as int,
    portraitUrl: row['portrait_url'] as String?,
  );
}
