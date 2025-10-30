import 'package:flutter/material.dart';

/// Controlador de tema global accesible mediante InheritedWidget.
class MyThemeController extends InheritedWidget {
  final bool isDarkMode;
  final ValueChanged<bool> toggleTheme;
  final MaterialColor primarySwatch;
  final ValueChanged<MaterialColor> setPrimarySwatch;

  const MyThemeController({
    super.key,
    required this.isDarkMode,
    required this.toggleTheme,
    required this.primarySwatch,
    required this.setPrimarySwatch,
    required super.child,
  });

  static MyThemeController? of(BuildContext context) =>
      context.dependOnInheritedWidgetOfExactType<MyThemeController>();

  @override
  bool updateShouldNotify(MyThemeController oldWidget) =>
      oldWidget.isDarkMode != isDarkMode ||
      oldWidget.primarySwatch != primarySwatch;
}
