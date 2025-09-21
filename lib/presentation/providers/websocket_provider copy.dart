import 'dart:convert';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:web_socket_channel/status.dart' as status;
import 'package:web_socket_channel/web_socket_channel.dart';

class ESP32WebSocket {
  final WebSocketChannel channel;
  ESP32WebSocket._(this.channel);

  factory ESP32WebSocket.connect() {
    // langsung connect ke hostname mDNS
    final channel = WebSocketChannel.connect(
      Uri.parse("ws://esp32-monitor.local:81"),
    );
    return ESP32WebSocket._(channel);
  }

  Stream<Map<String, dynamic>> get stream =>
      channel.stream.map((event) => jsonDecode(event));

  void updateUser({
    required int age,
    required String gender,
    required bool hijab,
  }) {
    final msg = {
      "command": "update_user",
      "age": age,
      "gender": gender,
      "hijab": hijab,
    };
    channel.sink.add(jsonEncode(msg));
  }

  void dispose() => channel.sink.close(status.normalClosure);
}

final webSocketProvider = Provider<ESP32WebSocket>((ref) {
  final ws = ESP32WebSocket.connect();
  ref.onDispose(() => ws.dispose());
  return ws;
});
