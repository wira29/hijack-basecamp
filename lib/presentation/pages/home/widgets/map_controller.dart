import 'package:audioplayers/audioplayers.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hijact_basecamp/core/utils/parse_gpx_file.dart';
import 'package:hijact_basecamp/presentation/pages/home/map_screen.dart';
import 'package:hijact_basecamp/presentation/providers/location_provider.dart';
import 'package:latlong2/latlong.dart';
import 'package:vibration/vibration.dart';

mixin MapScreenController<T extends MapScreen> on ConsumerState<T> {
  LatLng? currentLatLng;
  final MapController mapController = MapController();
  List<LatLng>? gpxPoints;
  bool getCurrentLocation = false;
  final AudioPlayer _audioPlayer = AudioPlayer();

  @override
  void initState() {
    super.initState();

    if (widget.data["from"] == "basemap") {
      setState(() {
        getCurrentLocation = true;
      });
    }

    ref.read(locationProvider.notifier).getCurrentPosition();
  }

  Future<void> loadGpxPoints() async {
    gpxPoints = await loadGpxTrack(widget.data["gpx"]!);
    setState(() {});
  }

  void triggerEmergency() async {
    // cek apakah device support getar
    if (await Vibration.hasVibrator() ?? false) {
      // getar default
      Vibration.vibrate();
      await _audioPlayer.play(AssetSource("audio/security-alarm.mp3"));

      // getar dengan durasi 500ms
      // Vibration.vibrate(duration: 500);

      // getar dengan pola: [getar 500ms, diam 1000ms, getar 2000ms]
      // Vibration.vibrate(pattern: [500, 1000, 2000]);

      // getar dengan amplitudo
      // Vibration.vibrate(pattern: [0, 500, 1000, 1000], intensities: [128, 255]);
    }
  }

  void stopEmergency() async {
    Vibration.cancel();
    await _audioPlayer.stop();
  }
}
