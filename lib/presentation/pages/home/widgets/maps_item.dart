import 'package:flutter/material.dart';
import 'package:hijact_basecamp/core/theme/color_pallete.dart';
import 'package:hijact_basecamp/core/utils/extensions/extensions.dart';
import 'package:hijact_basecamp/domain/entities/mountainmap.dart';
import 'package:hijact_basecamp/presentation/pages/home/map_screen.dart';

class MapsItem extends StatelessWidget {
  MapsItem({super.key, required this.data, this.onTap});

  MountainMap data;
  VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.pushNamed(
          context,
          MapScreen.routeName,
          arguments: {"from": "gpx", "gpx": data.file},
        );
      },
      child: Column(
        children: [
          Row(
            children: [
              Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(8),
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: Image.asset(
                    "assets/icons/basemap.png",
                    fit: BoxFit.cover,
                  ),
                ),
              ),
              8.width,
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(data.name, style: context.text.bodyMedium),
                    Text(
                      data.location,
                      style: context.text.bodyMedium!.withColor(
                        ColorPallete.textDisabled,
                      ),
                    ),
                  ],
                ),
              ),
              8.width,
              PopupMenuButton(
                icon: Icon(Icons.more_vert),
                itemBuilder: (context) {
                  return [PopupMenuItem(onTap: onTap, child: Text("Hapus"))];
                },
              ),
            ],
          ),
          Divider(),
        ],
      ),
    );
  }
}
