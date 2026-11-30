import 'package:flutter_test/flutter_test.dart';
import 'package:weather_forecast_application/utils/date_format.dart';

void main() {
  group('formatDate / formatTime', () {
    test('formats a time of day', () {
      final date = DateTime.parse('2026-11-30T14:30');
      expect(formatTime(date), '14:30');
    });

    test('formats a date in the expected shape', () {
      final date = DateTime.parse('2026-11-30T14:30');
      final formatted = formatDate(date);
      // e.g. "Mon, 30 Nov"
      expect(formatted, matches(Regex(r'^[A-Z][a-z]{2}, \d{1,2} [A-Z][a-z]{2}$')));
    });

    test('formats a weekday name', () {
      final date = DateTime.parse('2026-11-30T14:30');
      expect(formatDayName(date), matches(Regex(r'^[A-Z][a-z]{2}$')));
    });

    test('formats a short date', () {
      final date = DateTime.parse('2026-11-30T14:30');
      expect(formatShortDate(date), matches(Regex(r'^\d{1,2} [A-Z][a-z]{2}$')));
    });
  });

  group('null safety', () {
    test('handles null inputs without throwing', () {
      expect(formatDate(null), '--');
      expect(formatTime(null), '--:--');
      expect(formatDayName(null), '--');
      expect(formatShortDate(null), '--');
    });
  });
}
