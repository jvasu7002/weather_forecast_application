/// Lightweight date/time formatting helpers that avoid pulling in the `intl`
/// package, keeping the dependency set minimal.

const List<String> _weekdayNames = [
  'Mon',
  'Tue',
  'Wed',
  'Thu',
  'Fri',
  'Sat',
  'Sun',
];

const List<String> _monthNames = [
  'Jan',
  'Feb',
  'Mar',
  'Apr',
  'May',
  'Jun',
  'Jul',
  'Aug',
  'Sep',
  'Oct',
  'Nov',
  'Dec',
];

/// Formats a date as e.g. `Mon, 30 Nov`.
String formatDate(DateTime? date) {
  if (date == null) {
    return '--';
  }
  return '${_weekdayNames[date.weekday - 1]}, ${date.day} '
      '${_monthNames[date.month - 1]}';
}

/// Formats a time as e.g. `14:30`.
String formatTime(DateTime? time) {
  if (time == null) {
    return '--:--';
  }
  return '${_pad(time.hour)}:${_pad(time.minute)}';
}

/// Formats just the weekday name, e.g. `Mon`.
String formatDayName(DateTime? date) {
  if (date == null) {
    return '--';
  }
  return _weekdayNames[date.weekday - 1];
}

/// Formats a short date without the weekday, e.g. `30 Nov`.
String formatShortDate(DateTime? date) {
  if (date == null) {
    return '--';
  }
  return '${date.day} ${_monthNames[date.month - 1]}';
}

String _pad(int value) => value.toString().padLeft(2, '0');
