import 'package:flutter/material.dart';

import '../utils/weather_code.dart';

/// Renders the icon that corresponds to a [WeatherCode], switching between the
/// day and night variant according to the current time.
class WeatherIcon extends StatelessWidget {
  const WeatherIcon({
    super.key,
    required this.code,
    required this.isDay,
    this.size = 64,
  });

  /// The weather condition to display.
  final WeatherCode code;

  /// Whether to show the day or the night icon.
  final bool isDay;

  /// Icon size in logical pixels.
  final double size;

  @override
  Widget build(BuildContext context) {
    return Icon(
      code.iconFor(isDay),
      size: size,
      color: code.iconColor(isDay),
    );
  }
}
