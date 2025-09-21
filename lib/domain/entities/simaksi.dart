import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:hijact_basecamp/domain/entities/anggota.dart';

part 'simaksi.freezed.dart';
part 'simaksi.g.dart';

@freezed
abstract class Simaksi with _$Simaksi {
  factory Simaksi({
    required String id,
    required String nama,
    required String namaKetua,
    required String tanggal,
    required String alamat,
    required String nomorDarurat,
    required String hubungan,
    required List<Anggota> anggota,
  }) = _Simaksi;

  factory Simaksi.fromJson(Map<String, dynamic> json) =>
      _$SimaksiFromJson(json);
}
