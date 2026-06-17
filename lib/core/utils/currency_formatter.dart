import 'package:intl/intl.dart';

final _phpFmt = NumberFormat.currency(locale: 'en_PH', symbol: '₱', decimalDigits: 0);

String formatPHP(double amount) => _phpFmt.format(amount);
