import 'package:flutter/material.dart';
import 'package:hijact_basecamp/core/theme/color_pallete.dart';
import 'package:hijact_basecamp/core/utils/extensions/extensions.dart';

class CustomeFilledButton extends StatelessWidget {
  CustomeFilledButton({
    super.key,
    required this.title,
    required this.onPressed,
    this.color,
  });

  String title;
  Function()? onPressed;
  Color? color;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: color ?? ColorPallete.secondary,
          padding: EdgeInsets.all(16),
        ),
        child: Text(
          title,
          style: context.text.labelMedium!.withColor(ColorPallete.onSecondary),
        ),
      ),
    );
  }
}
