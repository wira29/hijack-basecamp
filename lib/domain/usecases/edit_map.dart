import 'package:hijact_basecamp/domain/entities/mountainmap.dart';
import 'package:hijact_basecamp/domain/repositories/maps_repository.dart';

class EditMap {
  final MapsRepository mapsRepository;
  EditMap(this.mapsRepository);

  Future<void> call(MountainMap map) async {
    await mapsRepository.updateMap(map);
  }
}
