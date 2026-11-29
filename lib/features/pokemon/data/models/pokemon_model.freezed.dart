// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'pokemon_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$PokemonModel {

 int get id; String get name; List<PokemonTypeModel> get types; List<PokemonStatModel> get stats; PokemonSpritesModel get sprites;
/// Create a copy of PokemonModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PokemonModelCopyWith<PokemonModel> get copyWith => _$PokemonModelCopyWithImpl<PokemonModel>(this as PokemonModel, _$identity);

  /// Serializes this PokemonModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as PokemonModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PokemonModel&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name)&&const DeepCollectionEquality().equals(other.types, _this.types)&&const DeepCollectionEquality().equals(other.stats, _this.stats)&&(identical(other.sprites, _this.sprites) || other.sprites == _this.sprites));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as PokemonModel;
  return Object.hash(runtimeType,_this.id,_this.name,const DeepCollectionEquality().hash(_this.types),const DeepCollectionEquality().hash(_this.stats),_this.sprites);
}

@override
String toString() {
  final _this = this as PokemonModel;
  return 'PokemonModel(id: ${_this.id}, name: ${_this.name}, types: ${_this.types}, stats: ${_this.stats}, sprites: ${_this.sprites})';
}


}

/// @nodoc
abstract mixin class $PokemonModelCopyWith<$Res>  {
  factory $PokemonModelCopyWith(PokemonModel value, $Res Function(PokemonModel) _then) = _$PokemonModelCopyWithImpl;
@useResult
$Res call({
 int id, String name, List<PokemonTypeModel> types, List<PokemonStatModel> stats, PokemonSpritesModel sprites
});


$PokemonSpritesModelCopyWith<$Res> get sprites;

}
/// @nodoc
class _$PokemonModelCopyWithImpl<$Res>
    implements $PokemonModelCopyWith<$Res> {
  _$PokemonModelCopyWithImpl(this._self, this._then);

  final PokemonModel _self;
  final $Res Function(PokemonModel) _then;

/// Create a copy of PokemonModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? types = null,Object? stats = null,Object? sprites = null,}) {
  return _then(PokemonModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,types: null == types ? _self.types : types // ignore: cast_nullable_to_non_nullable
as List<PokemonTypeModel>,stats: null == stats ? _self.stats : stats // ignore: cast_nullable_to_non_nullable
as List<PokemonStatModel>,sprites: null == sprites ? _self.sprites : sprites // ignore: cast_nullable_to_non_nullable
as PokemonSpritesModel,
  ));
}
/// Create a copy of PokemonModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PokemonSpritesModelCopyWith<$Res> get sprites {
  
  return $PokemonSpritesModelCopyWith<$Res>(_self.sprites, (value) {
    return _then(_self.copyWith(sprites: value));
  });
}
}


/// Adds pattern-matching-related methods to [PokemonModel].
extension PokemonModelPatterns on PokemonModel {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PokemonModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PokemonModel() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PokemonModel value)  $default,){
final _that = this;
switch (_that) {
case _PokemonModel():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PokemonModel value)?  $default,){
final _that = this;
switch (_that) {
case _PokemonModel() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String name,  List<PokemonTypeModel> types,  List<PokemonStatModel> stats,  PokemonSpritesModel sprites)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PokemonModel() when $default != null:
return $default(_that.id,_that.name,_that.types,_that.stats,_that.sprites);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String name,  List<PokemonTypeModel> types,  List<PokemonStatModel> stats,  PokemonSpritesModel sprites)  $default,) {final _that = this;
switch (_that) {
case _PokemonModel():
return $default(_that.id,_that.name,_that.types,_that.stats,_that.sprites);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String name,  List<PokemonTypeModel> types,  List<PokemonStatModel> stats,  PokemonSpritesModel sprites)?  $default,) {final _that = this;
switch (_that) {
case _PokemonModel() when $default != null:
return $default(_that.id,_that.name,_that.types,_that.stats,_that.sprites);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PokemonModel extends PokemonModel {
  const _PokemonModel({required this.id, required this.name, required  List<PokemonTypeModel> types, required  List<PokemonStatModel> stats, required this.sprites}): _types = types,_stats = stats,super._();
  factory _PokemonModel.fromJson(Map<String, dynamic> json) => _$PokemonModelFromJson(json);

@override final  int id;
@override final  String name;
 final  List<PokemonTypeModel> _types;
@override List<PokemonTypeModel> get types {
  if (_types is EqualUnmodifiableListView) return _types;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_types);
}

 final  List<PokemonStatModel> _stats;
@override List<PokemonStatModel> get stats {
  if (_stats is EqualUnmodifiableListView) return _stats;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_stats);
}

@override final  PokemonSpritesModel sprites;

/// Create a copy of PokemonModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PokemonModelCopyWith<_PokemonModel> get copyWith => __$PokemonModelCopyWithImpl<_PokemonModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PokemonModelToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PokemonModel&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&const DeepCollectionEquality().equals(other.types, _types)&&const DeepCollectionEquality().equals(other.stats, _stats)&&(identical(other.sprites, sprites) || other.sprites == sprites));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,name,const DeepCollectionEquality().hash(_types),const DeepCollectionEquality().hash(_stats),sprites);
}

