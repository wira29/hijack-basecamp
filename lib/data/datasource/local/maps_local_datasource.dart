import 'package:hijact_basecamp/core/exception/server_exception.dart';
import 'package:hijact_basecamp/core/helper/database_helper.dart';
import 'package:hijact_basecamp/domain/entities/mountainmap.dart';

abstract class MapsLocalDatasource {
  Future<void> insertMap(MountainMap map);
  Future<void> updateMap(MountainMap map);
  Future<void> deleteMap(MountainMap map);
  Future<List<MountainMap>> getAllMaps();
}

class MapsLocalDatasourceImpl implements MapsLocalDatasource {
  MapsLocalDatasourceImpl();

  @override
  Future<void> insertMap(MountainMap map) async {
    try {
      final database = await DatabaseHelper.instance.database;
      await database.insert('maps', map.toJson());
    } catch (e) {
      throw ServerException(e.toString());
    }
  }

  @override
  Future<void> updateMap(MountainMap map) async {
    try {
      final database = await DatabaseHelper.instance.database;
      await database.update(
        'maps',
        map.toJson(),
        where: 'id = ?',
        whereArgs: [map.id],
      );
    } catch (e) {
      throw ServerException(e.toString());
    }
  }

  @override
  Future<void> deleteMap(MountainMap map) async {
    try {
      final database = await DatabaseHelper.instance.database;
      await database.delete('maps', where: 'id = ?', whereArgs: [map.id]);
    } catch (e) {
      throw ServerException(e.toString());
    }
  }

  @override
  Future<List<MountainMap>> getAllMaps() async {
    try {
      final database = await DatabaseHelper.instance.database;
      final maps = await database.query('maps');
      return maps.map((e) => MountainMap.fromJson(e)).toList();
    } catch (e) {
      throw ServerException(e.toString());
    }
  }
}
