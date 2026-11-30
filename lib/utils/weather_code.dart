import 'package:flutter/material.dart';

/// Maps Open-Meteo WMO weather interpretation codes to readable descriptions
/// and suitable [IconData]s.
///
/// Each code maps to one of the enum values below. The day and night icons
/// differ for sky-related conditions so the icon stays meaningful after dark.
enum WeatherCode {
  clearSky(0, 'Clear sky', Icons.wb_sunny, Icons.wb_night_clear),
  mainlyClear(1, 'Mainly clear', Icons.wb_partly_cloudy, Icons.wb_night_partly_cloudy),
  partlyCloudy(2, 'Partly cloudy', Icons.wb_partly_cloudy, Icons.wb_night_partly_cloudy),
  overcast(3, 'Overcast', Icons.wb_cloudy, Icons.wb_night_cloudy),
  fog(45, 'Fog', Icons.weather_fog, Icons.weather_fog),
  drizzle(51, 'Drizzle', Icons.weather_rainy, Icons.weather_rainy),
  freezingDrizzle(56, 'Freezing drizzle', Icons.weather_sleet, Icons.weather_sleet),
  rain(61, 'Rain', Icons.weather_rainy, Icons.weather_rainy),
  freezingRain(66, 'Freezing rain', Icons.weather_sleet, Icons.weather_sleet),
  snowfall(71, 'Snow', Icons.weather_snowy, Icons.weather_snowy),
  snowGrains(77, 'Snow grains', Icons.weather_snowy, Icons.weather_snowy),
  rainShowers(80, 'Rain showers', Icons.weather_light_rain, Icons.weather_light_rain),
  snowShowers(85, 'Snow showers', Icons.weather_snowy, Icons.weather_snowy),
  thunderstorm(95, 'Thunderstorm', Icons.thunderstorm, Icons.thunderstorm);

  const WeatherCode(
    this.sampleCode,
    this.label,
    this.dayIcon,
    this.nightIcon,
  );

  /// A representative code for documentation purposes.
  final int sampleCode;

  /// Human readable description of the condition.
  final String label;

  /// Icon shown for this condition during the day.
  final IconData dayIcon;

  /// Icon shown for this condition during the night.
  final IconData nightIcon;

  /// Builds a [WeatherCode] from a raw Open-Meteo `weather_code` value.
  ///
  /// Unknown or out-of-range codes resolve to [clearSky] as a safe fallback.
  static WeatherCode fromWmoCode(int code) {
    switch (code) {
      case 0:
        return WeatherCode.clearSky;
      case 1:
        return WeatherCode.mainlyClear;
      case 2:
        return WeatherCode.partlyCloudy;
      case 3:
        return WeatherCode.overcast;
      case 45:
      case 48:
        return WeatherCode.fog;
      case 51:
      case 53:
      case 55:
        return WeatherCode.drizzle;
      case 56:
      case 57:
        return WeatherCode.freezingDrizzle;
      case 61:
      case 63:
      case 65:
        return WeatherCode.rain;
      case 66:
      case 67:
        return WeatherCode.freezingRain;
      case 71:
      case 73:
      case 75:
        return WeatherCode.snowfall;
      case 77:
        return WeatherCode.snowGrains;
      case 80:
      case 81:
      case 82:
        return WeatherCode.rainShowers;
      case 85:
      case 86:
        return WeatherCode.snowShowers;
      case 95:
      case 96:
      case 97:
      case 98:
      case 99:
        return WeatherCode.thunderstorm;
      default:
        return WeatherCode.clearSky;
    }
  }

  /// The icon that matches this condition for the given time of day.
  IconData iconFor(bool isDay) => isDay ? dayIcon : nightIcon;

  /// A tint colour that matches the visual character of the condition.
  Color iconColor(bool isDay) {
    switch (this) {
      case WeatherCode.clearSky:
      case WeatherCode.mainlyClear:
      case WeatherCode.partlyCloudy:
        return isDay ? const Color(0xFFFFA726) : const Color(0xFFB3E5FC);
      case WeatherCode.overcast:
        return const Color(0xFFB0BEC5);
      case WeatherCode.fog:
        return const Color(0xFFCFD8DC);
      case WeatherCode.drizzle:
      case WeatherCode.rain:
      case WeatherCode.rainShowers:
      case WeatherCode.freezingRain:
        return const Color(0xFF4FC3F7);
      case WeatherCode.freezingDrizzle:
        return const Color(0xFF80DEEA);
      case WeatherCode.snowfall:
      case WeatherCode.snowGrains:
      case WeatherCode.snowShowers:
        return const Color(0xFFB3E5FC);
      case WeatherCode.thunderstorm:
        return const Color(0xFFFFCA28);
    }
  }
}
