import 'package:flutter/material.dart';
import 'screens/home_page.dart';
import 'screens/login_page.dart';
import 'screens/register_page.dart';
import 'theme/app_theme.dart';
import 'theme/theme_controller.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  bool _isDarkMode = false;
  MaterialColor _primarySwatch = Colors.blue;

  void _toggleTheme(bool value) {
    setState(() => _isDarkMode = value);
  }

  void _setPrimarySwatch(MaterialColor swatch) {
    setState(() => _primarySwatch = swatch);
  }

  @override
  Widget build(BuildContext context) {
    return MyThemeController(
      isDarkMode: _isDarkMode,
      toggleTheme: _toggleTheme,
      primarySwatch: _primarySwatch,
      setPrimarySwatch: _setPrimarySwatch,
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Flutter Themes',
        theme: AppTheme.lightTheme(_primarySwatch),
        darkTheme: AppTheme.darkTheme(_primarySwatch),
        themeMode: _isDarkMode ? ThemeMode.dark : ThemeMode.light,
        // Rutas registradas para login/registro
        routes: {
          '/': (context) => const HomePage(),
          '/login': (context) => const LoginPage(),
          '/register': (context) => const RegisterPage(),
        },
        initialRoute: '/',
      ),
    );
  }
}
