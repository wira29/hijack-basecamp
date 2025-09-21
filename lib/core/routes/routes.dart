import 'package:flutter/material.dart';
import 'package:hijact_basecamp/presentation/pages/layouts/layout_screen.dart';
import 'package:hijact_basecamp/presentation/pages/settings/bluetooth_screen.dart';
import 'package:hijact_basecamp/presentation/pages/settings/esp32_monitor_screen.dart';
import 'package:hijact_basecamp/presentation/pages/settings/wifi_screen.dart';
import 'package:hijact_basecamp/presentation/pages/splash/splash_screen.dart';

Route<dynamic>? generateRoutes(RouteSettings settings) {
  switch (settings.name) {
    case SplashScreen.routeName:
      return MaterialPageRoute(builder: (_) => const SplashScreen());
    case LayoutScreen.routeName:
      return MaterialPageRoute(builder: (_) => const LayoutScreen());
    case BluetoothScreen.routeName:
      return MaterialPageRoute(builder: (_) => const BluetoothScreen());
    case WifiScreen.routeName:
      return MaterialPageRoute(builder: (_) => const WifiScreen());
    case ESP32MonitorScreen.routeName:
      return MaterialPageRoute(builder: (_) => ESP32MonitorScreen());
    default:
      return null;
  }
}
