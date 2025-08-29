// alarm_controller.dart
import 'dart:async';

import 'package:audioplayers/audioplayers.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final alarmControllerProvider = NotifierProvider<AlarmController, bool>(() {
  return AlarmController();
});

class AlarmController extends Notifier<bool> {
  Timer? _debounce;
  bool _alreadyNavigated = false;
  bool _belowThreshold = false;
  AudioPlayer? player;

  @override
  bool build() {
    return false; // initial state: alarm off
  }

  void processSuhu(double suhu, void Function()? onTriggerAlarm) {
    print('suhu: $suhu');

    if (suhu < 35) {
      if (!_belowThreshold) {
        // Suhu baru saja turun di bawah 35
        print("suhu: mulai countdown");
        _belowThreshold = true;

        _debounce?.cancel(); // cancel jika ada timer lama
        _debounce = Timer(Duration(seconds: 5), () {
          // Jika tetap di bawah 35 setelah 5 detik
          if (_belowThreshold && !state) {
            print("suhu: pindah (aktif alarm)");
            state = true;
            if (!_alreadyNavigated) {
              _alreadyNavigated = true;
              onTriggerAlarm?.call();
            }
          }
        });
      }
      // Jika sudah di bawah threshold dan belum timeout, jangan reset timer
    } else {
      // Suhu kembali naik di atas 35
      if (_belowThreshold) {
        print("suhu: dibatalkan karena naik");
        _belowThreshold = false;
        _debounce?.cancel(); // batalkan alarm countdown
      }
      if (state) {
        // Reset state jika sudah sempat alarm
        print("suhu: reset state");
        state = false;
        _alreadyNavigated = false;
      }
    }
  }

  void stopAlarm() {
    print("stopAlarm: reset semua state");
    state = false;
    _alreadyNavigated = false;
    _belowThreshold = false;
    _debounce?.cancel();
    player?.stop();
  }

  void setAudioPlayer(AudioPlayer p) {
    player = p;
  }
}
