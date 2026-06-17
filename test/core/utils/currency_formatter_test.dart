import 'package:flutter_test/flutter_test.dart';
import 'package:cashthefuckout/core/utils/currency_formatter.dart';

void main() {
  test('formats whole pesos with ₱ symbol', () => expect(formatPHP(2000), '₱2,000'));
  test('formats large amounts with comma', () => expect(formatPHP(210000), '₱210,000'));
}
