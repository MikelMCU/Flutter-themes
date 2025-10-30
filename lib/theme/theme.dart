import 'package:flutter/material.dart';

/// Colores y tipografías globales del proyecto.
class ThemeConfig {
  // Paleta por defecto (se puede cambiar desde el controlador global)
  static const MaterialColor defaultSwatch = Colors.blue;

  // Fuentes / TextTheme reutilizable
  static const TextTheme appTextTheme = TextTheme(
    bodyLarge: TextStyle(fontSize: 18, color: Colors.black87),
    bodyMedium: TextStyle(fontSize: 16, color: Colors.black54),
    titleLarge: TextStyle(
      fontSize: 20,
      fontWeight: FontWeight.bold,
      color: Colors.black87,
    ),
  );

  // Helper para obtener un texto con color invertido si es tema oscuro
  static TextStyle invertedText(Color color) => TextStyle(color: color);
}
