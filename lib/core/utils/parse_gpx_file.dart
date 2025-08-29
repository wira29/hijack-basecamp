import 'dart:io';

import 'package:latlong2/latlong.dart';
import 'package:xml/xml.dart';

Future<List<LatLng>> loadGpxTrack(String path) async {
  final gpxString = await File(path).readAsString(); // ← ini yang benar
  final document = XmlDocument.parse(gpxString);

  final points = <LatLng>[];

  final trkpts = document.findAllElements("trkpt");
  for (var pt in trkpts) {
    final lat = double.tryParse(pt.getAttribute('lat') ?? '');
    final lon = double.tryParse(pt.getAttribute('lon') ?? '');
    if (lat != null && lon != null) {
      points.add(LatLng(lat, lon));
    }
  }

  return points;
}
