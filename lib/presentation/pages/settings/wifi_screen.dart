import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hijact_basecamp/presentation/providers/wifi_config_provider.dart';

class WifiScreen extends ConsumerStatefulWidget {
  static const routeName = "/wifi-config";
  const WifiScreen({super.key});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _WifiScreenState();
}

class _WifiScreenState extends ConsumerState<WifiScreen> {
  final ssidCtrl = TextEditingController();
  final passCtrl = TextEditingController();
  bool isLoading = false;

  Future<void> _sendConfig() async {
    final ssid = ssidCtrl.text.trim();
    final password = passCtrl.text.trim();

    if (ssid.isEmpty) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text("SSID tidak boleh kosong")));
      return;
    }

    setState(() => isLoading = true);

    try {
      final ok = await ref.read(
        wifiConfigProvider({"ssid": ssid, "password": password}).future,
      );

      if (ok) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("Config terkirim, ESP32 restart...")),
        );
      } else {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(const SnackBar(content: Text("Gagal mengirim config")));
      }
    } catch (e) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text("Error: $e")));
    } finally {
      setState(() => isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("WiFi Config ESP32")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: ssidCtrl,
              decoration: const InputDecoration(labelText: "WiFi SSID"),
            ),
            TextField(
              controller: passCtrl,
              decoration: const InputDecoration(labelText: "WiFi Password"),
              obscureText: true,
            ),
            const SizedBox(height: 20),
            isLoading
                ? const CircularProgressIndicator()
                : ElevatedButton(
                  onPressed: _sendConfig,
                  child: const Text("Kirim Config"),
                ),
          ],
        ),
      ),
    );
  }
}
