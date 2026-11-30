import 'package:flutter/material.dart';

import 'weather_code.dart';

/// Produces a dynamic gradient for the weather hero depending on the current
/// condition, the time of day and the active theme brightness.
///
/// The palette stays in the blue / navy / sky family. Night conditions always
/// use a deep navy so the hero reads as "after dark" regardless of theme.
class WeatherBackground {
  WeatherBackground._();

  /// Returns a two-colour gradient suitable for a hero background.
  static List<Color> get(WeatherCode code, bool isDay, bool isDark) {
    if (!isDay) {
      return _nightPalette(code);
    }
    return _dayPalette(code, isDark);
  }

  static List<Color> _dayPalette(WeatherCode code, bool isDark) {
    if (isDark) {
      switch (code) {
        case WeatherCode.clearSky:
          return const [Color(0xFF2E5A87), Color(0xFF1A3A5C)];
        case WeatherCode.mainlyClear:
        case WeatherCode.partlyCloudy:
          return const [Color(0xFF3A5F8A), Color(0xFF21436A)];
        case WeatherCode.overcast:
          return const [Color(0xFF3A5066), Color(0xFF243B4D)];
        case WeatherCode.fog:
          return const [Color(0xFF44505C), Color(0xFF2C3640)];
        case WeatherCode.drizzle:
        case WeatherCode.rain:
        case WeatherCode.rainShowers:
        case WeatherCode.freezingRain:
        case WeatherCode.freezingDrizzle:
          return const [Color(0xFF3C5168), Color(0xFF263646)];
        case WeatherCode.snowfall:
        case WeatherCode.snowGrains:
        case WeatherCode.snowShowers:
          return const [Color(0xFF5A6B78), Color(0xFF42525E)];
        case WeatherCode.thunderstorm:
          return const [Color(0xFF3A3A45), Color(0xFF22222B)];
      }
    }

    switch (code) {
      case WeatherCode.clearSky:
      case WeatherCode.mainlyClear:
        return const [Color(0xFF56CCF2), Color(0xFF2F80ED)];
      case WeatherCode.partlyCloudy:
        return const [Color(0xFF6FB7F3), Color(0xFF3E8ED0)];
      case WeatherCode.overcast:
        return const [Color(0xFF8FB4C9), Color(0xFF5C8FB8)];
      case WeatherCode.fog:
        return const [Color(0xFFB8C4CE), Color(0xFF8AA0B0)];
      case WeatherCode.drizzle:
      case WeatherCode.rain:
      case WeatherCode.rainShowers:
      case WeatherCode.freezingRain:
      case WeatherCode.freezingDrizzle:
        return const [Color(0xFF7A93A8), Color(0xFF4C6B82)];
      case WeatherCode.snowfall:
      case WeatherCode.snowGrains:
      case WeatherCode.snowShowers:
        return const [Color(0xFFC6D6E2), Color(0xFF9FB6C6)];
      case WeatherCode.thunderstorm:
        return const [Color(0xFF5B6B7A), Color(0xFF33414F)];
    }
  }

  static List<Color> _nightPalette(WeatherCode code) {
    switch (code) {
      case WeatherCode.clearSky:
        return const [Color(0xFF0B1B33), Color(0xFF1E3F5E)];
      case WeatherCode.mainlyClear:
      case WeatherCode.partlyCloudy:
        return const [Color(0xFF102A45), Color(0xFF24466B)];
      case WeatherCode.overcast:
        return const [Color(0xFF1A2733), Color(0xFF2B3A47)];
      case WeatherCode.fog:
        return const [Color(0xFF26323C), Color(0xFF3A4853)];
      case WeatherCode.drizzle:
      case WeatherCode.rain:
      case WeatherCode.rainShowers:
      case WeatherCode.freezingRain:
      case WeatherCode.freezingDrizzle:
        return const [Color(0xFF16314A), Color(0xFF244A63)];
      case WeatherCode.snowfall:
      case WeatherCode.snowGrains:
      case WeatherCode.snowShowers:
        return const [Color(0xFF2A3A47), Color(0xFF3C4C58)];
      case WeatherCode.thunderstorm:
        return const [Color(0xFF1C1F2B), Color(0xFF2C2F3E)];
    }
  }
}
