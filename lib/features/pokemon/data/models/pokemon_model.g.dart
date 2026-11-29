// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'pokemon_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_PokemonModel _$PokemonModelFromJson(Map<String, dynamic> json) =>
    _PokemonModel(
      id: (json['id'] as num).toInt(),
      name: json['name'] as String,
      types: (json['types'] as List<dynamic>)
          .map((e) => PokemonTypeModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      stats: (json['stats'] as List<dynamic>)
          .map((e) => PokemonStatModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      sprites: PokemonSpritesModel.fromJson(
        json['sprites'] as Map<String, dynamic>,
      ),
    );

Map<String, dynamic> _$PokemonModelToJson(_PokemonModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'types': instance.types,
      'stats': instance.stats,
      'sprites': instance.sprites,
    };

_NamedResourceModel _$NamedResourceModelFromJson(Map<String, dynamic> json) =>
    _NamedResourceModel(name: json['name'] as String);

Map<String, dynamic> _$NamedResourceModelToJson(_NamedResourceModel instance) =>
    <String, dynamic>{'name': instance.name};

_PokemonTypeModel _$PokemonTypeModelFromJson(Map<String, dynamic> json) =>
    _PokemonTypeModel(
      type: NamedResourceModel.fromJson(json['type'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$PokemonTypeModelToJson(_PokemonTypeModel instance) =>
    <String, dynamic>{'type': instance.type};

_PokemonStatModel _$PokemonStatModelFromJson(Map<String, dynamic> json) =>
    _PokemonStatModel(
      baseStat: (json['base_stat'] as num).toInt(),
      stat: NamedResourceModel.fromJson(json['stat'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$PokemonStatModelToJson(_PokemonStatModel instance) =>
    <String, dynamic>{'base_stat': instance.baseStat, 'stat': instance.stat};

_PokemonSpritesModel _$PokemonSpritesModelFromJson(Map<String, dynamic> json) =>
    _PokemonSpritesModel(
      frontDefault: json['front_default'] as String?,
      other: json['other'] == null
          ? null
          : PokemonOtherSpritesModel.fromJson(
              json['other'] as Map<String, dynamic>,
            ),
    );

Map<String, dynamic> _$PokemonSpritesModelToJson(
  _PokemonSpritesModel instance,
) => <String, dynamic>{
  'front_default': instance.frontDefault,
  'other': instance.other,
};

_PokemonOtherSpritesModel _$PokemonOtherSpritesModelFromJson(
  Map<String, dynamic> json,
) => _PokemonOtherSpritesModel(
  officialArtwork: json['official-artwork'] == null
      ? null
      : PokemonArtworkModel.fromJson(
          json['official-artwork'] as Map<String, dynamic>,
        ),
);

Map<String, dynamic> _$PokemonOtherSpritesModelToJson(
  _PokemonOtherSpritesModel instance,
) => <String, dynamic>{'official-artwork': instance.officialArtwork};

_PokemonArtworkModel _$PokemonArtworkModelFromJson(Map<String, dynamic> json) =>
    _PokemonArtworkModel(frontDefault: json['front_default'] as String?);

Map<String, dynamic> _$PokemonArtworkModelToJson(
  _PokemonArtworkModel instance,
) => <String, dynamic>{'front_default': instance.frontDefault};
