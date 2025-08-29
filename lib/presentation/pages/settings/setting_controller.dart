import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hijact_basecamp/presentation/pages/settings/setting_screen.dart';
import 'package:hijact_basecamp/presentation/providers/bluetooth_provider.dart';

mixin SettingController<T extends SettingScreen> on ConsumerState<T> {
  @override
  void initState() {
    super.initState();

    Future.microtask(() {
      ref.read(bluetoothProvider.notifier).requestPermissions();
      ref.read(bluetoothProvider.notifier).getBondedDevices();
    });
  }
}
