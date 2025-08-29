import 'package:flutter/material.dart';
import 'package:flutter_bluetooth_serial/flutter_bluetooth_serial.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/svg.dart';
import 'package:hijact_basecamp/core/theme/color_pallete.dart';
import 'package:hijact_basecamp/core/utils/extensions/extensions.dart';
import 'package:hijact_basecamp/presentation/pages/settings/bluetooth_controller.dart';
import 'package:hijact_basecamp/presentation/providers/bluetooth_provider.dart';

class BluetoothScreen extends ConsumerStatefulWidget {
  static const String routeName = '/bluetooth-screen';
  const BluetoothScreen({super.key});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() =>
      _BluetoothScreenState();
}

class _BluetoothScreenState extends ConsumerState<BluetoothScreen>
    with BluetoothController {
  @override
  Widget build(BuildContext context) {
    final bluetooth = ref.watch(bluetoothProvider);
    final bluetoothNotifier = ref.read(bluetoothProvider.notifier);

    return Scaffold(
      body: SafeArea(
        child: Stack(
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
                      Text(
                        "Koneksi Bluetooth",
                        style: context.text.titleMedium,
                      ),
                      16.height,
                      Text(
                        "Perangkat Terhubung",
                        style: context.text.titleSmall,
                      ),
                      16.height,
                      if (bluetooth.selectedDevice != null)
                        BluetoothItem(
                          isSelected: true,
                          device: bluetooth.selectedDevice!,
                          onTap: () {
                            bluetoothNotifier.disconnect();
                          },
                        ),
                      16.height,
                      Text(
                        "Perangkat Tersedia",
                        style: context.text.titleSmall,
                      ),
                      16.height,
                      Expanded(
                        child: ListView(
                          children: [
                            if (bluetooth.bondedDevices.isEmpty) ...[
                              Text("Tidak ada perangkat tersedia"),
                            ],

                            ...bluetooth.bondedDevices.map((device) {
                              if (device == selectedDevice) return SizedBox();

                              return BluetoothItem(
                                device: device,
                                isSelected: false,
                                onTap: () {
                                  bluetoothNotifier.connectToDevice(device);
                                },
                              );
                            }),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class BluetoothItem extends StatelessWidget {
  const BluetoothItem({
    super.key,
    required this.isSelected,
    required this.device,
    this.onTap,
  });

  final bool isSelected;
  final BluetoothDevice device;
  final Function()? onTap;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color:
            isSelected
                ? ColorPallete.primary.withAlpha(100)
                : Colors.white.withAlpha(25),
        borderRadius: BorderRadius.circular(16),
      ),
      child: ListTile(
        leading: Icon(Icons.bluetooth, size: 24),
        title: Text(device.name ?? "-"),
        subtitle: isSelected ? Text("Terhubung") : null,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        onTap: onTap,
      ),
    );
  }
}
