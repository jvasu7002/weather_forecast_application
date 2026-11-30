import 'package:flutter/material.dart';

import 'core/theme/app_theme.dart';
import 'screens/weather_screen.dart';

/// Root widget of the application.
///
/// Owns the application-wide theme mode (system / light / dark) and forwards
/// theme changes to [WeatherScreen] which renders the toggle button in the
/// app bar.
class WeatherNowApp extends StatefulWidget {
  const WeatherNowApp({super.key});

  @override
  State<WeatherNowApp> createState() => _WeatherNowAppState();
}

class _WeatherNowAppState extends State<WeatherNowApp> {
  ThemeMode _themeMode = ThemeMode.system;

  void _cycleThemeMode() {
    setState(() {
      _themeMode = switch (_themeMode) {
        ThemeMode.system => ThemeMode.light,
        ThemeMode.light => ThemeMode.dark,
        ThemeMode.dark => ThemeMode.system,
      };
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'WeatherNow',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      themeMode: _themeMode,
      home: WeatherScreen(
        currentThemeMode: _themeMode,
        onCycleThemeMode: _cycleThemeMode,
      ),
    );
  }
}
