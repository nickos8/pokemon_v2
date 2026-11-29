import 'package:equatable/equatable.dart';

class Pokemon extends Equatable {
  const Pokemon({
    required this.apiId,
    required this.name,
    this.types = const [],
    this.hp = 0,
    this.attack = 0,
    this.defense = 0,
    this.specialAttack = 0,
    this.specialDefense = 0,
    this.speed = 0,
    this.portraitUrl,
  });

  final int apiId;
  final String name;
  final List<String> types;
  final int hp;
  final int attack;
  final int defense;
  final int specialAttack;
  final int specialDefense;
  final int speed;
  final String? portraitUrl;

  @override
  List<Object?> get props => [
    apiId,
    name,
    types,
    hp,
    attack,
    defense,
    specialAttack,
    specialDefense,
    speed,
    portraitUrl,
  ];
}
