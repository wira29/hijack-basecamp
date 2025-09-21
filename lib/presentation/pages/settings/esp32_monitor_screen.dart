import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hijact_basecamp/presentation/providers/websocket_provider.dart';

class ESP32MonitorScreen extends ConsumerWidget {
  static const routeName = "/esp32-monitor";

  const ESP32MonitorScreen({super.key});
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final ws = ref.watch(webSocketProvider);

    return Scaffold(
      appBar: AppBar(title: const Text("ESP32 Monitor")),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text("Latitude: ${ws.latestData['lat']}"),
          Text("Longitude: ${ws.latestData['lon']}"),
          Text("Temp Lingkungan: ${ws.latestData['temp_lingkungan']}°C"),
          Text("Temp Tubuh: ${ws.latestData['temp_tubuh']}°C"),
          Text("Emergency: ${ws.latestData['emergency']}"),
          Text("NIK: ${ws.latestData['nik']}"),
          Text(
            "User: ${ws.latestData['age']} tahun, ${ws.latestData['gender']}, Hijab: ${ws.latestData['hijab']}",
          ),
          const SizedBox(height: 20),
          ElevatedButton(
            onPressed: () {
              // ws.updateUser(age: 22, gender: "male", hijab: false);
            },
            child: const Text("Update User"),
          ),
        ],
      ),
    );
  }
}
