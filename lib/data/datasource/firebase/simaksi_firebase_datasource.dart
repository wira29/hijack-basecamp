import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:hijact_basecamp/domain/entities/simaksi.dart';
import 'package:uuid/uuid.dart';

abstract class SimaksiFirebaseDatasource {
  Future<List<Simaksi>> getSimaksi();
}

class SimaksiFirebaseDatasourceImpl implements SimaksiFirebaseDatasource {
  final FirebaseFirestore _db = FirebaseFirestore.instance;
  final Uuid uuid = const Uuid();

  @override
  Future<List<Simaksi>> getSimaksi() async {
    try {
      final snapshot = await _db.collection('simaksi').get();
      return snapshot.docs.map((e) => Simaksi.fromJson(e.data())).toList();
    } catch (e) {
      rethrow;
    }
  }
}
