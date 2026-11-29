import 'package:flutter_test/flutter_test.dart';
import 'package:pokemon_app/features/pokemon/domain/entities/pokemon.dart';

void main() {
  test('two Pokémon with the same complete data are equal', () {
    const first = Pokemon(
      apiId: 25,
      name: 'pikachu',
      types: ['electric'],
      hp: 35,
      attack: 55,
      defense: 40,
      specialAttack: 50,
      specialDefense: 50,
      speed: 90,
      portraitUrl: 'https://example.test/pikachu.png',
    );

    const second = Pokemon(
      apiId: 25,
      name: 'pikachu',
      types: ['electric'],
      hp: 35,
      attack: 55,
      defense: 40,
      specialAttack: 50,
      specialDefense: 50,
      speed: 90,
      portraitUrl: 'https://example.test/pikachu.png',
    );

    expect(first, second);
  });
}
