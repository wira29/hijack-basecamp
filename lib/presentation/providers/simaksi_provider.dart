import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hijact_basecamp/data/datasource/firebase/simaksi_firebase_datasource.dart';
import 'package:hijact_basecamp/data/repositories/simaksi_repository_impl.dart';
import 'package:hijact_basecamp/domain/usecases/get_simaksi.dart';

final simaksiFirebaseDatasourceProvider = Provider<SimaksiFirebaseDatasource>((
  ref,
) {
  return SimaksiFirebaseDatasourceImpl();
});

final simaksiRepositoryProvider = Provider((ref) {
  return SimaksiRepositoryImpl(ref.read(simaksiFirebaseDatasourceProvider));
});

final getSimaksiProvider = Provider<GetSimaksi>((ref) {
  return GetSimaksi(ref.read(simaksiRepositoryProvider));
});
