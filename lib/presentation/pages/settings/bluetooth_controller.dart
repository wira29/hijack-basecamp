import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_bluetooth_serial/flutter_bluetooth_serial.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hijact_basecamp/presentation/pages/settings/bluetooth_screen.dart';
import 'package:permission_handler/permission_handler.dart';

mixin BluetoothController<T extends BluetoothScreen> on ConsumerState<T> {
  BluetoothConnection? connection;
  String receivedData = "";
  List<BluetoothDevice> bondedDevices = [];
  BluetoothDevice? selectedDevice;
  Map<String, dynamic> hasil = {};

  @override
  void initState() {
    super.initState();
    requestPermissions();
    getBondedDevices();
  }

  Future<void> requestPermissions() async {
    await [
      Permission.bluetooth,
      Permission.bluetoothScan,
      Permission.bluetoothConnect,
    ].request();
  }

  // Ambil semua perangkat yang sudah dipasangkan
  void getBondedDevices() async {
    print("Getting bonded devices...");
    List<BluetoothDevice> devices =
        await FlutterBluetoothSerial.instance.getBondedDevices();
    print("Devices bonded: $devices");
    setState(() {
      bondedDevices = devices;
    });
  }

  void connectToDevice(BluetoothDevice device) async {
    setState(() {
      selectedDevice = null;
    });
    try {
      await BluetoothConnection.toAddress(device.address).then((connection) {
        print('Connected to the device');
        setState(() {
          connection = connection;
          selectedDevice = device;
        });

        connection.input!.listen((data) {
          // print("Data dari ESP32: ${String.fromCharCodes(data)}");

          setState(() {
            receivedData += String.fromCharCodes(data);
            hasil = jsonDecode(String.fromCharCodes(data));
          });
        });
      });
    } catch (e) {
      print('Cannot connect, exception occurred');
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Tidak dapat terhubung ke perangkat")),
      );
    }
  }
}
