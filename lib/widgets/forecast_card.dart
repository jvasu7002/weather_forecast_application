import 'package:flutter/material.dart';

import '../models/daily_weather.dart';
import '../utils/date_format.dart';
import '../utils/weather_code.dart';
import 'weather_icon.dart';

/// A single day in the five-day forecast: weekday, condition icon, the
/// condition label and the day's minimum / maximum temperatures.
class ForecastCard extends StatelessWidget {
  const ForecastCard({super.key, required this.day});

  final DailyWeather day;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final code = WeatherCode.fromWmoCode(day.weatherCode);

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      decoration: BoxDecoration(
        color: theme.cardColor,
        borderRadius: BorderRadius.circular(18),
        boxShadow: const [
          BoxShadow(
            color: Color(0x14000000),
            blurRadius: 12,
            offset: Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          SizedBox(
            width: 68,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  formatDayName(day.date),
                  style: theme.textTheme.titleMedium,
                ),
                const SizedBox(height: 2),
                Text(
                  formatShortDate(day.date),
                  style: theme.textTheme.bodySmall,
                ),
              ],
            ),
          ),
          const SizedBox(width: 12),
          WeatherIcon(code: code, isDay: true, size: 34),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              code.label,
              style: theme.textTheme.bodyMedium,
            ),
          ),
          const SizedBox(width: 12),
          SizedBox(
            width: 68,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  '${day.tempMin.toStringAsFixed(0)}°',
                  style: theme.textTheme.bodySmall,
                ),
                const SizedBox(height: 2),
                Text(
                  '${day.tempMax.toStringAsFixed(0)}°',
                  style: theme.textTheme.titleMedium,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
