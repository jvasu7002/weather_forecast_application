import 'package:flutter/material.dart';

import '../core/theme/app_colors.dart';

/// A single metric card used in the weather details grid.
class WeatherDetailCard extends StatelessWidget {
  const WeatherDetailCard({
    super.key,
    required this.icon,
    required this.iconColor,
    required this.value,
    required this.label,
  });

  final IconData icon;
  final Color iconColor;
  final String value;
  final String label;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(12, 14, 12, 14),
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
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: 22, color: iconColor),
          const SizedBox(height: 8),
          Text(
            value,
            style: theme.textTheme.titleMedium?.copyWith(
              fontSize: 16,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            label,
            style: theme.textTheme.bodySmall,
          ),
        ],
      ),
    );
  }
}

/// Convenience constants for the detail icon colours.
class DetailIconColors {
  DetailIconColors._();

  static const Color humidity = Color(0xFF4FC3F7);
  static const Color wind = Color(0xFF7E8AA0);
  static const Color feelsLike = Color(0xFFFFA726);
  static const Color precipitation = Color(0xFF4FC3F7);
  static const Color sunrise = Color(0xFFFFA726);
  static const Color sunset = Color(0xFFFF8A65);
  static const Color fallback = AppColors.primary;
}
