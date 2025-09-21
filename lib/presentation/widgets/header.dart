import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/svg.dart';
import 'package:hijact_basecamp/core/theme/color_pallete.dart';
import 'package:hijact_basecamp/core/utils/extensions/extensions.dart';
import 'package:hijact_basecamp/presentation/providers/bluetooth_provider.dart';
import 'package:hijact_basecamp/presentation/providers/websocket_provider.dart';

class Header extends ConsumerWidget {
  const Header({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final btConnection = ref.watch(bluetoothProvider);
    final ws = ref.watch(webSocketProvider);

    print("hasil: ${btConnection.hasil}");

    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            SvgPicture.asset("assets/icons/bi_cloud-sun-fill.svg"),
            16.width,
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  // "${btConnection.hasil["temp_lingkungan"]}°C",
                  "${ws.latestData["temp_lingkungan"]}°C",
                  style: context.text.titleMedium,
                ),
                Text("Cuaca hari ini", style: context.text.bodySmall),
              ],
            ),
          ],
        ),
        Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            if (btConnection.selectedDevice != null)
              Text("Terhubung", style: context.text.labelMedium),
            if (btConnection.selectedDevice == null)
              Text("Tidak Terhubung", style: context.text.labelMedium),
            8.width,
            // SvgPicture.asset("assets/icons/Vector.svg"),
            Icon(
              btConnection.selectedDevice != null
                  ? Icons.bluetooth_connected
                  : Icons.bluetooth_disabled,
              size: 24,
              color:
                  btConnection.selectedDevice != null
                      ? ColorPallete.primary
                      : Colors.grey,
            ),
          ],
        ),
      ],
    );
  }
}