@override
String toString() {
    return 'PokemonModel(id: $id, name: $name, types: $types, stats: $stats, sprites: $sprites)';
}


}

/// @nodoc
abstract mixin class _$PokemonModelCopyWith<$Res> implements $PokemonModelCopyWith<$Res> {
  factory _$PokemonModelCopyWith(_PokemonModel value, $Res Function(_PokemonModel) _then) = __$PokemonModelCopyWithImpl;
@override @useResult
$Res call({
 int id, String name, List<PokemonTypeModel> types, List<PokemonStatModel> stats, PokemonSpritesModel sprites
});


@override $PokemonSpritesModelCopyWith<$Res> get sprites;

}
/// @nodoc
class __$PokemonModelCopyWithImpl<$Res>
    implements _$PokemonModelCopyWith<$Res> {
  __$PokemonModelCopyWithImpl(this._self, this._then);

  final _PokemonModel _self;
  final $Res Function(_PokemonModel) _then;

/// Create a copy of PokemonModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? types = null,Object? stats = null,Object? sprites = null,}) {
  return _then(_PokemonModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,types: null == types ? _self._types : types // ignore: cast_nullable_to_non_nullable
as List<PokemonTypeModel>,stats: null == stats ? _self._stats : stats // ignore: cast_nullable_to_non_nullable
as List<PokemonStatModel>,sprites: null == sprites ? _self.sprites : sprites // ignore: cast_nullable_to_non_nullable
as PokemonSpritesModel,
  ));
}

/// Create a copy of PokemonModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PokemonSpritesModelCopyWith<$Res> get sprites {
  
  return $PokemonSpritesModelCopyWith<$Res>(_self.sprites, (value) {
    return _then(_self.copyWith(sprites: value));
  });
}
}


/// @nodoc
mixin _$NamedResourceModel {

 String get name;
/// Create a copy of NamedResourceModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$NamedResourceModelCopyWith<NamedResourceModel> get copyWith => _$NamedResourceModelCopyWithImpl<NamedResourceModel>(this as NamedResourceModel, _$identity);

  /// Serializes this NamedResourceModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as NamedResourceModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NamedResourceModel&&(identical(other.name, _this.name) || other.name == _this.name));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as NamedResourceModel;
  return Object.hash(runtimeType,_this.name);
}

@override
String toString() {
  final _this = this as NamedResourceModel;
  return 'NamedResourceModel(name: ${_this.name})';
}


}

