import 'dart:async';

import 'package:flutter_background_service/flutter_background_service.dart';

Future<void> initializeService() async {
  final service = FlutterBackgroundService();

  await service.configure(
    androidConfiguration: AndroidConfiguration(
      onStart: onStart,
      autoStart: true,
      isForegroundMode: true,
    ),
    iosConfiguration: IosConfiguration(),
  );
}

/// Fungsi yang dijalankan di background
@pragma('vm:entry-point')
void onStart(ServiceInstance service) {
  if (service is AndroidServiceInstance) {
    // WAJIB: supaya tidak crash
    service.setAsForegroundService();

    service.setForegroundNotificationInfo(
      title: "Hijact Basecamp",
      content: "Service berjalan di background",
    );
  }

  // contoh: timer background
  Timer.periodic(const Duration(seconds: 5), (timer) async {
    print("Service masih jalan: ${DateTime.now()}");

    // kirim pesan ke UI (optional)
    service.invoke("update", {"time": DateTime.now().toIso8601String()});
  });
}
