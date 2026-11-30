/// The `current` block of an Open-Meteo forecast response.
class CurrentWeather {
  const CurrentWeather({
    required this.time,
    required this.temperature,
    required this.humidity,
    required this.apparentTemperature,
    required this.isDay,
    required this.precipitation,
    required this.weatherCode,
    required this.windSpeed,
  });

  /// Observation time (local time at the location).
  final DateTime time;

  /// Temperature at 2 m, in degrees Celsius.
  final double temperature;

  /// Relative humidity, in percent.
  final double humidity;

  /// "Feels like" / apparent temperature, in degrees Celsius.
  final double apparentTemperature;

  /// Whether the observation happened during daytime.
  final bool isDay;

  /// Precipitation in millimetres.
  final double precipitation;

  /// Raw Open-Meteo WMO weather interpretation code.
  final int weatherCode;

  /// Wind speed at 10 m, in metres per second.
  final double windSpeed;

  /// Builds a [CurrentWeather] from a JSON object.
  ///
  /// Missing or malformed fields fall back to sensible defaults instead of
  /// throwing, guaranteeing the UI never crashes on a partial payload.
  factory CurrentWeather.fromJson(Map<String, dynamic> json) {
    return CurrentWeather(
      time: _parseTime(json['time']),
      temperature: (json['temperature_2m'] as num?)?.toDouble() ?? 0.0,
      humidity: (json['relative_humidity_2m'] as num?)?.toDouble() ?? 0.0,
      apparentTemperature:
          (json['apparent_temperature'] as num?)?.toDouble() ?? 0.0,
      isDay: (json['is_day'] as num?)?.toInt() == 1,
      precipitation: (json['precipitation'] as num?)?.toDouble() ?? 0.0,
      weatherCode: (json['weather_code'] as num?)?.toInt() ?? 0,
      windSpeed: (json['wind_speed_10m'] as num?)?.toDouble() ?? 0.0,
    );
  }

  static DateTime _parseTime(dynamic value) {
    if (value is String && value.isNotEmpty) {
      try {
        return DateTime.parse(value);
      } on FormatException {
        return DateTime.now();
      }
    }
    if (value is DateTime) {
      return value;
    }
    return DateTime.now();
  }
}
