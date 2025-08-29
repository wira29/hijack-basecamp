import 'package:hijact_basecamp/domain/entities/mountainmap.dart';

abstract class MapsRepository {
  Future<void> insertMap(MountainMap map);
  Future<void> updateMap(MountainMap map);
  Future<void> deleteMap(MountainMap map);
  Future<List<MountainMap>> getAllMaps();
}
