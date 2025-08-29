import 'package:flutter/material.dart';
import 'package:hijact_basecamp/core/theme/theme.dart';

extension Numx on num {
  SizedBox get width => SizedBox(width: double.parse(toString()));

  SizedBox get height => SizedBox(height: double.parse(toString()));
}

extension BuildContextX on BuildContext {
  MediaQueryData get mediaQuery => MediaQuery.of(this);
  Size get screenSize => mediaQuery.size;
  double get height => screenSize.height;
  double get width => screenSize.width;
  ThemeData get theme => Theme.of(this);
  TextTheme get text => theme.textTheme;
}

extension TextStyleX on TextStyle {
  TextStyle weight(Weight weight) =>
      copyWith(fontFamily: appFont(fontWeight: weight.weight).fontFamily);
  TextStyle withColor(Color color) => copyWith(color: color);
}

enum Weight {
  thin,
  extraLight,
  light,
  regular,
  medium,
  semiBold,
  bold,
  extraBold,
  black,
}

extension WeightX on Weight {
  FontWeight get weight {
    switch (this) {
      case Weight.thin:
        return FontWeight.w100;
      case Weight.extraLight:
        return FontWeight.w200;
      case Weight.light:
        return FontWeight.w300;
      case Weight.regular:
        return FontWeight.w400;
      case Weight.medium:
        return FontWeight.w500;
      case Weight.semiBold:
        return FontWeight.w600;
      case Weight.bold:
        return FontWeight.w700;
      case Weight.extraBold:
        return FontWeight.w800;
      case Weight.black:
        return FontWeight.w900;
    }
  }
}
