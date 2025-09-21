import 'package:hijact_basecamp/domain/entities/simaksi.dart';
import 'package:hijact_basecamp/domain/repositories/simaksi_repository.dart';

class GetSimaksi {
  final SimaksiRepository simaksiRepository;
  GetSimaksi(this.simaksiRepository);

  Future<List<Simaksi>> call() async {
    return await simaksiRepository.getSimaksi();
  }
}
