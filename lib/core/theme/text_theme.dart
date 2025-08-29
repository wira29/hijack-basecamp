import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hijact_basecamp/core/theme/color_pallete.dart';
import 'package:hijact_basecamp/core/utils/extensions/extensions.dart';

abstract class CustomeTextTheme {
  static TextStyle headingLarge = GoogleFonts.poppins(
    fontSize: 36,
    fontWeight: Weight.regular.weight,
    color: ColorPallete.secondary,
  );

  static TextStyle headingMedium = GoogleFonts.poppins(
    fontSize: 28,
    fontWeight: Weight.regular.weight,
    color: ColorPallete.secondary,
  );

  static TextStyle headingSmall = GoogleFonts.poppins(
    fontSize: 24,
    fontWeight: Weight.regular.weight,
    color: ColorPallete.secondary,
  );

  static TextStyle titleLarge = GoogleFonts.poppins(
    fontSize: 22,
    fontWeight: Weight.medium.weight,
    color: ColorPallete.secondary,
  );

  static TextStyle titleMedium = GoogleFonts.poppins(
    fontSize: 16,
    fontWeight: Weight.medium.weight,
    color: ColorPallete.secondary,
  );

  static TextStyle titleSmall = GoogleFonts.poppins(
    fontSize: 14,
    fontWeight: Weight.medium.weight,
    color: ColorPallete.secondary,
  );
  static TextStyle bodyLarge = GoogleFonts.poppins(
    fontSize: 16,
    fontWeight: Weight.regular.weight,
    color: ColorPallete.secondary,
  );
  static TextStyle bodyMedium = GoogleFonts.poppins(
    fontSize: 14,
    fontWeight: Weight.regular.weight,
    color: ColorPallete.secondary,
  );
  static TextStyle bodySmall = GoogleFonts.poppins(
    fontSize: 12,
    fontWeight: Weight.regular.weight,
    color: ColorPallete.secondary,
  );
  static TextStyle labelLarge = GoogleFonts.poppins(
    fontSize: 14,
    fontWeight: Weight.medium.weight,
    color: ColorPallete.secondary,
  );
  static TextStyle labelMedium = GoogleFonts.poppins(
    fontSize: 12,
    fontWeight: Weight.medium.weight,
    color: ColorPallete.secondary,
  );
  static TextStyle labelSmall = GoogleFonts.poppins(
    fontSize: 11,
    fontWeight: Weight.medium.weight,
    color: ColorPallete.secondary,
  );
}
