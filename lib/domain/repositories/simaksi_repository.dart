import 'package:hijact_basecamp/domain/entities/simaksi.dart';

abstract class SimaksiRepository {
  Future<List<Simaksi>> getSimaksi();
}
