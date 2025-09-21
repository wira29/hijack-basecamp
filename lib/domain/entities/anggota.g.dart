// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'anggota.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Anggota _$AnggotaFromJson(Map<String, dynamic> json) => _Anggota(
  id: json['id'] as String,
  nama: json['nama'] as String,
  alamat: json['alamat'] as String,
  nomorDarurat: json['nomorDarurat'] as String,
  hubungan: json['hubungan'] as String,
);

Map<String, dynamic> _$AnggotaToJson(_Anggota instance) => <String, dynamic>{
  'id': instance.id,
  'nama': instance.nama,
  'alamat': instance.alamat,
  'nomorDarurat': instance.nomorDarurat,
  'hubungan': instance.hubungan,
};
