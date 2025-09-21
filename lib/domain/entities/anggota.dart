import 'package:freezed_annotation/freezed_annotation.dart';

part 'anggota.freezed.dart';
part 'anggota.g.dart';

@freezed
abstract class Anggota with _$Anggota {
  factory Anggota({
    required String id,
    required String nama,
    required String alamat,
    required String nomorDarurat,
    required String hubungan,
  }) = _Anggota;

  factory Anggota.fromJson(Map<String, dynamic> json) =>
      _$AnggotaFromJson(json);
}