/// @nodoc
abstract mixin class $NamedResourceModelCopyWith<$Res>  {
  factory $NamedResourceModelCopyWith(NamedResourceModel value, $Res Function(NamedResourceModel) _then) = _$NamedResourceModelCopyWithImpl;
@useResult
$Res call({
 String name
});




}
/// @nodoc
class _$NamedResourceModelCopyWithImpl<$Res>
    implements $NamedResourceModelCopyWith<$Res> {
  _$NamedResourceModelCopyWithImpl(this._self, this._then);

  final NamedResourceModel _self;
  final $Res Function(NamedResourceModel) _then;

/// Create a copy of NamedResourceModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? name = null,}) {
  return _then(NamedResourceModel(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [NamedResourceModel].
extension NamedResourceModelPatterns on NamedResourceModel {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _NamedResourceModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _NamedResourceModel() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _NamedResourceModel value)  $default,){
final _that = this;
switch (_that) {
case _NamedResourceModel():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _NamedResourceModel value)?  $default,){
final _that = this;
switch (_that) {
case _NamedResourceModel() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String name)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _NamedResourceModel() when $default != null:
return $default(_that.name);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String name)  $default,) {final _that = this;
switch (_that) {
case _NamedResourceModel():
return $default(_that.name);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String name)?  $default,) {final _that = this;
switch (_that) {
case _NamedResourceModel() when $default != null:
return $default(_that.name);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _NamedResourceModel implements NamedResourceModel {
  const _NamedResourceModel({required this.name});
  factory _NamedResourceModel.fromJson(Map<String, dynamic> json) => _$NamedResourceModelFromJson(json);

@override final  String name;

/// Create a copy of NamedResourceModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$NamedResourceModelCopyWith<_NamedResourceModel> get copyWith => __$NamedResourceModelCopyWithImpl<_NamedResourceModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$NamedResourceModelToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _NamedResourceModel&&(identical(other.name, name) || other.name == name));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,name);
}

@override
String toString() {
    return 'NamedResourceModel(name: $name)';
}


}

/// @nodoc
abstract mixin class _$NamedResourceModelCopyWith<$Res> implements $NamedResourceModelCopyWith<$Res> {
  factory _$NamedResourceModelCopyWith(_NamedResourceModel value, $Res Function(_NamedResourceModel) _then) = __$NamedResourceModelCopyWithImpl;
@override @useResult
$Res call({
 String name
});




}
/// @nodoc
class __$NamedResourceModelCopyWithImpl<$Res>
    implements _$NamedResourceModelCopyWith<$Res> {
  __$NamedResourceModelCopyWithImpl(this._self, this._then);

  final _NamedResourceModel _self;
  final $Res Function(_NamedResourceModel) _then;

/// Create a copy of NamedResourceModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? name = null,}) {
  return _then(_NamedResourceModel(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$PokemonTypeModel {

 NamedResourceModel get type;
/// Create a copy of PokemonTypeModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PokemonTypeModelCopyWith<PokemonTypeModel> get copyWith => _$PokemonTypeModelCopyWithImpl<PokemonTypeModel>(this as PokemonTypeModel, _$identity);

  /// Serializes this PokemonTypeModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as PokemonTypeModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PokemonTypeModel&&(identical(other.type, _this.type) || other.type == _this.type));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as PokemonTypeModel;
  return Object.hash(runtimeType,_this.type);
}

@override
String toString() {
  final _this = this as PokemonTypeModel;
  return 'PokemonTypeModel(type: ${_this.type})';
}


}

/// @nodoc
abstract mixin class $PokemonTypeModelCopyWith<$Res>  {
  factory $PokemonTypeModelCopyWith(PokemonTypeModel value, $Res Function(PokemonTypeModel) _then) = _$PokemonTypeModelCopyWithImpl;
@useResult
$Res call({
 NamedResourceModel type
});


$NamedResourceModelCopyWith<$Res> get type;

}
/// @nodoc
class _$PokemonTypeModelCopyWithImpl<$Res>
    implements $PokemonTypeModelCopyWith<$Res> {
  _$PokemonTypeModelCopyWithImpl(this._self, this._then);

  final PokemonTypeModel _self;
  final $Res Function(PokemonTypeModel) _then;

/// Create a copy of PokemonTypeModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? type = null,}) {
  return _then(PokemonTypeModel(
type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as NamedResourceModel,
  ));
}
/// Create a copy of PokemonTypeModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$NamedResourceModelCopyWith<$Res> get type {
  
  return $NamedResourceModelCopyWith<$Res>(_self.type, (value) {
    return _then(_self.copyWith(type: value));
  });
}
}


/// Adds pattern-matching-related methods to [PokemonTypeModel].
extension PokemonTypeModelPatterns on PokemonTypeModel {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PokemonTypeModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PokemonTypeModel() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PokemonTypeModel value)  $default,){
final _that = this;
switch (_that) {
case _PokemonTypeModel():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PokemonTypeModel value)?  $default,){
final _that = this;
switch (_that) {
case _PokemonTypeModel() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( NamedResourceModel type)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PokemonTypeModel() when $default != null:
return $default(_that.type);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( NamedResourceModel type)  $default,) {final _that = this;
switch (_that) {
case _PokemonTypeModel():
return $default(_that.type);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( NamedResourceModel type)?  $default,) {final _that = this;
switch (_that) {
case _PokemonTypeModel() when $default != null:
return $default(_that.type);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PokemonTypeModel implements PokemonTypeModel {
  const _PokemonTypeModel({required this.type});
  factory _PokemonTypeModel.fromJson(Map<String, dynamic> json) => _$PokemonTypeModelFromJson(json);

@override final  NamedResourceModel type;

/// Create a copy of PokemonTypeModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PokemonTypeModelCopyWith<_PokemonTypeModel> get copyWith => __$PokemonTypeModelCopyWithImpl<_PokemonTypeModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PokemonTypeModelToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PokemonTypeModel&&(identical(other.type, type) || other.type == type));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,type);
}

@override
String toString() {
    return 'PokemonTypeModel(type: $type)';
}


}

/// @nodoc
abstract mixin class _$PokemonTypeModelCopyWith<$Res> implements $PokemonTypeModelCopyWith<$Res> {
  factory _$PokemonTypeModelCopyWith(_PokemonTypeModel value, $Res Function(_PokemonTypeModel) _then) = __$PokemonTypeModelCopyWithImpl;
@override @useResult
$Res call({
 NamedResourceModel type
});


@override $NamedResourceModelCopyWith<$Res> get type;

}
/// @nodoc
class __$PokemonTypeModelCopyWithImpl<$Res>
    implements _$PokemonTypeModelCopyWith<$Res> {
  __$PokemonTypeModelCopyWithImpl(this._self, this._then);

  final _PokemonTypeModel _self;
  final $Res Function(_PokemonTypeModel) _then;

/// Create a copy of PokemonTypeModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? type = null,}) {
  return _then(_PokemonTypeModel(
type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as NamedResourceModel,
  ));
}

/// Create a copy of PokemonTypeModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$NamedResourceModelCopyWith<$Res> get type {
  
  return $NamedResourceModelCopyWith<$Res>(_self.type, (value) {
    return _then(_self.copyWith(type: value));
  });
}
}


/// @nodoc
mixin _$PokemonStatModel {

@JsonKey(name: 'base_stat') int get baseStat; NamedResourceModel get stat;
/// Create a copy of PokemonStatModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PokemonStatModelCopyWith<PokemonStatModel> get copyWith => _$PokemonStatModelCopyWithImpl<PokemonStatModel>(this as PokemonStatModel, _$identity);

  /// Serializes this PokemonStatModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as PokemonStatModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PokemonStatModel&&(identical(other.baseStat, _this.baseStat) || other.baseStat == _this.baseStat)&&(identical(other.stat, _this.stat) || other.stat == _this.stat));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as PokemonStatModel;
  return Object.hash(runtimeType,_this.baseStat,_this.stat);
}

@override
String toString() {
  final _this = this as PokemonStatModel;
  return 'PokemonStatModel(baseStat: ${_this.baseStat}, stat: ${_this.stat})';
}


}

/// @nodoc
abstract mixin class $PokemonStatModelCopyWith<$Res>  {
  factory $PokemonStatModelCopyWith(PokemonStatModel value, $Res Function(PokemonStatModel) _then) = _$PokemonStatModelCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'base_stat') int baseStat, NamedResourceModel stat
});


