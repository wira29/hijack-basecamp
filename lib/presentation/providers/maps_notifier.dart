import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hijact_basecamp/domain/entities/mountainmap.dart';
import 'package:hijact_basecamp/domain/usecases/create_map.dart';
import 'package:hijact_basecamp/domain/usecases/delete_map.dart';
import 'package:hijact_basecamp/domain/usecases/edit_map.dart';
import 'package:hijact_basecamp/domain/usecases/get_maps.dart';
import 'package:hijact_basecamp/presentation/providers/maps_provider.dart';

class MapsNotifier extends StateNotifier<AsyncValue<List<MountainMap>?>> {
  GetMaps getMapsProvider;

  MapsNotifier(this.getMapsProvider) : super(const AsyncValue.data(null));

  Future<void> getAllMaps() async {
    state = AsyncValue.loading();
    try {
      List<MountainMap> maps = await getMapsProvider();
      state = AsyncValue.data(maps);
    } catch (e) {
      state = AsyncValue.error(e.toString(), StackTrace.empty);
      rethrow;
    }
  }
}

class CreateMapNotifier extends StateNotifier<AsyncValue<bool?>> {
  CreateMap createMapProvider;
  CreateMapNotifier(this.createMapProvider) : super(AsyncValue.data(null));

  Future<void> create(MountainMap map) async {
    state = AsyncValue.loading();
    try {
      await createMapProvider(map);
      state = AsyncValue.data(true);
    } catch (e) {
      state = AsyncValue.error("Gagal menambahkan peta", StackTrace.empty);
      rethrow;
    }
  }
}

class DeleteMapNotifier extends StateNotifier<AsyncValue<bool?>> {
  DeleteMap deleteMapProvider;
  DeleteMapNotifier(this.deleteMapProvider) : super(AsyncValue.data(null));

  Future<void> delete(MountainMap map) async {
    state = AsyncValue.loading();
    try {
      await deleteMapProvider(map);
      state = AsyncValue.data(true);
    } catch (e) {
      state = AsyncValue.error(e.toString(), StackTrace.empty);
      rethrow;
    }
  }
}

class EditMapNotifier extends StateNotifier<AsyncValue<bool?>> {
  EditMap editMapProvider;
  EditMapNotifier(this.editMapProvider) : super(AsyncValue.data(null));

  Future<void> call(MountainMap map) async {
    state = AsyncValue.loading();
    try {
      await editMapProvider(map);
      state = AsyncValue.data(true);
    } catch (e) {
      state = AsyncValue.error(e.toString(), StackTrace.empty);
      rethrow;
    }
  }
}

final mapsNotifierProvider =
    StateNotifierProvider<MapsNotifier, AsyncValue<List<MountainMap>?>>(
      (ref) => MapsNotifier(ref.read(getAllMapsProvider)),
    );

final createMapNotifierProvider =
    StateNotifierProvider<CreateMapNotifier, AsyncValue<bool?>>(
      (ref) => CreateMapNotifier(ref.read(createMapProvider)),
    );

final deleteMapNotifierProvider =
    StateNotifierProvider<DeleteMapNotifier, AsyncValue<bool?>>(
      (ref) => DeleteMapNotifier(ref.read(deleteMapProvider)),
    );

final editMapNotifierProvider =
    StateNotifierProvider<EditMapNotifier, AsyncValue<bool?>>(
      (ref) => EditMapNotifier(ref.read(editMapProvider)),
    );
