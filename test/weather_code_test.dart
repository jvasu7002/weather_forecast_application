import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:weather_forecast_application/utils/weather_code.dart';

void main() {
  group('WeatherCode.fromWmoCode', () {
    test('maps sky and cloudy codes', () {
      expect(WeatherCode.fromWmoCode(0), WeatherCode.clearSky);
      expect(WeatherCode.fromWmoCode(1), WeatherCode.mainlyClear);
      expect(WeatherCode.fromWmoCode(2), WeatherCode.partlyCloudy);
      expect(WeatherCode.fromWmoCode(3), WeatherCode.overcast);
    });

    test('maps fog and precipitation codes', () {
      expect(WeatherCode.fromWmoCode(45), WeatherCode.fog);
      expect(WeatherCode.fromWmoCode(48), WeatherCode.fog);
      expect(WeatherCode.fromWmoCode(51), WeatherCode.drizzle);
      expect(WeatherCode.fromWmoCode(55), WeatherCode.drizzle);
      expect(WeatherCode.fromWmoCode(56), WeatherCode.freezingDrizzle);
      expect(WeatherCode.fromWmoCode(63), WeatherCode.rain);
      expect(WeatherCode.fromWmoCode(66), WeatherCode.freezingRain);
      expect(WeatherCode.fromWmoCode(71), WeatherCode.snowfall);
      expect(WeatherCode.fromWmoCode(77), WeatherCode.snowGrains);
      expect(WeatherCode.fromWmoCode(80), WeatherCode.rainShowers);
      expect(WeatherCode.fromWmoCode(85), WeatherCode.snowShowers);
    });

    test('maps thunderstorm codes', () {
      for (final code in <int>[95, 96, 97, 98, 99]) {
        expect(WeatherCode.fromWmoCode(code), WeatherCode.thunderstorm);
      }
    });

    test('falls back to clear sky for unknown codes', () {
      expect(WeatherCode.fromWmoCode(-1), WeatherCode.clearSky);
      expect(WeatherCode.fromWmoCode(1000), WeatherCode.clearSky);
    });
  });

  group('WeatherCode metadata', () {
    test('every code exposes a label and day/night icons', () {
      for (final code in WeatherCode.values) {
        expect(code.label, isNotEmpty);
        expect(code.dayIcon, isNotNull);
        expect(code.nightIcon, isNotNull);
        expect(code.iconFor(true), code.dayIcon);
        expect(code.iconFor(false), code.nightIcon);
      }
    });

    test('icon colour is always defined', () {
      for (final code in WeatherCode.values) {
        expect(code.iconColor(true), isA<Color>());
        expect(code.iconColor(false), isA<Color>());
      }
    });
  });
}
