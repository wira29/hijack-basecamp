import 'package:flutter/material.dart';
import 'package:latlong2/latlong.dart';

class PulsatingMarker extends StatefulWidget {
  final LatLng point;
  const PulsatingMarker({super.key, required this.point});

  @override
  _PulsatingMarkerState createState() => _PulsatingMarkerState();
}

class _PulsatingMarkerState extends State<PulsatingMarker>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: Duration(seconds: 2),
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        double size = 20 + (_controller.value * 15); // radius membesar
        double opacity = 1 - _controller.value; // makin hilang

        return Container(
          width: size,
          height: size,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: Colors.red.withOpacity(opacity),
          ),
        );
      },
    );
  }
}
