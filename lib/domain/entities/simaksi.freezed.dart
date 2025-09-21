// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'simaksi.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$Simaksi {

 String get id; String get nama; String get namaKetua; String get tanggal; String get alamat; String get nomorDarurat; String get hubungan; List<Anggota> get anggota;
/// Create a copy of Simaksi
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SimaksiCopyWith<Simaksi> get copyWith => _$SimaksiCopyWithImpl<Simaksi>(this as Simaksi, _$identity);

  /// Serializes this Simaksi to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Simaksi&&(identical(other.id, id) || other.id == id)&&(identical(other.nama, nama) || other.nama == nama)&&(identical(other.namaKetua, namaKetua) || other.namaKetua == namaKetua)&&(identical(other.tanggal, tanggal) || other.tanggal == tanggal)&&(identical(other.alamat, alamat) || other.alamat == alamat)&&(identical(other.nomorDarurat, nomorDarurat) || other.nomorDarurat == nomorDarurat)&&(identical(other.hubungan, hubungan) || other.hubungan == hubungan)&&const DeepCollectionEquality().equals(other.anggota, anggota));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,nama,namaKetua,tanggal,alamat,nomorDarurat,hubungan,const DeepCollectionEquality().hash(anggota));

@override
String toString() {
  return 'Simaksi(id: $id, nama: $nama, namaKetua: $namaKetua, tanggal: $tanggal, alamat: $alamat, nomorDarurat: $nomorDarurat, hubungan: $hubungan, anggota: $anggota)';
}


}

/// @nodoc
abstract mixin class $SimaksiCopyWith<$Res>  {
  factory $SimaksiCopyWith(Simaksi value, $Res Function(Simaksi) _then) = _$SimaksiCopyWithImpl;
@useResult
$Res call({
 String id, String nama, String namaKetua, String tanggal, String alamat, String nomorDarurat, String hubungan, List<Anggota> anggota
});




}
/// @nodoc
class _$SimaksiCopyWithImpl<$Res>
    implements $SimaksiCopyWith<$Res> {
  _$SimaksiCopyWithImpl(this._self, this._then);

  final Simaksi _self;
  final $Res Function(Simaksi) _then;

/// Create a copy of Simaksi
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? nama = null,Object? namaKetua = null,Object? tanggal = null,Object? alamat = null,Object? nomorDarurat = null,Object? hubungan = null,Object? anggota = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,nama: null == nama ? _self.nama : nama // ignore: cast_nullable_to_non_nullable
as String,namaKetua: null == namaKetua ? _self.namaKetua : namaKetua // ignore: cast_nullable_to_non_nullable
as String,tanggal: null == tanggal ? _self.tanggal : tanggal // ignore: cast_nullable_to_non_nullable
as String,alamat: null == alamat ? _self.alamat : alamat // ignore: cast_nullable_to_non_nullable
as String,nomorDarurat: null == nomorDarurat ? _self.nomorDarurat : nomorDarurat // ignore: cast_nullable_to_non_nullable
as String,hubungan: null == hubungan ? _self.hubungan : hubungan // ignore: cast_nullable_to_non_nullable
as String,anggota: null == anggota ? _self.anggota : anggota // ignore: cast_nullable_to_non_nullable
as List<Anggota>,
  ));
}

}


