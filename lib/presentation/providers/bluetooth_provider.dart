import 'dart:convert';

import 'package:flutter_bluetooth_serial/flutter_bluetooth_serial.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// --- STATE CLASS ---
class BluetoothState {
  final BluetoothConnection? connection;
  final String receivedData;
  final List<BluetoothDevice> bondedDevices;
  final BluetoothDevice? selectedDevice;
  final Map<String, dynamic> hasil;

  BluetoothState({
    this.connection,
    this.receivedData = "",
    this.bondedDevices = const [],
    this.selectedDevice,
    this.hasil = const {},
  });

  BluetoothState copyWith({
    BluetoothConnection? connection,
    String? receivedData,
    List<BluetoothDevice>? bondedDevices,
    BluetoothDevice? selectedDevice,
    Map<String, dynamic>? hasil,
  }) {
    return BluetoothState(
      connection: connection ?? this.connection,
      receivedData: receivedData ?? this.receivedData,
      bondedDevices: bondedDevices ?? this.bondedDevices,
      selectedDevice: selectedDevice ?? this.selectedDevice,
      hasil: hasil ?? this.hasil,
    );
  }
}

/// --- NOTIFIER ---
class BluetoothNotifier extends StateNotifier<BluetoothState> {
  BluetoothNotifier() : super(BluetoothState()) {
    _init();
  }

  Future<void> _init() async {
    await requestPermissions();
    await getBondedDevices();

    // coba auto reconnect device terakhir
    final prefs = await SharedPreferences.getInstance();
    final lastAddress = prefs.getString("last_bluetooth_address");
    if (lastAddress != null) {
      final device = state.bondedDevices.firstWhere(
        (d) => d.address == lastAddress,
        orElse: () => null as BluetoothDevice,
      );
      try {
        await connectToDevice(device);
      } catch (e) {
        print("Auto reconnect gagal: $e");
      }
    }
  }

  Future<void> requestPermissions() async {
    await [
      Permission.bluetooth,
      Permission.bluetoothScan,
      Permission.bluetoothConnect,
    ].request();
  }

  Future<void> getBondedDevices() async {
    final devices = await FlutterBluetoothSerial.instance.getBondedDevices();
    state = state.copyWith(bondedDevices: devices);
  }

  Future<void> connectToDevice(BluetoothDevice device) async {
    try {
      final conn = await BluetoothConnection.toAddress(device.address);
      state = state.copyWith(connection: conn, selectedDevice: device);

      // simpan device terakhir
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString("last_bluetooth_address", device.address);

      conn.input!.listen((data) async {
        final str = String.fromCharCodes(data);
        try {
          await prefs.setString("data", str);
          final decoded = jsonDecode(str);
          state = state.copyWith(
            receivedData: state.receivedData + str,
            hasil: decoded,
          );
        } catch (_) {
          // kalau bukan JSON valid, simpan raw saja
          state = state.copyWith(receivedData: state.receivedData + str);
        }
      });
    } catch (e) {
      print("Tidak dapat terhubung ke perangkat: $e");
      rethrow;
    }
  }

  Future<void> disconnect() async {
    try {
      await state.connection?.close();
      state = BluetoothState(
        bondedDevices: state.bondedDevices,
        selectedDevice: null,
      );

      // hapus device terakhir kalau disconnect manual
      final prefs = await SharedPreferences.getInstance();
      await prefs.remove("last_bluetooth_address");

      print("Bluetooth disconnected");
    } catch (e) {
      print("Gagal disconnect: $e");
    }
  }
}

/// --- PROVIDER ---
final bluetoothProvider =
    StateNotifierProvider<BluetoothNotifier, BluetoothState>(
      (ref) => BluetoothNotifier(),
    );
