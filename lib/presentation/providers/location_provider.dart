import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:geolocator/geolocator.dart';

class LocationNotifier extends StateNotifier<AsyncValue<Position?>> {
  LocationNotifier() : super(const AsyncValue.data(null));

  Future<void> getCurrentPosition() async {
    print("terpanggil");
    bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      state = AsyncValue.error(
        "Location services are disabled",
        StackTrace.empty,
      );
    }

    LocationPermission permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        state = AsyncValue.error(
          "Location permissions are denied",
          StackTrace.empty,
        );
      }
    }

    try {
      Position position = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high,
      );
      state = AsyncValue.data(position);
    } on PlatformException catch (e) {
      state = AsyncValue.error(
        e.message ?? "Tidak menemukan lokasi",
        StackTrace.empty,
      );
    }
  }
}

final locationProvider =
    StateNotifierProvider<LocationNotifier, AsyncValue<Position?>>(
      (ref) => LocationNotifier(),
    );