/// Adds pattern-matching-related methods to [Simaksi].
extension SimaksiPatterns on Simaksi {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Simaksi value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Simaksi() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Simaksi value)  $default,){
final _that = this;
switch (_that) {
case _Simaksi():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Simaksi value)?  $default,){
final _that = this;
switch (_that) {
case _Simaksi() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String nama,  String namaKetua,  String tanggal,  String alamat,  String nomorDarurat,  String hubungan,  List<Anggota> anggota)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Simaksi() when $default != null:
return $default(_that.id,_that.nama,_that.namaKetua,_that.tanggal,_that.alamat,_that.nomorDarurat,_that.hubungan,_that.anggota);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String nama,  String namaKetua,  String tanggal,  String alamat,  String nomorDarurat,  String hubungan,  List<Anggota> anggota)  $default,) {final _that = this;
switch (_that) {
case _Simaksi():
return $default(_that.id,_that.nama,_that.namaKetua,_that.tanggal,_that.alamat,_that.nomorDarurat,_that.hubungan,_that.anggota);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String nama,  String namaKetua,  String tanggal,  String alamat,  String nomorDarurat,  String hubungan,  List<Anggota> anggota)?  $default,) {final _that = this;
switch (_that) {
case _Simaksi() when $default != null:
return $default(_that.id,_that.nama,_that.namaKetua,_that.tanggal,_that.alamat,_that.nomorDarurat,_that.hubungan,_that.anggota);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Simaksi implements Simaksi {
   _Simaksi({required this.id, required this.nama, required this.namaKetua, required this.tanggal, required this.alamat, required this.nomorDarurat, required this.hubungan, required final  List<Anggota> anggota}): _anggota = anggota;
  factory _Simaksi.fromJson(Map<String, dynamic> json) => _$SimaksiFromJson(json);

@override final  String id;
@override final  String nama;
@override final  String namaKetua;
@override final  String tanggal;
@override final  String alamat;
@override final  String nomorDarurat;
@override final  String hubungan;
 final  List<Anggota> _anggota;
@override List<Anggota> get anggota {
  if (_anggota is EqualUnmodifiableListView) return _anggota;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_anggota);
}


/// Create a copy of Simaksi
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SimaksiCopyWith<_Simaksi> get copyWith => __$SimaksiCopyWithImpl<_Simaksi>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SimaksiToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Simaksi&&(identical(other.id, id) || other.id == id)&&(identical(other.nama, nama) || other.nama == nama)&&(identical(other.namaKetua, namaKetua) || other.namaKetua == namaKetua)&&(identical(other.tanggal, tanggal) || other.tanggal == tanggal)&&(identical(other.alamat, alamat) || other.alamat == alamat)&&(identical(other.nomorDarurat, nomorDarurat) || other.nomorDarurat == nomorDarurat)&&(identical(other.hubungan, hubungan) || other.hubungan == hubungan)&&const DeepCollectionEquality().equals(other._anggota, _anggota));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,nama,namaKetua,tanggal,alamat,nomorDarurat,hubungan,const DeepCollectionEquality().hash(_anggota));

@override
String toString() {
  return 'Simaksi(id: $id, nama: $nama, namaKetua: $namaKetua, tanggal: $tanggal, alamat: $alamat, nomorDarurat: $nomorDarurat, hubungan: $hubungan, anggota: $anggota)';
}


}

/// @nodoc
abstract mixin class _$SimaksiCopyWith<$Res> implements $SimaksiCopyWith<$Res> {
  factory _$SimaksiCopyWith(_Simaksi value, $Res Function(_Simaksi) _then) = __$SimaksiCopyWithImpl;
@override @useResult
$Res call({
 String id, String nama, String namaKetua, String tanggal, String alamat, String nomorDarurat, String hubungan, List<Anggota> anggota
});




}
/// @nodoc
class __$SimaksiCopyWithImpl<$Res>
    implements _$SimaksiCopyWith<$Res> {
  __$SimaksiCopyWithImpl(this._self, this._then);

  final _Simaksi _self;
  final $Res Function(_Simaksi) _then;

/// Create a copy of Simaksi
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? nama = null,Object? namaKetua = null,Object? tanggal = null,Object? alamat = null,Object? nomorDarurat = null,Object? hubungan = null,Object? anggota = null,}) {
  return _then(_Simaksi(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,nama: null == nama ? _self.nama : nama // ignore: cast_nullable_to_non_nullable
as String,namaKetua: null == namaKetua ? _self.namaKetua : namaKetua // ignore: cast_nullable_to_non_nullable
as String,tanggal: null == tanggal ? _self.tanggal : tanggal // ignore: cast_nullable_to_non_nullable
as String,alamat: null == alamat ? _self.alamat : alamat // ignore: cast_nullable_to_non_nullable
as String,nomorDarurat: null == nomorDarurat ? _self.nomorDarurat : nomorDarurat // ignore: cast_nullable_to_non_nullable
as String,hubungan: null == hubungan ? _self.hubungan : hubungan // ignore: cast_nullable_to_non_nullable
as String,anggota: null == anggota ? _self._anggota : anggota // ignore: cast_nullable_to_non_nullable
as List<Anggota>,
  ));
}


}

// dart format on
