import 'package:freezed_annotation/freezed_annotation.dart';

import '../../domain/entities/pokemon.dart';

part 'pokemon_model.freezed.dart';
part 'pokemon_model.g.dart';

@freezed
abstract class PokemonModel with _$PokemonModel {
  const PokemonModel._();
  const factory PokemonModel({
    required int id,
    required String name,
    required List<PokemonTypeModel> types,
    required List<PokemonStatModel> stats,
    required PokemonSpritesModel sprites,
  }) = _PokemonModel;
  factory PokemonModel.fromJson(Map<String, dynamic> json) =>
      _$PokemonModelFromJson(json);

  Pokemon toEntity() {
    int stat(String name) {
      final matches = stats.where((s) => s.stat.name == name).toList();
      if (matches.length != 1) {
        throw FormatException('Expected exactly one $name stat.');
      }
      return matches.single.baseStat;
    }

    return Pokemon(
      apiId: id,
      name: name,
      types: List.unmodifiable(types.map((t) => t.type.name)),
      hp: stat('hp'),
      attack: stat('attack'),
      defense: stat('defense'),
      specialAttack: stat('special-attack'),
      specialDefense: stat('special-defense'),
      speed: stat('speed'),
      portraitUrl:
          sprites.other?.officialArtwork?.frontDefault ?? sprites.frontDefault,
    );
  }
}

@freezed
abstract class NamedResourceModel with _$NamedResourceModel {
  const factory NamedResourceModel({required String name}) =
      _NamedResourceModel;
  factory NamedResourceModel.fromJson(Map<String, dynamic> json) =>
      _$NamedResourceModelFromJson(json);
}

@freezed
abstract class PokemonTypeModel with _$PokemonTypeModel {
  const factory PokemonTypeModel({required NamedResourceModel type}) =
      _PokemonTypeModel;
  factory PokemonTypeModel.fromJson(Map<String, dynamic> json) =>
      _$PokemonTypeModelFromJson(json);
}

@freezed
abstract class PokemonStatModel with _$PokemonStatModel {
  const factory PokemonStatModel({
    @JsonKey(name: 'base_stat') required int baseStat,
    required NamedResourceModel stat,
  }) = _PokemonStatModel;
  factory PokemonStatModel.fromJson(Map<String, dynamic> json) =>
      _$PokemonStatModelFromJson(json);
}

@freezed
abstract class PokemonSpritesModel with _$PokemonSpritesModel {
  const factory PokemonSpritesModel({
    @JsonKey(name: 'front_default') String? frontDefault,
    PokemonOtherSpritesModel? other,
  }) = _PokemonSpritesModel;
  factory PokemonSpritesModel.fromJson(Map<String, dynamic> json) =>
      _$PokemonSpritesModelFromJson(json);
}

@freezed
abstract class PokemonOtherSpritesModel with _$PokemonOtherSpritesModel {
  const factory PokemonOtherSpritesModel({
    @JsonKey(name: 'official-artwork') PokemonArtworkModel? officialArtwork,
  }) = _PokemonOtherSpritesModel;
  factory PokemonOtherSpritesModel.fromJson(Map<String, dynamic> json) =>
      _$PokemonOtherSpritesModelFromJson(json);
}

@freezed
abstract class PokemonArtworkModel with _$PokemonArtworkModel {
  const factory PokemonArtworkModel({
    @JsonKey(name: 'front_default') String? frontDefault,
  }) = _PokemonArtworkModel;
  factory PokemonArtworkModel.fromJson(Map<String, dynamic> json) =>
      _$PokemonArtworkModelFromJson(json);
}
