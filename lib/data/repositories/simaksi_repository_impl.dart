import 'package:hijact_basecamp/data/datasource/firebase/simaksi_firebase_datasource.dart';
import 'package:hijact_basecamp/domain/entities/simaksi.dart';
import 'package:hijact_basecamp/domain/repositories/simaksi_repository.dart';

class SimaksiRepositoryImpl implements SimaksiRepository {
  final SimaksiFirebaseDatasource _firebaseDatasource;

  SimaksiRepositoryImpl(this._firebaseDatasource);

  @override
  Future<List<Simaksi>> getSimaksi() async {
    return _firebaseDatasource.getSimaksi();
  }
}
