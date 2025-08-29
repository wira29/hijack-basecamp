import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hijact_basecamp/core/theme/color_pallete.dart';
import 'package:hijact_basecamp/core/theme/text_theme.dart';

TextStyle appFont({
  Paint? background,
  Color? backgroundColor,
  Color? color,
  TextDecoration? decoration,
  Color? decorationColor,
  TextDecorationStyle? decorationStyle,
  double? decorationThickness,
  List<FontFeature>? fontFeatures,
  double? fontSize,
  FontStyle? fontStyle,
  FontWeight? fontWeight,
  Paint? foreground,
  double? height,
  double? letterSpacing,
  Locale? locale,
  List<Shadow>? shadows,
  TextBaseline? textBaseline,
  TextStyle? textStyle,
  double? wordSpacing,
}) {
  return GoogleFonts.poppins(
    background: background,
    backgroundColor: backgroundColor,
    color: color,
    decoration: decoration,
    decorationColor: decorationColor,
    decorationStyle: decorationStyle,
    decorationThickness: decorationThickness,
    fontFeatures: fontFeatures,
    fontSize: fontSize,
    fontStyle: fontStyle,
    fontWeight: fontWeight,
    foreground: foreground,
    height: height,
    letterSpacing: letterSpacing,
    locale: locale,
    shadows: shadows,
    textBaseline: textBaseline,
    textStyle: textStyle,
    wordSpacing: wordSpacing,
  );
}

TextTheme textTheme = TextTheme(
  headlineLarge: CustomeTextTheme.headingLarge,
  headlineMedium: CustomeTextTheme.headingMedium,
  headlineSmall: CustomeTextTheme.headingSmall,
  titleLarge: CustomeTextTheme.titleLarge,
  titleMedium: CustomeTextTheme.titleMedium,
  bodyLarge: CustomeTextTheme.bodyLarge,
  bodyMedium: CustomeTextTheme.bodyMedium,
  bodySmall: CustomeTextTheme.bodySmall,
  labelLarge: CustomeTextTheme.labelLarge,
  labelMedium: CustomeTextTheme.labelMedium,
  labelSmall: CustomeTextTheme.labelSmall,
);

ThemeData theme = ThemeData(
  colorScheme: ColorScheme.fromSeed(seedColor: ColorPallete.primary),
  textTheme: textTheme,
);
