import 'package:flutter/material.dart';

import '../models/weather_forecast.dart';
import '../utils/date_format.dart';
import 'weather_detail_card.dart';

/// Displays the detailed weather metrics as a responsive grid of cards:
/// humidity, wind, feels-like, precipitation, sunrise and sunset.
class WeatherDetails extends StatelessWidget {
  const WeatherDetails({super.key, required this.forecast});

  final WeatherForecast forecast;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final current = forecast.current;
    final firstDay = forecast.firstDay;

    final cards = <Widget>[
      WeatherDetailCard(
        icon: Icons.water_drop_outlined,
        iconColor: DetailIconColors.humidity,
        value: '${current.humidity.toStringAsFixed(0)}%',
        label: 'Humidity',
      ),
      WeatherDetailCard(
        icon: Icons.air,
        iconColor: DetailIconColors.wind,
        value: '${(current.windSpeed * 3.6).toStringAsFixed(1)}',
        label: 'Wind km/h',
      ),
      WeatherDetailCard(
        icon: Icons.thermostat_outlined,
        iconColor: DetailIconColors.feelsLike,
        value: '${current.apparentTemperature.toStringAsFixed(0)}°',
        label: 'Feels like',
      ),
      WeatherDetailCard(
        icon: Icons.water_drop,
        iconColor: DetailIconColors.precipitation,
        value: '${current.precipitation.toStringAsFixed(1)} mm',
        label: 'Precipitation',
      ),
      WeatherDetailCard(
        icon: Icons.wb_sunny_outlined,
        iconColor: DetailIconColors.sunrise,
        value: formatTime(firstDay?.sunrise ?? current.time),
        label: 'Sunrise',
      ),
      WeatherDetailCard(
        icon: Icons.nights_stay_outlined,
        iconColor: DetailIconColors.sunset,
        value: formatTime(firstDay?.sunset ?? current.time),
        label: 'Sunset',
      ),
    ];

    final screenWidth = MediaQuery.sizeOf(context).width;
    const horizontalSpacing = 12.0;
    final cardWidth = (screenWidth - horizontalSpacing * 2) / 3.0;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Weather Details',
          style: theme.textTheme.titleMedium,
        ),
        const SizedBox(height: 12),
        Wrap(
          spacing: horizontalSpacing,
          runSpacing: horizontalSpacing,
          children: [
            for (final card in cards)
              SizedBox(
                width: cardWidth.isFinite ? cardWidth : double.infinity,
                child: card,
              ),
          ],
        ),
      ],
    );
  }
}
