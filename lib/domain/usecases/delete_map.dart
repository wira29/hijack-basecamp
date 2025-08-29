import 'package:hijact_basecamp/domain/entities/mountainmap.dart';
import 'package:hijact_basecamp/domain/repositories/maps_repository.dart';

class DeleteMap {
  final MapsRepository mapsRepository;
  DeleteMap(this.mapsRepository);

  Future<void> call(MountainMap map) async {
    await mapsRepository.deleteMap(map);
  }
}
