/// One day of the Open-Meteo `daily` forecast block.
class DailyWeather {
  const DailyWeather({
    required this.date,
    required this.weatherCode,
    required this.tempMax,
    required this.tempMin,
    required this.sunrise,
    required this.sunset,
  });

  /// The date of the forecast day.
  final DateTime date;

  /// Raw Open-Meteo WMO weather interpretation code for the day.
  final int weatherCode;

  /// Maximum temperature of the day, in degrees Celsius.
  final double tempMax;

  /// Minimum temperature of the day, in degrees Celsius.
  final double tempMin;

  /// Sunrise time (local time at the location).
  final DateTime sunrise;

  /// Sunset time (local time at the location).
  final DateTime sunset;

  /// Builds a [DailyWeather] from the `daily` JSON object at [index].
  ///
  /// The daily fields are parallel arrays, so each value is read by index.
  /// Out-of-range or missing entries resolve to defaults rather than throwing.
  factory DailyWeather.fromJson(Map<String, dynamic> json, int index) {
    final time = _elementAt(_asList(json['time']), index);
    final code = _elementAt(_asList(json['weather_code']), index);
    final max = _elementAt(_asList(json['temperature_2m_max']), index);
    final min = _elementAt(_asList(json['temperature_2m_min']), index);
    final sunrise = _elementAt(_asList(json['sunrise']), index);
    final sunset = _elementAt(_asList(json['sunset']), index);

    return DailyWeather(
      date: _parseDateTime(time) ?? DateTime.now(),
      weatherCode: (code as num?)?.toInt() ?? 0,
      tempMax: (max as num?)?.toDouble() ?? 0.0,
      tempMin: (min as num?)?.toDouble() ?? 0.0,
      sunrise: _parseDateTime(sunrise) ?? DateTime.now(),
      sunset: _parseDateTime(sunset) ?? DateTime.now(),
    );
  }

  static List<dynamic> _asList(dynamic value) {
    if (value is List) {
      return value;
    }
    return const [];
  }

  static dynamic _elementAt(List<dynamic> list, int index) {
    if (index < 0 || index >= list.length) {
      return null;
    }
    return list[index];
  }

  static DateTime? _parseDateTime(dynamic value) {
    if (value is String && value.isNotEmpty) {
      try {
        return DateTime.parse(value);
      } on FormatException {
        return null;
      }
    }
    if (value is DateTime) {
      return value;
    }
    return null;
  }
}
