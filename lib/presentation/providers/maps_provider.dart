import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hijact_basecamp/data/datasource/local/maps_local_datasource.dart';
import 'package:hijact_basecamp/data/repositories/maps_repository_impl.dart';
import 'package:hijact_basecamp/domain/usecases/create_map.dart';
import 'package:hijact_basecamp/domain/usecases/delete_map.dart';
import 'package:hijact_basecamp/domain/usecases/edit_map.dart';
import 'package:hijact_basecamp/domain/usecases/get_maps.dart';

final mapsLocalDatasourceProvider = Provider<MapsLocalDatasource>((ref) {
  return MapsLocalDatasourceImpl();
});

final mapsRepositoryProvider = Provider((ref) {
  return MapsRepositoryImpl(ref.read(mapsLocalDatasourceProvider));
});

final getAllMapsProvider = Provider<GetMaps>((ref) {
  return GetMaps(ref.read(mapsRepositoryProvider));
});

final createMapProvider = Provider<CreateMap>((ref) {
  return CreateMap(ref.read(mapsRepositoryProvider));
});

final deleteMapProvider = Provider<DeleteMap>((ref) {
  return DeleteMap(ref.read(mapsRepositoryProvider));
});

final editMapProvider = Provider<EditMap>((ref) {
  return EditMap(ref.read(mapsRepositoryProvider));
});
