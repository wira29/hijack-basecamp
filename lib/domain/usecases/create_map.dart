import 'package:hijact_basecamp/domain/entities/mountainmap.dart';
import 'package:hijact_basecamp/domain/repositories/maps_repository.dart';

class CreateMap {
  final MapsRepository mapsRepository;
  CreateMap(this.mapsRepository);

  Future<void> call(MountainMap map) async {
    await mapsRepository.insertMap(map);
  }
}