$NamedResourceModelCopyWith<$Res> get stat;

}
/// @nodoc
class _$PokemonStatModelCopyWithImpl<$Res>
    implements $PokemonStatModelCopyWith<$Res> {
  _$PokemonStatModelCopyWithImpl(this._self, this._then);

  final PokemonStatModel _self;
  final $Res Function(PokemonStatModel) _then;

/// Create a copy of PokemonStatModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? baseStat = null,Object? stat = null,}) {
  return _then(PokemonStatModel(
baseStat: null == baseStat ? _self.baseStat : baseStat // ignore: cast_nullable_to_non_nullable
as int,stat: null == stat ? _self.stat : stat // ignore: cast_nullable_to_non_nullable
as NamedResourceModel,
  ));
}
/// Create a copy of PokemonStatModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$NamedResourceModelCopyWith<$Res> get stat {
  
  return $NamedResourceModelCopyWith<$Res>(_self.stat, (value) {
    return _then(_self.copyWith(stat: value));
  });
}
}


/// Adds pattern-matching-related methods to [PokemonStatModel].
extension PokemonStatModelPatterns on PokemonStatModel {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PokemonStatModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PokemonStatModel() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PokemonStatModel value)  $default,){
final _that = this;
switch (_that) {
case _PokemonStatModel():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PokemonStatModel value)?  $default,){
final _that = this;
switch (_that) {
case _PokemonStatModel() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'base_stat')  int baseStat,  NamedResourceModel stat)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PokemonStatModel() when $default != null:
return $default(_that.baseStat,_that.stat);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'base_stat')  int baseStat,  NamedResourceModel stat)  $default,) {final _that = this;
switch (_that) {
case _PokemonStatModel():
return $default(_that.baseStat,_that.stat);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'base_stat')  int baseStat,  NamedResourceModel stat)?  $default,) {final _that = this;
switch (_that) {
case _PokemonStatModel() when $default != null:
return $default(_that.baseStat,_that.stat);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PokemonStatModel implements PokemonStatModel {
  const _PokemonStatModel({@JsonKey(name: 'base_stat') required this.baseStat, required this.stat});
  factory _PokemonStatModel.fromJson(Map<String, dynamic> json) => _$PokemonStatModelFromJson(json);

@override@JsonKey(name: 'base_stat') final  int baseStat;
@override final  NamedResourceModel stat;

/// Create a copy of PokemonStatModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PokemonStatModelCopyWith<_PokemonStatModel> get copyWith => __$PokemonStatModelCopyWithImpl<_PokemonStatModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PokemonStatModelToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PokemonStatModel&&(identical(other.baseStat, baseStat) || other.baseStat == baseStat)&&(identical(other.stat, stat) || other.stat == stat));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,baseStat,stat);
}

@override
String toString() {
    return 'PokemonStatModel(baseStat: $baseStat, stat: $stat)';
}


}

/// @nodoc
abstract mixin class _$PokemonStatModelCopyWith<$Res> implements $PokemonStatModelCopyWith<$Res> {
  factory _$PokemonStatModelCopyWith(_PokemonStatModel value, $Res Function(_PokemonStatModel) _then) = __$PokemonStatModelCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'base_stat') int baseStat, NamedResourceModel stat
});


