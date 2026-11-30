import 'package:flutter/material.dart';

/// Centralised colour palette for WeatherNow.
///
/// Blue, navy and sky-inspired tones used across the theme and the dynamic
/// weather backgrounds.
class AppColors {
  AppColors._();

  // Brand / primary.
  static const Color primary = Color(0xFF1E88E5);
  static const Color primaryDark = Color(0xFF0D47A1);
  static const Color primaryLight = Color(0xFF6FB7F3);

  // Sky / navy.
  static const Color sky = Color(0xFF4FC3F7);
  static const Color skyLight = Color(0xFF81D4FA);
  static const Color navy = Color(0xFF0A1A33);
  static const Color navyLight = Color(0xFF1B3A5F);

  // Accents.
  static const Color accent = Color(0xFFFFB300);
  static const Color sun = Color(0xFFFFA726);

  // Neutral surfaces used on translucent backgrounds.
  static const Color surfaceLight = Color(0xFFFFFFFF);
  static const Color surfaceDark = Color(0xFF1B2733);
}
