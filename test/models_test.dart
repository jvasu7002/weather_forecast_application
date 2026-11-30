import 'package:flutter_test/flutter_test.dart';
import 'package:weather_forecast_application/models/city.dart';
import 'package:weather_forecast_application/models/current_weather.dart';
import 'package:weather_forecast_application/models/daily_weather.dart';

void main() {
  group('City', () {
    test('parses a geocoding result', () {
      final json = <String, dynamic>{
        'id': 1234,
        'name': 'Delhi',
        'country': 'India',
        'country_code': 'IN',
        'admin1': 'Delhi',
        'latitude': 28.61,
        'longitude': 77.21,
        'timezone': 'Asia/Kolkata',
        'elevation': 216.0,
      };
      final city = City.fromJson(json);

      expect(city.id, 1234);
      expect(city.name, 'Delhi');
      expect(city.country, 'India');
      expect(city.countryCode, 'IN');
      expect(city.latitude, closeTo(28.61, 0.001));
      expect(city.longitude, closeTo(77.21, 0.001));
      // admin1 matches the name, so it is not duplicated.
      expect(city.displayName, 'Delhi');
      expect(city.locationLabel, 'Delhi, India');
    });

    test('uses admin1 in the display name when it differs', () {
      final city = City.fromJson(<String, dynamic>{
        'name': 'Springfield',
        'country': 'US',
        'admin1': 'Illinois',
        'latitude': 39.0,
        'longitude': -89.0,
      });
      expect(city.displayName, 'Springfield, Illinois');
    });

    test('handles missing optional fields', () {
      final city = City.fromJson(<String, dynamic>{
        'name': 'Unknown',
        'country': '',
        'latitude': 1.0,
        'longitude': 2.0,
      });
      expect(city.countryCode, isNull);
      expect(city.admin1, isNull);
      expect(city.locationLabel, 'Unknown');
    });
  });

  group('CurrentWeather', () {
    test('parses a full current weather object', () {
      final json = <String, dynamic>{
        'time': '2026-11-30T14:30',
        'temperature_2m': 25.4,
        'relative_humidity_2m': 60,
        'apparent_temperature': 26.1,
        'is_day': 1,
        'precipitation': 0.0,
        'weather_code': 2,
        'wind_speed_10m': 12.3,
      };
      final current = CurrentWeather.fromJson(json);

      expect(current.temperature, closeTo(25.4, 0.001));
      expect(current.humidity, closeTo(60, 0.001));
      expect(current.apparentTemperature, closeTo(26.1, 0.001));
      expect(current.isDay, isTrue);
      expect(current.precipitation, closeTo(0.0, 0.001));
      expect(current.weatherCode, 2);
      expect(current.windSpeed, closeTo(12.3, 0.001));
    });

    test('does not crash on an empty object', () {
      final current = CurrentWeather.fromJson(<String, dynamic>{});

      expect(current.temperature, 0);
      expect(current.humidity, 0);
      expect(current.isDay, isFalse);
      expect(current.weatherCode, 0);
      expect(current.windSpeed, 0);
    });

    test('treats is_day values other than 1 as night', () {
      final current = CurrentWeather.fromJson(<String, dynamic>{
        'is_day': 0,
      });
      expect(current.isDay, isFalse);
    });
  });

  group('DailyWeather', () {
    test('parses daily arrays by index', () {
      final json = <String, dynamic>{
        'time': ['2026-11-30', '2026-12-01'],
        'weather_code': [0, 3],
        'temperature_2m_max': [28, 30],
        'temperature_2m_min': [18, 19],
        'sunrise': ['2026-11-30T06:12', '2026-12-01T06:13'],
        'sunset': ['2026-11-30T17:45', '2026-12-01T17:46'],
      };

      final day0 = DailyWeather.fromJson(json, 0);
      final day1 = DailyWeather.fromJson(json, 1);

      expect(day0.weatherCode, 0);
      expect(day0.tempMax, closeTo(28, 0.001));
      expect(day0.tempMin, closeTo(18, 0.001));
      expect(day0.sunrise, isA<DateTime>());
      expect(day0.sunset, isA<DateTime>());

      expect(day1.weatherCode, 3);
      expect(day1.tempMax, closeTo(30, 0.001));
      expect(day1.tempMin, closeTo(19, 0.001));
    });

    test('handles an out-of-range index gracefully', () {
      final day = DailyWeather.fromJson(<String, dynamic>{}, 5);

      expect(day.weatherCode, 0);
      expect(day.tempMax, 0);
      expect(day.tempMin, 0);
      expect(day.date, isA<DateTime>());
    });
  });
}
