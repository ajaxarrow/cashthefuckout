import 'package:flutter_test/flutter_test.dart';
import 'package:cashthefuckout/features/fafo_score/domain/usecases/fafo_calculator.dart';

void main() {
  const calc = FafoCalculator();

  test('perfect saver scores below 20', () {
    final score = calc.calculate(const FafoInput(
      savingsRate: 0.30,
      budgetComplianceRate: 1.0,
      impulsePurchaseCount: 0,
      savingsWithdrawalCount: 0,
      overspendCount: 0,
      spendingVariance: 0.1,
    ));
    expect(score, lessThan(20));
  });

  test('chronic disaster scores above 80', () {
    final score = calc.calculate(const FafoInput(
      savingsRate: 0.0,
      budgetComplianceRate: 0.2,
      impulsePurchaseCount: 15,
      savingsWithdrawalCount: 3,
      overspendCount: 8,
      spendingVariance: 0.9,
    ));
    expect(score, greaterThan(80));
  });

  test('score is always 0–100', () {
    final score = calc.calculate(const FafoInput(
      savingsRate: 1.0,
      budgetComplianceRate: 1.0,
      impulsePurchaseCount: 0,
      savingsWithdrawalCount: 0,
      overspendCount: 0,
      spendingVariance: 0.0,
    ));
    expect(score, inInclusiveRange(0, 100));
  });

  test('levelLabel returns correct string for each tier', () {
    expect(calc.levelLabel(10), 'Financial Monk');
    expect(calc.levelLabel(30), 'Functioning Adult');
    expect(calc.levelLabel(50), 'Questionable');
    expect(calc.levelLabel(70), 'Financial Menace');
    expect(calc.levelLabel(90), 'Absolute Goblin');
  });

  test('levelLabel boundary: 20 is Financial Monk', () {
    expect(calc.levelLabel(20), 'Financial Monk');
  });

  test('levelLabel boundary: 21 is Functioning Adult', () {
    expect(calc.levelLabel(21), 'Functioning Adult');
  });
}
