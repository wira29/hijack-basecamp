import 'package:freezed_annotation/freezed_annotation.dart';

part 'mountainmap.freezed.dart';
part 'mountainmap.g.dart';

@freezed
abstract class MountainMap with _$MountainMap {
  factory MountainMap({
    int? id,
    required String name,
    required String location,
    String? file,
  }) = _MountainMap;

  factory MountainMap.fromJson(Map<String, dynamic> json) =>
      _$MountainMapFromJson(json);
}
