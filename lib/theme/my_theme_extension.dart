import 'package:flutter/material.dart';

/// Ejemplo de ThemeExtension para añadir colores de marca.
@immutable
class MyThemeExtension extends ThemeExtension<MyThemeExtension> {
  final Color? brandPrimary;
  final Color? brandSecondary;

  const MyThemeExtension({this.brandPrimary, this.brandSecondary});

  @override
  MyThemeExtension copyWith({Color? brandPrimary, Color? brandSecondary}) {
    return MyThemeExtension(
      brandPrimary: brandPrimary ?? this.brandPrimary,
      brandSecondary: brandSecondary ?? this.brandSecondary,
    );
  }

  @override
  MyThemeExtension lerp(ThemeExtension<MyThemeExtension>? other, double t) {
    if (other is! MyThemeExtension) return this;
    return MyThemeExtension(
      brandPrimary: Color.lerp(brandPrimary, other.brandPrimary, t),
      brandSecondary: Color.lerp(brandSecondary, other.brandSecondary, t),
    );
  }
}
