import 'dart:convert';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:web_socket_channel/status.dart' as status;
import 'package:web_socket_channel/web_socket_channel.dart';

/// --- STATE CLASS ---
class WebSocketState {
  final bool isConnected;
  final Map<String, dynamic> latestData;
  final String rawData;

  WebSocketState({
    this.isConnected = false,
    this.latestData = const {},
    this.rawData = "",
  });

  WebSocketState copyWith({
    bool? isConnected,
    Map<String, dynamic>? latestData,
    String? rawData,
  }) {
    return WebSocketState(
      isConnected: isConnected ?? this.isConnected,
      latestData: latestData ?? this.latestData,
      rawData: rawData ?? this.rawData,
    );
  }
}

/// --- NOTIFIER ---
class WebSocketNotifier extends StateNotifier<WebSocketState> {
  WebSocketChannel? _channel;

  WebSocketNotifier() : super(WebSocketState()) {
    connect();
  }

  void connect() {
    try {
      _channel = WebSocketChannel.connect(
        Uri.parse("ws://esp32-monitor.local:81"),
      );

      // listen data masuk
      _channel!.stream.listen(
        (event) {
          try {
            final decoded = jsonDecode(event);
            state = state.copyWith(
              isConnected: true,
              latestData: decoded,
              rawData: event.toString(),
            );
          } catch (_) {
            // fallback kalau bukan JSON valid
            state = state.copyWith(
              isConnected: true,
              rawData: event.toString(),
            );
          }
        },
        onError: (e) {
          state = state.copyWith(isConnected: false);
          print("WebSocket error: $e");
        },
        onDone: () {
          state = state.copyWith(isConnected: false);
          print("WebSocket closed");
        },
      );

      state = state.copyWith(isConnected: true);
    } catch (e) {
      print("Gagal connect WebSocket: $e");
    }
  }

  void updateUser({
    required int age,
    required String gender,
    required bool hijab,
  }) {
    if (_channel == null) return;
    final msg = {
      "command": "update_user",
      "age": age,
      "gender": gender,
      "hijab": hijab,
    };
    _channel!.sink.add(jsonEncode(msg));
  }

  void disconnect() {
    _channel?.sink.close(status.normalClosure);
    _channel = null;
    state = state.copyWith(isConnected: false);
  }

  @override
  void dispose() {
    disconnect();
    super.dispose();
  }
}

/// --- PROVIDER ---
final webSocketProvider =
    StateNotifierProvider<WebSocketNotifier, WebSocketState>(
      (ref) => WebSocketNotifier(),
    );
