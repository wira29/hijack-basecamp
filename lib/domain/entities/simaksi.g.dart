// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'simaksi.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Simaksi _$SimaksiFromJson(Map<String, dynamic> json) => _Simaksi(
  id: json['id'] as String,
  nama: json['nama'] as String,
  namaKetua: json['namaKetua'] as String,
  tanggal: json['tanggal'] as String,
  alamat: json['alamat'] as String,
  nomorDarurat: json['nomorDarurat'] as String,
  hubungan: json['hubungan'] as String,
  anggota:
      (json['anggota'] as List<dynamic>)
          .map((e) => Anggota.fromJson(e as Map<String, dynamic>))
          .toList(),
);

Map<String, dynamic> _$SimaksiToJson(_Simaksi instance) => <String, dynamic>{
  'id': instance.id,
  'nama': instance.nama,
  'namaKetua': instance.namaKetua,
  'tanggal': instance.tanggal,
  'alamat': instance.alamat,
  'nomorDarurat': instance.nomorDarurat,
  'hubungan': instance.hubungan,
  'anggota': instance.anggota,
};
