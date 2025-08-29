import 'package:hijact_basecamp/domain/entities/mountainmap.dart';
import 'package:hijact_basecamp/domain/repositories/maps_repository.dart';

class GetMaps {
  final MapsRepository mapsRepository;
  GetMaps(this.mapsRepository);

  Future<List<MountainMap>> call() async {
    return await mapsRepository.getAllMaps();
  }
}
