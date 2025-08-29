// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'mountainmap.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$MountainMap {

 int? get id; String get name; String get location; String? get file;
/// Create a copy of MountainMap
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MountainMapCopyWith<MountainMap> get copyWith => _$MountainMapCopyWithImpl<MountainMap>(this as MountainMap, _$identity);

  /// Serializes this MountainMap to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MountainMap&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.location, location) || other.location == location)&&(identical(other.file, file) || other.file == file));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name,location,file);

@override
String toString() {
  return 'MountainMap(id: $id, name: $name, location: $location, file: $file)';
}


}

/// @nodoc
abstract mixin class $MountainMapCopyWith<$Res>  {
  factory $MountainMapCopyWith(MountainMap value, $Res Function(MountainMap) _then) = _$MountainMapCopyWithImpl;
@useResult
$Res call({
 int? id, String name, String location, String? file
});




}
/// @nodoc
class _$MountainMapCopyWithImpl<$Res>
    implements $MountainMapCopyWith<$Res> {
  _$MountainMapCopyWithImpl(this._self, this._then);

  final MountainMap _self;
  final $Res Function(MountainMap) _then;

/// Create a copy of MountainMap
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = freezed,Object? name = null,Object? location = null,Object? file = freezed,}) {
  return _then(_self.copyWith(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int?,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,location: null == location ? _self.location : location // ignore: cast_nullable_to_non_nullable
as String,file: freezed == file ? _self.file : file // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [MountainMap].
extension MountainMapPatterns on MountainMap {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MountainMap value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MountainMap() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MountainMap value)  $default,){
final _that = this;
switch (_that) {
case _MountainMap():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MountainMap value)?  $default,){
final _that = this;
switch (_that) {
case _MountainMap() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int? id,  String name,  String location,  String? file)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MountainMap() when $default != null:
return $default(_that.id,_that.name,_that.location,_that.file);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int? id,  String name,  String location,  String? file)  $default,) {final _that = this;
switch (_that) {
case _MountainMap():
return $default(_that.id,_that.name,_that.location,_that.file);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int? id,  String name,  String location,  String? file)?  $default,) {final _that = this;
switch (_that) {
case _MountainMap() when $default != null:
return $default(_that.id,_that.name,_that.location,_that.file);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _MountainMap implements MountainMap {
   _MountainMap({this.id, required this.name, required this.location, this.file});
  factory _MountainMap.fromJson(Map<String, dynamic> json) => _$MountainMapFromJson(json);

@override final  int? id;
@override final  String name;
@override final  String location;
@override final  String? file;

/// Create a copy of MountainMap
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MountainMapCopyWith<_MountainMap> get copyWith => __$MountainMapCopyWithImpl<_MountainMap>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$MountainMapToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _MountainMap&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.location, location) || other.location == location)&&(identical(other.file, file) || other.file == file));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name,location,file);

@override
String toString() {
  return 'MountainMap(id: $id, name: $name, location: $location, file: $file)';
}


}

/// @nodoc
abstract mixin class _$MountainMapCopyWith<$Res> implements $MountainMapCopyWith<$Res> {
  factory _$MountainMapCopyWith(_MountainMap value, $Res Function(_MountainMap) _then) = __$MountainMapCopyWithImpl;
@override @useResult
$Res call({
 int? id, String name, String location, String? file
});




}
/// @nodoc
class __$MountainMapCopyWithImpl<$Res>
    implements _$MountainMapCopyWith<$Res> {
  __$MountainMapCopyWithImpl(this._self, this._then);

  final _MountainMap _self;
  final $Res Function(_MountainMap) _then;

/// Create a copy of MountainMap
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = freezed,Object? name = null,Object? location = null,Object? file = freezed,}) {
  return _then(_MountainMap(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int?,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,location: null == location ? _self.location : location // ignore: cast_nullable_to_non_nullable
as String,file: freezed == file ? _self.file : file // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
