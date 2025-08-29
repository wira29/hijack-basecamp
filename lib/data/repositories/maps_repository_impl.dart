import 'package:hijact_basecamp/data/datasource/local/maps_local_datasource.dart';
import 'package:hijact_basecamp/domain/entities/mountainmap.dart';
import 'package:hijact_basecamp/domain/repositories/maps_repository.dart';

class MapsRepositoryImpl implements MapsRepository {
  final MapsLocalDatasource _mapsLocalDatasource;

  MapsRepositoryImpl(this._mapsLocalDatasource);

  @override
  Future<void> insertMap(MountainMap map) async {
    await _mapsLocalDatasource.insertMap(map);
  }

  @override
  Future<void> updateMap(MountainMap map) async {
    await _mapsLocalDatasource.updateMap(map);
  }

  @override
  Future<void> deleteMap(MountainMap map) async {
    await _mapsLocalDatasource.deleteMap(map);
  }

  @override
  Future<List<MountainMap>> getAllMaps() async {
    return await _mapsLocalDatasource.getAllMaps();
  }
}
