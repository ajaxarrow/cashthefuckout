import 'package:intl/intl.dart';

final _phpFmt = NumberFormat.currency(locale: 'en_PH', symbol: '₱', decimalDigits: 2);
final _dateFmt = DateFormat('MMMM d, yyyy');
final _timeFmt = DateFormat('h:mm a');
final _dateTimeFmt = DateFormat("MMMM d, yyyy 'at' h:mm a");

String formatPHP(double amount) => _phpFmt.format(amount);

/// Formats a double for use in text field controllers — shows up to 2 decimal
/// places but strips trailing zeros (e.g. 100.0 → "100", 50.50 → "50.5").
String toAmountStr(double v) {
  final s = v.toStringAsFixed(2);
  if (s.endsWith('.00')) return s.substring(0, s.length - 3);
  if (s.endsWith('0')) return s.substring(0, s.length - 1);
  return s;
}

/// "July 6, 2026" — parses an ISO date string (date-only or full datetime).
String formatDate(String isoDate) {
  try {
    final dt = DateTime.parse(isoDate);
    return _dateFmt.format(dt.isUtc ? dt.toLocal() : dt);
  } catch (_) {
    return isoDate.length >= 10 ? isoDate.substring(0, 10) : isoDate;
  }
}

/// "8:30 PM" — parses a full ISO datetime string.
String formatTimeOnly(String isoDateTime) {
  try {
    final dt = DateTime.parse(isoDateTime);
    return _timeFmt.format(dt.isUtc ? dt.toLocal() : dt);
  } catch (_) {
    return '';
  }
}

/// "July 6, 2026 at 8:30 PM" — parses a full ISO datetime string.
String formatDateTimeLocal(String isoDateTime) {
  try {
    final dt = DateTime.parse(isoDateTime);
    return _dateTimeFmt.format(dt.isUtc ? dt.toLocal() : dt);
  } catch (_) {
    return formatDate(isoDateTime);
  }
}
