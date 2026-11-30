import 'package:flutter/material.dart';

import '../models/daily_weather.dart';
import 'forecast_card.dart';

/// The five-day forecast list shown below the weather details.
class ForecastList extends StatelessWidget {
  const ForecastList({super.key, required this.daily});

  final List<DailyWeather> daily;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          '5-Day Forecast',
          style: theme.textTheme.titleMedium,
        ),
        const SizedBox(height: 12),
        Column(
          children: [
            for (final day in daily)
              Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: ForecastCard(day: day),
              ),
          ],
        ),
      ],
    );
  }
}
