import 'package:flutter/material.dart';
import 'package:hijact_basecamp/core/theme/color_pallete.dart';
import 'package:hijact_basecamp/core/utils/extensions/extensions.dart';

class CustomeInputBorder extends StatelessWidget {
  CustomeInputBorder({
    super.key,
    required this.controller,
    required this.hint,
    required this.label,
    this.maxLines = 1,
  });

  TextEditingController controller;
  String hint;
  String label;
  int maxLines;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      cursorColor: ColorPallete.primary,
      decoration: InputDecoration(
        fillColor: Colors.white,
        filled: false,
        hintText: hint,
        label: Text(label),
        floatingLabelBehavior: FloatingLabelBehavior.always,
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(24),
          borderSide: BorderSide(color: ColorPallete.primary),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(24),
          borderSide: BorderSide(color: ColorPallete.textDisabled),
        ),
        hintStyle: context.text.bodyMedium!.withColor(
          ColorPallete.textDisabled,
        ),
        focusColor: ColorPallete.primary,
      ),
      maxLines: maxLines,
    );
  }
}
