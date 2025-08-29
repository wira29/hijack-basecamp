import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:hijact_basecamp/core/theme/color_pallete.dart';
import 'package:hijact_basecamp/core/utils/extensions/extensions.dart';

class SuhuItem extends StatelessWidget {
  SuhuItem({
    super.key,
    required this.icon,
    required this.title,
    required this.suhu,
    required this.status,
  });

  String icon;
  String title;
  String suhu;
  String status;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 16, vertical: 24),
      decoration: BoxDecoration(
        color: ColorPallete.primary,
        borderRadius: BorderRadius.circular(24),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Text(
                  title,
                  style: context.text.labelLarge!.withColor(
                    ColorPallete.onPrimary,
                  ),
                ),
              ),
              8.width,
              SvgPicture.asset(icon),
            ],
          ),
          16.height,
          Text(
            suhu,
            style: context.text.bodyMedium!
                .withColor(ColorPallete.onPrimary)
                .weight(Weight.bold),
          ),
          Text(
            status,
            style: context.text.bodyMedium!.withColor(ColorPallete.onPrimary),
          ),
        ],
      ),
    );
  }
}
