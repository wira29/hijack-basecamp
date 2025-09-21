import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:geolocator/geolocator.dart';
import 'package:hijact_basecamp/core/theme/color_pallete.dart';
import 'package:hijact_basecamp/core/utils/extensions/extensions.dart';
import 'package:hijact_basecamp/presentation/pages/home/widgets/map_controller.dart';
import 'package:hijact_basecamp/presentation/pages/home/widgets/pulsating_marker.dart';
import 'package:hijact_basecamp/presentation/providers/bluetooth_provider.dart';
import 'package:hijact_basecamp/presentation/providers/location_provider.dart';
import 'package:hijact_basecamp/presentation/providers/websocket_provider.dart';
import 'package:hijact_basecamp/presentation/widgets/custome_filled_button.dart';
import 'package:latlong2/latlong.dart';

class MapScreen extends ConsumerStatefulWidget {
  static const String routeName = '/map';

  MapScreen({super.key, required this.data});

  Map<String, dynamic> data;

  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _MapScreenState();
}

class _MapScreenState extends ConsumerState<MapScreen>
    with MapScreenController {
  @override
  Widget build(BuildContext context) {
    final locationNotifierProvider = ref.read(locationProvider.notifier);
    final btConnection = ref.watch(bluetoothProvider);
    final ws = ref.watch(webSocketProvider);

    if (gpxPoints == null && widget.data["from"] == "gpx") {
      loadGpxPoints();
    }

    ref.listen(webSocketProvider, (prev, next) {
      if (next.latestData["emergency"] != null &&
          next.latestData["emergency"]) {
        triggerEmergency();
      } else {
        stopEmergency();
      }
    });

    ref.listen<AsyncValue<Position?>>(locationProvider, (previous, next) {
      next.whenOrNull(
        data: (data) {
          if (getCurrentLocation) {
            mapController.move(LatLng(data!.latitude, data.longitude), 13.0);
          }
          setState(() {
            currentLatLng = LatLng(data!.latitude, data.longitude);
          });
        },
        error: (error, stackTrace) {
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(SnackBar(content: Text(error.toString())));
        },
      );
    });

    if (gpxPoints == null && widget.data["from"] == "gpx") {
      return Scaffold(body: Center(child: CircularProgressIndicator()));
    }

    return Scaffold(
      body: Stack(
        children: [
          Positioned.fill(
            child: FlutterMap(
              mapController: mapController,
              options: MapOptions(
                initialCenter:
                    (widget.data["from"] != "gpx")
                        ? LatLng(-7.898747435973922, 112.60633602877938)
                        : gpxPoints![gpxPoints!.length ~/ 2],
                initialZoom: 13.0,
              ),
              children: [
                TileLayer(
                  // Bring your own tiles
                  urlTemplate:
                      'https://tile.openstreetmap.org/{z}/{x}/{y}.png', // For demonstration only
                  userAgentPackageName:
                      'com.hijack.app', // Add your app identifier
                  // And many more recommended properties!
                ),
                if (currentLatLng != null) ...[
                  CircleLayer(
                    circles: [
                      CircleMarker(
                        point: currentLatLng!,
                        radius: 8,
                        color: ColorPallete.primary,
                        borderColor: ColorPallete.secondary,
                        borderStrokeWidth: 3,
                      ),
                    ],
                  ),
                  if (ws.latestData["emergency"] != null &&
                      ws.latestData["emergency"]) ...[
                    MarkerLayer(
                      markers: [
                        Marker(
                          width: 60,
                          height: 60,
                          point: LatLng(
                            ws.latestData["lat"] != 0
                                ? ws.latestData["lat"]
                                : -7.91055566710264,
                            ws.latestData["long"] != 0
                                ? ws.latestData["long"]
                                : 112.62600048432347,
                          ),
                          child: GestureDetector(
                            onTap: () {
                              showModalBottomSheet(
                                context: context,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.vertical(
                                    top: Radius.circular(16),
                                  ),
                                ),
                                builder: (context) {
                                  return Padding(
                                    padding: const EdgeInsets.all(16.0),
                                    child: Column(
                                      mainAxisSize: MainAxisSize.min,
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Center(
                                          child: Container(
                                            width: 50,
                                            height: 4,
                                            margin: const EdgeInsets.only(
                                              bottom: 12,
                                            ),
                                            decoration: BoxDecoration(
                                              color: Colors.grey[400],
                                              borderRadius:
                                                  BorderRadius.circular(2),
                                            ),
                                          ),
                                        ),
                                        const SizedBox(height: 12),
                                        Row(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            CircleAvatar(
                                              radius: 24,
                                              backgroundColor:
                                                  ColorPallete.secondary,
                                              child: Text(
                                                "A",
                                                style: context.text.bodyLarge!
                                                    .withColor(Colors.white),
                                              ), // inisial user
                                            ),
                                            16.width,
                                            Expanded(
                                              child: Column(
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.start,
                                                children: [
                                                  Text(
                                                    "Nama",
                                                    style: context
                                                        .text
                                                        .labelLarge!
                                                        .weight(
                                                          Weight.semiBold,
                                                        ),
                                                  ),
                                                  Text(
                                                    "Andi Setiawan",
                                                    style:
                                                        context.text.bodyMedium,
                                                  ),
                                                  Text(
                                                    "Email",
                                                    style: context
                                                        .text
                                                        .labelLarge!
                                                        .weight(
                                                          Weight.semiBold,
                                                        ),
                                                  ),
                                                  Text(
                                                    "andi@example.com",
                                                    style:
                                                        context.text.bodyMedium,
                                                  ),
                                                  Text(
                                                    "Kontak Darurat",
                                                    style: context
                                                        .text
                                                        .labelLarge!
                                                        .weight(
                                                          Weight.semiBold,
                                                        ),
                                                  ),
                                                  Text(
                                                    "08123456789 (orangtua)",
                                                    style:
                                                        context.text.bodyMedium,
                                                  ),
                                                  Text(
                                                    "Alamat",
                                                    style: context
                                                        .text
                                                        .labelLarge!
                                                        .weight(
                                                          Weight.semiBold,
                                                        ),
                                                  ),
                                                  Text(
                                                    " Eu do tempor commodo est duis Lorem. Duis dolore dolore dolore dolore. Lorem ipsum dolor sit amet, consectetur adipiscing elit.",
                                                    style:
                                                        context.text.bodyMedium,
                                                  ),
                                                ],
                                              ),
                                            ),
                                          ],
                                        ),
                                        const SizedBox(height: 20),
                                        CustomeFilledButton(
                                          title: "Hubungi Kontak Darurat",
                                          onPressed: () {},
                                        ),
                                        32.height,
                                      ],
                                    ),
                                  );
                                },
                              );
                            },
                            child: PulsatingMarker(
                              point: LatLng(
                                -7.91055566710264,
                                112.62600048432347,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ],

                if (widget.data["from"] == "gpx") ...[
                  PolylineLayer(
                    polylines: [
                      Polyline(
                        points: gpxPoints!,
                        strokeWidth: 3,
                        color: ColorPallete.primary,
                      ),
                    ],
                  ),
                ],
              ],
            ),
          ),
          Positioned(
            bottom: 100,
            right: 16,
            child: GestureDetector(
              onTap: () {
                setState(() {
                  getCurrentLocation = true;
                });
                locationNotifierProvider.getCurrentPosition();
              },
              child: Container(
                padding: EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.8),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Icon(
                  Icons.gps_fixed,
                  size: 26,
                  color: ColorPallete.secondary,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
