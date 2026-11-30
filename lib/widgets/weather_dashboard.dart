import 'package:flutter/material.dart';

import '../models/weather_forecast.dart';
import '../utils/date_format.dart';
import '../utils/weather_background.dart';
import '../utils/weather_code.dart';
import 'weather_icon.dart';

/// The hero card of the dashboard: location, current temperature, condition
/// icon, feels-like and the local date/time.
class WeatherDashboard extends StatelessWidget {
  const WeatherDashboard({
    super.key,
    required this.cityName,
    required this.country,
    required this.forecast,
  });

  final String cityName;
  final String country;
  final WeatherForecast forecast;

  /// White at ~18% opacity, used for the translucent info pills on the hero.
  static const Color _pillBackground = Color(0x2EFFFFFF);

  @override
  Widget build(BuildContext context) {
    final current = forecast.current;
    final code = WeatherCode.fromWmoCode(current.weatherCode);
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final gradient = WeatherBackground.get(code, current.isDay, isDark);

    return Container(
      padding: const EdgeInsets.fromLTRB(20, 24, 20, 24),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: gradient,
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(28),
        boxShadow: const [
          BoxShadow(
            color: Color(0x33000000),
            blurRadius: 24,
            offset: Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                cityName.isNotEmpty ? cityName : 'Location',
                style: const TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.w700,
                  color: Colors.white,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                country.isNotEmpty ? country : '—',
                style: const TextStyle(
                  fontSize: 15,
                  color: Color(0xFFE6F2FB),
                ),
              ),
            ],
          ),
          const Spacer(),
          Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              WeatherIcon(code: code, isDay: current.isDay, size: 80),
              const SizedBox(width: 16),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    '${current.temperature.toStringAsFixed(0)}°',
                    style: const TextStyle(
                      fontSize: 64,
                      fontWeight: FontWeight.w300,
                      color: Colors.white,
                      height: 1.0,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    code.label,
                    style: const TextStyle(
                      fontSize: 18,
                      color: Color(0xFFE6F2FB),
                    ),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 20),
          Row(
            children: [
              _InfoPill(
                icon: Icons.thermostat_outlined,
                text: 'Feels like ${current.apparentTemperature.toStringAsFixed(0)}°',
              ),
              const SizedBox(width: 8),
              _InfoPill(
                icon: Icons.calendar_today_outlined,
                text: '${formatDate(current.time)} · ${formatTime(current.time)}',
              ),
            ],
          ),
        ],
      ),
    );
  }
}

/// A small translucent pill used to display secondary information on the hero.
class _InfoPill extends StatelessWidget {
  const _InfoPill({required this.icon, required this.text});

  final IconData icon;
  final String text;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: WeatherDashboard._pillBackground,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 16, color: const Color(0xFFE6F2FB)),
          const SizedBox(width: 6),
          Flexible(
            child: Text(
              text,
              style: const TextStyle(
                fontSize: 14,
                color: Colors.white,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
