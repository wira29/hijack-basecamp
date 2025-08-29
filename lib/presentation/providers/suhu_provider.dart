import 'package:flutter_riverpod/flutter_riverpod.dart';

final suhuStreamProvider = StreamProvider<double>((ref) {
  // Contoh stream dummy
  return Stream.periodic(Duration(seconds: 1), (count) {
    return 30 + (count % 3).toDouble(); // 34, 35, 36...
  });
});
