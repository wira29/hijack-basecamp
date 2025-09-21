import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hijact_basecamp/domain/entities/simaksi.dart';
import 'package:hijact_basecamp/domain/usecases/get_simaksi.dart';
import 'package:hijact_basecamp/presentation/providers/simaksi_provider.dart';

class SimaksiNotifier extends StateNotifier<AsyncValue<List<Simaksi>?>> {
  GetSimaksi getSimaksiProvider;

  SimaksiNotifier(this.getSimaksiProvider) : super(const AsyncValue.data(null));

  Future<void> getAllSimaksi() async {
    state = AsyncValue.loading();
    try {
      List<Simaksi> simaksi = await getSimaksiProvider();
      state = AsyncValue.data(simaksi);
    } catch (e) {
      state = AsyncValue.error(e.toString(), StackTrace.empty);
      rethrow;
    }
  }
}

final simaksiNotifierProvider =
    StateNotifierProvider<SimaksiNotifier, AsyncValue<List<Simaksi>?>>(
      (ref) => SimaksiNotifier(ref.read(getSimaksiProvider)),
    );
