import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/svg.dart';
import 'package:hijact_basecamp/core/utils/extensions/extensions.dart';
import 'package:hijact_basecamp/presentation/pages/settings/bluetooth_screen.dart';
import 'package:hijact_basecamp/presentation/pages/settings/esp32_monitor_screen.dart';
import 'package:hijact_basecamp/presentation/pages/settings/setting_controller.dart';
import 'package:hijact_basecamp/presentation/pages/settings/wifi_screen.dart';
import 'package:hijact_basecamp/presentation/widgets/header.dart';

class SettingScreen extends ConsumerStatefulWidget {
  const SettingScreen({super.key});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _SettingScreenState();
}

class _SettingScreenState extends ConsumerState<SettingScreen>
    with SettingController {
  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Positioned(
          top: 0,
          right: 0,
          child: SvgPicture.asset("assets/icons/general-illustrations.svg"),
        ),
        Positioned.fill(
          child: SafeArea(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 16, vertical: 24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Header(),
                  32.height,
                  ListTile(
                    onTap:
                        () => Navigator.pushNamed(
                          context,
                          BluetoothScreen.routeName,
                        ),
                    title: Text(
                      "Koneksi Bluetooth",
                      style: context.text.titleMedium,
                    ),
                    subtitle: Text(
                      "Koneksi ke perangkat Bluetooth",
                      style: context.text.bodySmall,
                    ),
                    leading: Icon(Icons.bluetooth, size: 24),
                  ),
                  ListTile(
                    onTap:
                        () =>
                            Navigator.pushNamed(context, WifiScreen.routeName),
                    title: Text(
                      "Koneksi Wi-Fi",
                      style: context.text.titleMedium,
                    ),
                    subtitle: Text(
                      "Koneksi ke perangkat Wi-Fi untuk mengakses data",
                      style: context.text.bodySmall,
                    ),
                    leading: Icon(Icons.wifi, size: 24),
                  ),
                  ListTile(
                    onTap:
                        () => Navigator.pushNamed(
                          context,
                          ESP32MonitorScreen.routeName,
                        ),
                    title: Text(
                      "Monitor Wi-Fi",
                      style: context.text.titleMedium,
                    ),
                    subtitle: Text(
                      "Koneksi ke perangkat Wi-Fi untuk mengakses data",
                      style: context.text.bodySmall,
                    ),
                    leading: Icon(Icons.wifi, size: 24),
                  ),
                  Divider(),
                  ListTile(
                    title: Text("Bantuan", style: context.text.titleMedium),
                    subtitle: Text(
                      "Bantuan untuk menggunakan aplikasi ini",
                      style: context.text.bodySmall,
                    ),
                    leading: Icon(Icons.info_rounded, size: 24),
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}
