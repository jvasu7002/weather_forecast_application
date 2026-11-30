/// Central place for the Open-Meteo endpoints used by the app.
class ApiConstants {
  ApiConstants._();

  /// Open-Meteo geocoding endpoint used to resolve a city name to coordinates.
  static const String geocodingBaseUrl =
      'https://geocoding-api.open-meteo.com/v1/search';

  /// Open-Meteo forecast endpoint used to retrieve current and daily weather.
  static const String forecastBaseUrl =
      'https://api.open-meteo.com/v1/forecast';

  /// Number of geocoding results requested per search.
  static const int geocodingCount = 5;

  /// Number of forecast days requested (five-day forecast).
  static const int forecastDays = 5;

  /// `current` parameters requested from the forecast API.
  static const String currentParameters =
      'temperature_2m,relative_humidity_2m,apparent_temperature,is_day,'
      'precipitation,weather_code,wind_speed_10m';

  /// `daily` parameters requested from the forecast API.
  static const String dailyParameters =
      'weather_code,temperature_2m_max,temperature_2m_min,sunrise,sunset';
}