@override $NamedResourceModelCopyWith<$Res> get stat;

}
/// @nodoc
class __$PokemonStatModelCopyWithImpl<$Res>
    implements _$PokemonStatModelCopyWith<$Res> {
  __$PokemonStatModelCopyWithImpl(this._self, this._then);

  final _PokemonStatModel _self;
  final $Res Function(_PokemonStatModel) _then;

/// Create a copy of PokemonStatModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? baseStat = null,Object? stat = null,}) {
  return _then(_PokemonStatModel(
baseStat: null == baseStat ? _self.baseStat : baseStat // ignore: cast_nullable_to_non_nullable
as int,stat: null == stat ? _self.stat : stat // ignore: cast_nullable_to_non_nullable
as NamedResourceModel,
  ));
}

/// Create a copy of PokemonStatModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$NamedResourceModelCopyWith<$Res> get stat {
  
  return $NamedResourceModelCopyWith<$Res>(_self.stat, (value) {
    return _then(_self.copyWith(stat: value));
  });
}
}


/// @nodoc
mixin _$PokemonSpritesModel {

@JsonKey(name: 'front_default') String? get frontDefault; PokemonOtherSpritesModel? get other;
/// Create a copy of PokemonSpritesModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PokemonSpritesModelCopyWith<PokemonSpritesModel> get copyWith => _$PokemonSpritesModelCopyWithImpl<PokemonSpritesModel>(this as PokemonSpritesModel, _$identity);

  /// Serializes this PokemonSpritesModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as PokemonSpritesModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PokemonSpritesModel&&(identical(other.frontDefault, _this.frontDefault) || other.frontDefault == _this.frontDefault)&&(identical(other.other, _this.other) || other.other == _this.other));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as PokemonSpritesModel;
  return Object.hash(runtimeType,_this.frontDefault,_this.other);
}

@override
String toString() {
  final _this = this as PokemonSpritesModel;
  return 'PokemonSpritesModel(frontDefault: ${_this.frontDefault}, other: ${_this.other})';
}


}

/// @nodoc
abstract mixin class $PokemonSpritesModelCopyWith<$Res>  {
  factory $PokemonSpritesModelCopyWith(PokemonSpritesModel value, $Res Function(PokemonSpritesModel) _then) = _$PokemonSpritesModelCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'front_default') String? frontDefault, PokemonOtherSpritesModel? other
});


$PokemonOtherSpritesModelCopyWith<$Res>? get other;

}
/// @nodoc
class _$PokemonSpritesModelCopyWithImpl<$Res>
    implements $PokemonSpritesModelCopyWith<$Res> {
  _$PokemonSpritesModelCopyWithImpl(this._self, this._then);

  final PokemonSpritesModel _self;
  final $Res Function(PokemonSpritesModel) _then;

/// Create a copy of PokemonSpritesModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? frontDefault = freezed,Object? other = freezed,}) {
  return _then(PokemonSpritesModel(
frontDefault: freezed == frontDefault ? _self.frontDefault : frontDefault // ignore: cast_nullable_to_non_nullable
as String?,other: freezed == other ? _self.other : other // ignore: cast_nullable_to_non_nullable
as PokemonOtherSpritesModel?,
  ));
}
/// Create a copy of PokemonSpritesModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PokemonOtherSpritesModelCopyWith<$Res>? get other {
    if (_self.other == null) {
    return null;
  }

  return $PokemonOtherSpritesModelCopyWith<$Res>(_self.other!, (value) {
    return _then(_self.copyWith(other: value));
  });
}
}


