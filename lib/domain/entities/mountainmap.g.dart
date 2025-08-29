// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'mountainmap.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_MountainMap _$MountainMapFromJson(Map<String, dynamic> json) => _MountainMap(
  id: (json['id'] as num?)?.toInt(),
  name: json['name'] as String,
  location: json['location'] as String,
  file: json['file'] as String?,
);

Map<String, dynamic> _$MountainMapToJson(_MountainMap instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'location': instance.location,
      'file': instance.file,
    };
