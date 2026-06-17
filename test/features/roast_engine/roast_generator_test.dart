import 'package:flutter_test/flutter_test.dart';
import 'package:cashthefuckout/features/onboarding/domain/entities/user_settings.dart';
import 'package:cashthefuckout/features/roast_engine/domain/entities/roast_context.dart';
import 'package:cashthefuckout/features/roast_engine/domain/usecases/roast_generator.dart';

void main() {
  const gen = RoastGenerator();

  test('generates non-empty roast for food delivery in Taglish', () {
    final roast = gen.forExpense(const RoastContext(
      userName: 'Axl', language: RoastLanguage.taglish,
      intensity: RoastIntensity.nuclear, amount: 500, categoryName: 'Food Delivery',
    ));
    expect(roast, isNotEmpty);
    expect(roast, contains('Axl'));
  });

  test('uses "Boss" fallback when no userName', () {
    final roast = gen.forExpense(const RoastContext(
      userName: null, language: RoastLanguage.english,
      intensity: RoastIntensity.judgmental, amount: 100, categoryName: 'Miscellaneous',
    ));
    expect(roast, contains('Boss'));
  });

  test('generates roast for books in English', () {
    final roast = gen.forExpense(const RoastContext(
      userName: 'Axl', language: RoastLanguage.english,
      intensity: RoastIntensity.judgmental, amount: 2000, categoryName: 'Books',
    ));
    expect(roast, isNotEmpty);
    expect(roast, contains('Axl'));
  });

  test('overspend roast is non-empty for all languages', () {
    for (final lang in RoastLanguage.values) {
      final roast = gen.forOverspend(RoastContext(
        userName: 'Axl', language: lang,
        intensity: RoastIntensity.judgmental, amount: 0, categoryName: 'Groceries',
      ));
      expect(roast, isNotEmpty, reason: 'Failed for language: $lang');
    }
  });

  test('savings roast is non-empty for all languages', () {
    for (final lang in RoastLanguage.values) {
      final roast = gen.forSavings(RoastContext(
        userName: 'Axl', language: lang,
        intensity: RoastIntensity.gentle, amount: 1000, categoryName: 'Savings',
      ));
      expect(roast, isNotEmpty);
    }
  });

  test('monthly report roast contains FAFO score', () {
    final roast = gen.forMonthlyReport(const RoastContext(
      userName: 'Axl', language: RoastLanguage.taglish,
      intensity: RoastIntensity.nuclear, amount: 0, categoryName: '',
    ), fafoScore: 85);
    expect(roast, contains('85'));
    expect(roast, contains('Axl'));
  });

  test('nuclear intensity adds heavier templates for food delivery', () {
    // Nuclear should have a larger pool (more templates) — just verify it's non-empty
    final roast = gen.forExpense(const RoastContext(
      userName: 'Test', language: RoastLanguage.english,
      intensity: RoastIntensity.nuclear, amount: 500, categoryName: 'Food Delivery',
    ));
    expect(roast, isNotEmpty);
  });

  test('withdrawal roast is non-empty', () {
    final roast = gen.forSavingsWithdrawal(const RoastContext(
      userName: 'Axl', language: RoastLanguage.taglish,
      intensity: RoastIntensity.unhinged, amount: 5000, categoryName: 'Savings',
    ));
    expect(roast, isNotEmpty);
  });
}