/// Adds pattern-matching-related methods to [PokemonSpritesModel].
extension PokemonSpritesModelPatterns on PokemonSpritesModel {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PokemonSpritesModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PokemonSpritesModel() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PokemonSpritesModel value)  $default,){
final _that = this;
switch (_that) {
case _PokemonSpritesModel():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PokemonSpritesModel value)?  $default,){
final _that = this;
switch (_that) {
case _PokemonSpritesModel() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'front_default')  String? frontDefault,  PokemonOtherSpritesModel? other)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PokemonSpritesModel() when $default != null:
return $default(_that.frontDefault,_that.other);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'front_default')  String? frontDefault,  PokemonOtherSpritesModel? other)  $default,) {final _that = this;
switch (_that) {
case _PokemonSpritesModel():
return $default(_that.frontDefault,_that.other);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'front_default')  String? frontDefault,  PokemonOtherSpritesModel? other)?  $default,) {final _that = this;
switch (_that) {
case _PokemonSpritesModel() when $default != null:
return $default(_that.frontDefault,_that.other);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PokemonSpritesModel implements PokemonSpritesModel {
  const _PokemonSpritesModel({@JsonKey(name: 'front_default') this.frontDefault, this.other});
  factory _PokemonSpritesModel.fromJson(Map<String, dynamic> json) => _$PokemonSpritesModelFromJson(json);

@override@JsonKey(name: 'front_default') final  String? frontDefault;
@override final  PokemonOtherSpritesModel? other;

/// Create a copy of PokemonSpritesModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PokemonSpritesModelCopyWith<_PokemonSpritesModel> get copyWith => __$PokemonSpritesModelCopyWithImpl<_PokemonSpritesModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PokemonSpritesModelToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PokemonSpritesModel&&(identical(other.frontDefault, frontDefault) || other.frontDefault == frontDefault)&&(identical(other.other, this.other) || other.other == this.other));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,frontDefault,other);
}

@override
String toString() {
    return 'PokemonSpritesModel(frontDefault: $frontDefault, other: $other)';
}


}

/// @nodoc
abstract mixin class _$PokemonSpritesModelCopyWith<$Res> implements $PokemonSpritesModelCopyWith<$Res> {
  factory _$PokemonSpritesModelCopyWith(_PokemonSpritesModel value, $Res Function(_PokemonSpritesModel) _then) = __$PokemonSpritesModelCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'front_default') String? frontDefault, PokemonOtherSpritesModel? other
});


@override $PokemonOtherSpritesModelCopyWith<$Res>? get other;

}
/// @nodoc
class __$PokemonSpritesModelCopyWithImpl<$Res>
    implements _$PokemonSpritesModelCopyWith<$Res> {
  __$PokemonSpritesModelCopyWithImpl(this._self, this._then);

  final _PokemonSpritesModel _self;
  final $Res Function(_PokemonSpritesModel) _then;

/// Create a copy of PokemonSpritesModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? frontDefault = freezed,Object? other = freezed,}) {
  return _then(_PokemonSpritesModel(
frontDefault: freezed == frontDefault ? _self.frontDefault : frontDefault // ignore: cast_nullable_to_non_nullable
as String?,other: freezed == other ? _self.other : other // ignore: cast_nullable_to_non_nullable
as PokemonOtherSpritesModel?,
  ));
}

/// Create a copy of PokemonSpritesModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PokemonOtherSpritesModelCopyWith<$Res>? get other {
    if (_self.other == null) {
    return null;
  }

  return $PokemonOtherSpritesModelCopyWith<$Res>(_self.other!, (value) {
    return _then(_self.copyWith(other: value));
  });
}
}


/// @nodoc
mixin _$PokemonOtherSpritesModel {

@JsonKey(name: 'official-artwork') PokemonArtworkModel? get officialArtwork;
/// Create a copy of PokemonOtherSpritesModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PokemonOtherSpritesModelCopyWith<PokemonOtherSpritesModel> get copyWith => _$PokemonOtherSpritesModelCopyWithImpl<PokemonOtherSpritesModel>(this as PokemonOtherSpritesModel, _$identity);

  /// Serializes this PokemonOtherSpritesModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as PokemonOtherSpritesModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PokemonOtherSpritesModel&&(identical(other.officialArtwork, _this.officialArtwork) || other.officialArtwork == _this.officialArtwork));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as PokemonOtherSpritesModel;
  return Object.hash(runtimeType,_this.officialArtwork);
}

@override
String toString() {
  final _this = this as PokemonOtherSpritesModel;
  return 'PokemonOtherSpritesModel(officialArtwork: ${_this.officialArtwork})';
}


}

/// @nodoc
abstract mixin class $PokemonOtherSpritesModelCopyWith<$Res>  {
  factory $PokemonOtherSpritesModelCopyWith(PokemonOtherSpritesModel value, $Res Function(PokemonOtherSpritesModel) _then) = _$PokemonOtherSpritesModelCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'official-artwork') PokemonArtworkModel? officialArtwork
});


