import 'current_weather.dart';
import 'daily_weather.dart';

/// The full weather payload shown on the dashboard: the location identity, the
/// current conditions and the multi-day forecast.
class WeatherForecast {
  const WeatherForecast({
    required this.cityName,
    required this.country,
    required this.current,
    required this.daily,
    this.countryCode,
    this.timezone,
    this.utcOffsetSeconds,
  });

  /// Display name of the selected city.
  final String cityName;

  /// Country of the selected city.
  final String country;

  /// Current conditions.
  final CurrentWeather current;

  /// Upcoming daily forecast (at most five entries).
  final List<DailyWeather> daily;

  /// ISO country code of the selected city.
  final String? countryCode;

  /// IANA timezone name of the location.
  final String? timezone;

  /// Offset from UTC in seconds, when provided by the API.
  final int? utcOffsetSeconds;

  /// A safe accessor for the first forecast day, or `null` when none exist.
  DailyWeather? get firstDay => daily.isEmpty ? null : daily.first;
}
