import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/svg.dart';
import 'package:hijact_basecamp/core/theme/color_pallete.dart';
import 'package:hijact_basecamp/core/utils/extensions/extensions.dart';
import 'package:hijact_basecamp/presentation/pages/home/home_controller.dart';
import 'package:hijact_basecamp/presentation/pages/home/widgets/basemap_item.dart';
import 'package:hijact_basecamp/presentation/pages/home/widgets/maps_item.dart';
import 'package:hijact_basecamp/presentation/pages/home/widgets/suhu_item.dart';
import 'package:hijact_basecamp/presentation/providers/maps_notifier.dart';
import 'package:hijact_basecamp/presentation/widgets/header.dart';

class HomeScreen extends ConsumerStatefulWidget {
  const HomeScreen({super.key});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _HomeScreenState();
}

class _HomeScreenState extends ConsumerState<HomeScreen> with HomeController {
  @override
  Widget build(BuildContext context) {
    final maps = ref.watch(mapsNotifierProvider);

    ref.listen(createMapNotifierProvider, (previous, next) {
      next.whenOrNull(
        data: (status) {
          if (status == true) {
            Future.microtask(
              () => {ref.read(mapsNotifierProvider.notifier).getAllMaps()},
            );
            ScaffoldMessenger.of(
              context,
            ).showSnackBar(SnackBar(content: Text("Map berhasil dibuat")));
          }
        },
        error: (e, s) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text("Terjadi kesalahan, silahkan coba lagi")),
          );
        },
      );
    });

    ref.listen(deleteMapNotifierProvider, (previous, next) {
      next.whenOrNull(
        data: (status) {
          if (status == true) {
            ref.invalidate(mapsNotifierProvider);
            ScaffoldMessenger.of(
              context,
            ).showSnackBar(SnackBar(content: Text("Map berhasil dihapus")));
          }
        },
        error: (e, s) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text("Terjadi kesalahan, silahkan coba lagi")),
          );
        },
      );
    });

    if (maps.isLoading) {
      return Container(
        color: Colors.white,
        child: Center(child: CircularProgressIndicator()),
      );
    }

    return Stack(
      children: [
        Positioned(
          top: 0,
          right: 0,
          child: SvgPicture.asset("assets/icons/general-illustrations.svg"),
        ),
        Positioned.fill(
          child: SafeArea(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 16, vertical: 24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Header(),
                  32.height,
                  IntrinsicHeight(
                    child: Row(
                      children: [
                        Expanded(
                          child: SuhuItem(
                            title: "Suhu Tubuh",
                            icon: "assets/icons/icon-park-outline_people.svg",
                            suhu: "36°C",
                            status: "Normal",
                          ),
                        ),
                        8.width,
                        Expanded(
                          child: SuhuItem(
                            title: "Suhu Lingkungan",
                            icon: "assets/icons/carbon_temperature-hot.svg",
                            suhu: "25°C",
                            status: "Normal",
                          ),
                        ),
                      ],
                    ),
                  ),
                  16.height,
                  Text("Maps Gunung Tersedia", style: context.text.titleMedium),
                  16.height,
                  BasemapItem(),
                  16.height,
                  Expanded(
                    child: maps.when(
                      data: (data) {
                        if (data == null || data.isEmpty) {
                          return Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              SvgPicture.asset("assets/icons/map.svg"),
                              Text(
                                "Tidak ada maps tersedia",
                                style: context.text.titleSmall!.withColor(
                                  ColorPallete.textDisabled,
                                ),
                              ),
                              Text(
                                "tekan tombol + untuk menambahkan maps gunung baru.",
                                style: context.text.bodySmall!.withColor(
                                  ColorPallete.textDisabled,
                                ),
                                textAlign: TextAlign.center,
                              ),
                            ],
                          );
                        }
                        return ListView.builder(
                          itemCount: data.length,
                          itemBuilder: (context, index) {
                            return MapsItem(
                              data: data[index],
                              onTap:
                                  () => showDeleteConfirmation(
                                    context,
                                    data[index],
                                  ),
                            );
                          },
                        );
                      },
                      error: (e, s) {
                        return SizedBox();
                      },
                      loading: () => Center(child: CircularProgressIndicator()),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
        Positioned(
          right: 16,
          bottom: 24,
          child: ElevatedButton(
            onPressed: () {
              showAddMaps(context);
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: ColorPallete.secondary,
              padding: EdgeInsets.all(16),
              shape: CircleBorder(),
            ),
            child: Icon(Icons.add, size: 24, color: ColorPallete.onSecondary),
          ),
        ),
      ],
    );
  }
}