$PokemonArtworkModelCopyWith<$Res>? get officialArtwork;

}
/// @nodoc
class _$PokemonOtherSpritesModelCopyWithImpl<$Res>
    implements $PokemonOtherSpritesModelCopyWith<$Res> {
  _$PokemonOtherSpritesModelCopyWithImpl(this._self, this._then);

  final PokemonOtherSpritesModel _self;
  final $Res Function(PokemonOtherSpritesModel) _then;

/// Create a copy of PokemonOtherSpritesModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? officialArtwork = freezed,}) {
  return _then(PokemonOtherSpritesModel(
officialArtwork: freezed == officialArtwork ? _self.officialArtwork : officialArtwork // ignore: cast_nullable_to_non_nullable
as PokemonArtworkModel?,
  ));
}
/// Create a copy of PokemonOtherSpritesModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PokemonArtworkModelCopyWith<$Res>? get officialArtwork {
    if (_self.officialArtwork == null) {
    return null;
  }

  return $PokemonArtworkModelCopyWith<$Res>(_self.officialArtwork!, (value) {
    return _then(_self.copyWith(officialArtwork: value));
  });
}
}


/// Adds pattern-matching-related methods to [PokemonOtherSpritesModel].
extension PokemonOtherSpritesModelPatterns on PokemonOtherSpritesModel {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PokemonOtherSpritesModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PokemonOtherSpritesModel() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PokemonOtherSpritesModel value)  $default,){
final _that = this;
switch (_that) {
case _PokemonOtherSpritesModel():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PokemonOtherSpritesModel value)?  $default,){
final _that = this;
switch (_that) {
case _PokemonOtherSpritesModel() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'official-artwork')  PokemonArtworkModel? officialArtwork)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PokemonOtherSpritesModel() when $default != null:
return $default(_that.officialArtwork);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'official-artwork')  PokemonArtworkModel? officialArtwork)  $default,) {final _that = this;
switch (_that) {
case _PokemonOtherSpritesModel():
return $default(_that.officialArtwork);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'official-artwork')  PokemonArtworkModel? officialArtwork)?  $default,) {final _that = this;
switch (_that) {
case _PokemonOtherSpritesModel() when $default != null:
return $default(_that.officialArtwork);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PokemonOtherSpritesModel implements PokemonOtherSpritesModel {
  const _PokemonOtherSpritesModel({@JsonKey(name: 'official-artwork') this.officialArtwork});
  factory _PokemonOtherSpritesModel.fromJson(Map<String, dynamic> json) => _$PokemonOtherSpritesModelFromJson(json);

@override@JsonKey(name: 'official-artwork') final  PokemonArtworkModel? officialArtwork;

/// Create a copy of PokemonOtherSpritesModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PokemonOtherSpritesModelCopyWith<_PokemonOtherSpritesModel> get copyWith => __$PokemonOtherSpritesModelCopyWithImpl<_PokemonOtherSpritesModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PokemonOtherSpritesModelToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PokemonOtherSpritesModel&&(identical(other.officialArtwork, officialArtwork) || other.officialArtwork == officialArtwork));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,officialArtwork);
}

@override
String toString() {
    return 'PokemonOtherSpritesModel(officialArtwork: $officialArtwork)';
}


}

/// @nodoc
abstract mixin class _$PokemonOtherSpritesModelCopyWith<$Res> implements $PokemonOtherSpritesModelCopyWith<$Res> {
  factory _$PokemonOtherSpritesModelCopyWith(_PokemonOtherSpritesModel value, $Res Function(_PokemonOtherSpritesModel) _then) = __$PokemonOtherSpritesModelCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'official-artwork') PokemonArtworkModel? officialArtwork
});


@override $PokemonArtworkModelCopyWith<$Res>? get officialArtwork;

}
/// @nodoc
class __$PokemonOtherSpritesModelCopyWithImpl<$Res>
    implements _$PokemonOtherSpritesModelCopyWith<$Res> {
  __$PokemonOtherSpritesModelCopyWithImpl(this._self, this._then);

  final _PokemonOtherSpritesModel _self;
  final $Res Function(_PokemonOtherSpritesModel) _then;

/// Create a copy of PokemonOtherSpritesModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? officialArtwork = freezed,}) {
  return _then(_PokemonOtherSpritesModel(
officialArtwork: freezed == officialArtwork ? _self.officialArtwork : officialArtwork // ignore: cast_nullable_to_non_nullable
as PokemonArtworkModel?,
  ));
}

