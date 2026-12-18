import 'package:intl/intl.dart';

enum ByteUnit { bytes, kilobytes, megabytes, gigabytes, terabytes }

/// Human-readable binary size, e.g. `12.3 MB` or `12,3 Mo` in French.
String formatBytes(
  int bytes, {
  String locale = 'en',
  int fractionDigits = 1,
  ByteUnit? unit,
}) {
  var value = bytes.toDouble();
  var power = 0;
  final limit = unit?.index ?? ByteUnit.terabytes.index;
  while (power < limit && (unit != null || value >= 1024)) {
    value /= 1024;
    power++;
  }
  final digits = power == 0 ? 0 : fractionDigits;
  final pattern = digits == 0 ? '0' : '0.${'0' * digits}';
  final language = locale.split(RegExp('[-_]')).first;
  final symbols = switch (language) {
    'fr' => const ['o', 'Ko', 'Mo', 'Go', 'To'],
    'ar' => const ['بايت', 'ك.ب', 'م.ب', 'غ.ب', 'ت.ب'],
    'hi' => const ['बाइट', 'केबी', 'एमबी', 'जीबी', 'टीबी'],
    _ => const ['B', 'KB', 'MB', 'GB', 'TB'],
  };
  // Keep the exact integer value when only the byte count is displayed.
  final number = NumberFormat(
    pattern,
    locale,
  ).format(power == 0 ? bytes : value);
  return '$number ${symbols[power]}';
}
