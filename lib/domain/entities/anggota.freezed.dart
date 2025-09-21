// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'anggota.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$Anggota {

 String get id; String get nama; String get alamat; String get nomorDarurat; String get hubungan;
/// Create a copy of Anggota
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AnggotaCopyWith<Anggota> get copyWith => _$AnggotaCopyWithImpl<Anggota>(this as Anggota, _$identity);

  /// Serializes this Anggota to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Anggota&&(identical(other.id, id) || other.id == id)&&(identical(other.nama, nama) || other.nama == nama)&&(identical(other.alamat, alamat) || other.alamat == alamat)&&(identical(other.nomorDarurat, nomorDarurat) || other.nomorDarurat == nomorDarurat)&&(identical(other.hubungan, hubungan) || other.hubungan == hubungan));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,nama,alamat,nomorDarurat,hubungan);

@override
String toString() {
  return 'Anggota(id: $id, nama: $nama, alamat: $alamat, nomorDarurat: $nomorDarurat, hubungan: $hubungan)';
}


}

/// @nodoc
abstract mixin class $AnggotaCopyWith<$Res>  {
  factory $AnggotaCopyWith(Anggota value, $Res Function(Anggota) _then) = _$AnggotaCopyWithImpl;
@useResult
$Res call({
 String id, String nama, String alamat, String nomorDarurat, String hubungan
});




}
/// @nodoc
class _$AnggotaCopyWithImpl<$Res>
    implements $AnggotaCopyWith<$Res> {
  _$AnggotaCopyWithImpl(this._self, this._then);

  final Anggota _self;
  final $Res Function(Anggota) _then;

/// Create a copy of Anggota
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? nama = null,Object? alamat = null,Object? nomorDarurat = null,Object? hubungan = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,nama: null == nama ? _self.nama : nama // ignore: cast_nullable_to_non_nullable
as String,alamat: null == alamat ? _self.alamat : alamat // ignore: cast_nullable_to_non_nullable
as String,nomorDarurat: null == nomorDarurat ? _self.nomorDarurat : nomorDarurat // ignore: cast_nullable_to_non_nullable
as String,hubungan: null == hubungan ? _self.hubungan : hubungan // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [Anggota].
extension AnggotaPatterns on Anggota {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Anggota value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Anggota() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Anggota value)  $default,){
final _that = this;
switch (_that) {
case _Anggota():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Anggota value)?  $default,){
final _that = this;
switch (_that) {
case _Anggota() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String nama,  String alamat,  String nomorDarurat,  String hubungan)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Anggota() when $default != null:
return $default(_that.id,_that.nama,_that.alamat,_that.nomorDarurat,_that.hubungan);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String nama,  String alamat,  String nomorDarurat,  String hubungan)  $default,) {final _that = this;
switch (_that) {
case _Anggota():
return $default(_that.id,_that.nama,_that.alamat,_that.nomorDarurat,_that.hubungan);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String nama,  String alamat,  String nomorDarurat,  String hubungan)?  $default,) {final _that = this;
switch (_that) {
case _Anggota() when $default != null:
return $default(_that.id,_that.nama,_that.alamat,_that.nomorDarurat,_that.hubungan);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Anggota implements Anggota {
   _Anggota({required this.id, required this.nama, required this.alamat, required this.nomorDarurat, required this.hubungan});
  factory _Anggota.fromJson(Map<String, dynamic> json) => _$AnggotaFromJson(json);

@override final  String id;
@override final  String nama;
@override final  String alamat;
@override final  String nomorDarurat;
@override final  String hubungan;

/// Create a copy of Anggota
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AnggotaCopyWith<_Anggota> get copyWith => __$AnggotaCopyWithImpl<_Anggota>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AnggotaToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Anggota&&(identical(other.id, id) || other.id == id)&&(identical(other.nama, nama) || other.nama == nama)&&(identical(other.alamat, alamat) || other.alamat == alamat)&&(identical(other.nomorDarurat, nomorDarurat) || other.nomorDarurat == nomorDarurat)&&(identical(other.hubungan, hubungan) || other.hubungan == hubungan));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,nama,alamat,nomorDarurat,hubungan);

@override
String toString() {
  return 'Anggota(id: $id, nama: $nama, alamat: $alamat, nomorDarurat: $nomorDarurat, hubungan: $hubungan)';
}


}

/// @nodoc
abstract mixin class _$AnggotaCopyWith<$Res> implements $AnggotaCopyWith<$Res> {
  factory _$AnggotaCopyWith(_Anggota value, $Res Function(_Anggota) _then) = __$AnggotaCopyWithImpl;
@override @useResult
$Res call({
 String id, String nama, String alamat, String nomorDarurat, String hubungan
});




}
/// @nodoc
class __$AnggotaCopyWithImpl<$Res>
    implements _$AnggotaCopyWith<$Res> {
  __$AnggotaCopyWithImpl(this._self, this._then);

  final _Anggota _self;
  final $Res Function(_Anggota) _then;

/// Create a copy of Anggota
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? nama = null,Object? alamat = null,Object? nomorDarurat = null,Object? hubungan = null,}) {
  return _then(_Anggota(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,nama: null == nama ? _self.nama : nama // ignore: cast_nullable_to_non_nullable
as String,alamat: null == alamat ? _self.alamat : alamat // ignore: cast_nullable_to_non_nullable
as String,nomorDarurat: null == nomorDarurat ? _self.nomorDarurat : nomorDarurat // ignore: cast_nullable_to_non_nullable
as String,hubungan: null == hubungan ? _self.hubungan : hubungan // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