/// Create a copy of PokemonOtherSpritesModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PokemonArtworkModelCopyWith<$Res>? get officialArtwork {
    if (_self.officialArtwork == null) {
    return null;
  }

  return $PokemonArtworkModelCopyWith<$Res>(_self.officialArtwork!, (value) {
    return _then(_self.copyWith(officialArtwork: value));
  });
}
}


/// @nodoc
mixin _$PokemonArtworkModel {

@JsonKey(name: 'front_default') String? get frontDefault;
/// Create a copy of PokemonArtworkModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PokemonArtworkModelCopyWith<PokemonArtworkModel> get copyWith => _$PokemonArtworkModelCopyWithImpl<PokemonArtworkModel>(this as PokemonArtworkModel, _$identity);

  /// Serializes this PokemonArtworkModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as PokemonArtworkModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PokemonArtworkModel&&(identical(other.frontDefault, _this.frontDefault) || other.frontDefault == _this.frontDefault));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as PokemonArtworkModel;
  return Object.hash(runtimeType,_this.frontDefault);
}

@override
String toString() {
  final _this = this as PokemonArtworkModel;
  return 'PokemonArtworkModel(frontDefault: ${_this.frontDefault})';
}


}

/// @nodoc
abstract mixin class $PokemonArtworkModelCopyWith<$Res>  {
  factory $PokemonArtworkModelCopyWith(PokemonArtworkModel value, $Res Function(PokemonArtworkModel) _then) = _$PokemonArtworkModelCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'front_default') String? frontDefault
});




}
/// @nodoc
class _$PokemonArtworkModelCopyWithImpl<$Res>
    implements $PokemonArtworkModelCopyWith<$Res> {
  _$PokemonArtworkModelCopyWithImpl(this._self, this._then);

  final PokemonArtworkModel _self;
  final $Res Function(PokemonArtworkModel) _then;

/// Create a copy of PokemonArtworkModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? frontDefault = freezed,}) {
  return _then(PokemonArtworkModel(
frontDefault: freezed == frontDefault ? _self.frontDefault : frontDefault // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [PokemonArtworkModel].
extension PokemonArtworkModelPatterns on PokemonArtworkModel {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PokemonArtworkModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PokemonArtworkModel() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PokemonArtworkModel value)  $default,){
final _that = this;
switch (_that) {
case _PokemonArtworkModel():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PokemonArtworkModel value)?  $default,){
final _that = this;
switch (_that) {
case _PokemonArtworkModel() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'front_default')  String? frontDefault)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PokemonArtworkModel() when $default != null:
return $default(_that.frontDefault);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'front_default')  String? frontDefault)  $default,) {final _that = this;
switch (_that) {
case _PokemonArtworkModel():
return $default(_that.frontDefault);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'front_default')  String? frontDefault)?  $default,) {final _that = this;
switch (_that) {
case _PokemonArtworkModel() when $default != null:
return $default(_that.frontDefault);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PokemonArtworkModel implements PokemonArtworkModel {
  const _PokemonArtworkModel({@JsonKey(name: 'front_default') this.frontDefault});
  factory _PokemonArtworkModel.fromJson(Map<String, dynamic> json) => _$PokemonArtworkModelFromJson(json);

@override@JsonKey(name: 'front_default') final  String? frontDefault;

/// Create a copy of PokemonArtworkModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PokemonArtworkModelCopyWith<_PokemonArtworkModel> get copyWith => __$PokemonArtworkModelCopyWithImpl<_PokemonArtworkModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PokemonArtworkModelToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PokemonArtworkModel&&(identical(other.frontDefault, frontDefault) || other.frontDefault == frontDefault));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,frontDefault);
}

@override
String toString() {
    return 'PokemonArtworkModel(frontDefault: $frontDefault)';
}


}

/// @nodoc
abstract mixin class _$PokemonArtworkModelCopyWith<$Res> implements $PokemonArtworkModelCopyWith<$Res> {
  factory _$PokemonArtworkModelCopyWith(_PokemonArtworkModel value, $Res Function(_PokemonArtworkModel) _then) = __$PokemonArtworkModelCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'front_default') String? frontDefault
});




}
/// @nodoc
class __$PokemonArtworkModelCopyWithImpl<$Res>
    implements _$PokemonArtworkModelCopyWith<$Res> {
  __$PokemonArtworkModelCopyWithImpl(this._self, this._then);

  final _PokemonArtworkModel _self;
  final $Res Function(_PokemonArtworkModel) _then;

/// Create a copy of PokemonArtworkModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? frontDefault = freezed,}) {
  return _then(_PokemonArtworkModel(
frontDefault: freezed == frontDefault ? _self.frontDefault : frontDefault // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
