import 'dart:convert';
import 'dart:math';

import '../core/constants/api_constants.dart';
import '../core/network/api_client.dart';
import '../core/network/api_exception.dart';
import '../models/current_weather.dart';
import '../models/daily_weather.dart';
import '../models/weather_forecast.dart';

/// Fetches current and daily weather from the Open-Meteo forecast API.
class WeatherService {
  WeatherService({ApiClient? apiClient}) : _apiClient = apiClient ?? ApiClient();

  final ApiClient _apiClient;

  /// Retrieves the weather for the given coordinates.
  ///
  /// Returns a fully parsed [WeatherForecast] containing the current conditions
  /// and up to [ApiConstants.forecastDays] forecast days.
  ///
  /// Throws an [ApiException] on network, timeout or server errors, or when the
  /// response does not contain any usable current weather data.
  Future<WeatherForecast> fetchWeather(
    double latitude,
    double longitude, {
    required String cityName,
    required String country,
  }) async {
    final url = '${ApiConstants.forecastBaseUrl}'
        '?latitude=$latitude'
        '&longitude=$longitude'
        '&current=${ApiConstants.currentParameters}'
        '&daily=${ApiConstants.dailyParameters}'
        '&forecast_days=${ApiConstants.forecastDays}'
        '&timezone=auto';

    final body = await _apiClient.get(url);
    final json = _decode(body);

    final currentJson = json['current'];
    if (currentJson is! Map) {
      throw ApiException(
        message: 'No weather data is available for this location.',
        kind: ApiExceptionKind.empty,
      );
    }

    final current = CurrentWeather.fromJson(Map<String, dynamic>.from(currentJson));

    final daily = <DailyWeather>[];
    final dailyJson = json['daily'];
    if (dailyJson is Map) {
      final days = _asList(dailyJson['time']).length;
      final limit = min(days, ApiConstants.forecastDays);
      for (var i = 0; i < limit; i++) {
        daily.add(DailyWeather.fromJson(Map<String, dynamic>.from(dailyJson), i));
      }
    }

    return WeatherForecast(
      cityName: cityName,
      country: country,
      current: current,
      daily: daily,
      countryCode: json['country_code'] as String?,
      timezone: json['timezone'] as String?,
      utcOffsetSeconds: (json['utc_offset_seconds'] as num?)?.toInt(),
    );
  }

  Map<String, dynamic> _decode(String body) {
    try {
      final decoded = jsonDecode(body);
      if (decoded is Map) {
        return Map<String, dynamic>.from(decoded);
      }
      return const {};
    } on FormatException {
      throw ApiException(
        message: 'Received an invalid response from the server.',
        kind: ApiExceptionKind.parse,
      );
    } catch (_) {
      return const {};
    }
  }

  static List<dynamic> _asList(dynamic value) {
    if (value is List) {
      return value;
    }
    return const [];
  }

  void dispose() => _apiClient.dispose();
}
