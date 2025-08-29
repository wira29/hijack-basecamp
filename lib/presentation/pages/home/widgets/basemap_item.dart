import 'package:flutter/material.dart';
import 'package:hijact_basecamp/core/theme/color_pallete.dart';
import 'package:hijact_basecamp/core/utils/extensions/extensions.dart';
import 'package:hijact_basecamp/presentation/pages/home/map_screen.dart';

class BasemapItem extends StatelessWidget {
  const BasemapItem({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 120,
      width: context.width,
      decoration: BoxDecoration(
        image: DecorationImage(
          image: AssetImage("assets/icons/basemap.png"),
          fit: BoxFit.cover,
        ),
        borderRadius: BorderRadius.circular(24),
      ),
      child: Center(
        child: ElevatedButton(
          onPressed: () {
            Navigator.pushNamed(
              context,
              MapScreen.routeName,
              arguments: {"from": "basemap"},
            );
          },
          style: ElevatedButton.styleFrom(
            backgroundColor: ColorPallete.secondary,
          ),
          child: Text(
            "Buka basemap",
            style: context.text.labelMedium!.withColor(
              ColorPallete.onSecondary,
            ),
          ),
        ),
      ),
    );
  }
}
