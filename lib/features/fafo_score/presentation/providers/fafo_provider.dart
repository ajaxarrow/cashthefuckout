import 'dart:math';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:cashthefuckout/features/expenses/presentation/providers/expenses_provider.dart';
import 'package:cashthefuckout/features/fafo_score/domain/usecases/fafo_calculator.dart';
import 'package:cashthefuckout/features/funding_periods/presentation/providers/funding_periods_provider.dart';
import 'package:cashthefuckout/features/onboarding/domain/entities/user_settings.dart';

final fafoCalculatorProvider = Provider<FafoCalculator>((_) => const FafoCalculator());

class FafoResult {
  final int score;
  final FafoLevel level;

  const FafoResult({required this.score, required this.level});

  // Language-aware accessors
  String getLabel(RoastLanguage lang) => level.getLabel(lang);
  String getDescription(RoastLanguage lang) => level.getDescription(lang);

  // Backward-compat English getters
  String get label => level.getLabel(RoastLanguage.english);
  String get description => level.getDescription(RoastLanguage.english);
}

// Computes FafoResult for a given funding period ID
final fafoScoreProvider = FutureProvider.family<FafoResult, String>((ref, periodId) async {
  final calc = ref.watch(fafoCalculatorProvider);

  // Get all expenses for the period
  final expenses = await ref.watch(expenseRepositoryProvider).getForPeriod(periodId);

  // Get spending plans for the period
  final plans = await ref.watch(spendingPlanRepositoryProvider).getPlansForPeriod(periodId);

  // Get funding period for total budget
  final period = await ref.watch(fundingPeriodRepositoryProvider).getById(periodId);
  if (period == null || expenses.isEmpty) {
    const score = 0;
    return FafoResult(score: score, level: calc.levelData(score));
  }

  // Savings rate: assume 10% of budget is savings goal; approximate from unspent budget
  final totalSpent = expenses.fold(0.0, (sum, e) => sum + e.amount);
  final savingsRate = ((period.totalBudget - totalSpent) / period.totalBudget).clamp(0.0, 1.0);

  // Budget compliance: categories within plan vs over plan
  final categoriesWithPlan = plans.map((p) => p.categoryId).toSet();
  int overspendCount = 0;
  for (final plan in plans) {
    final spent = expenses
        .where((e) => e.categoryId == plan.categoryId)
        .fold(0.0, (sum, e) => sum + e.amount);
    if (spent > plan.plannedAmount) overspendCount++;
  }
  final budgetComplianceRate = plans.isEmpty
      ? 1.0
      : ((plans.length - overspendCount) / plans.length).clamp(0.0, 1.0);

  // Impulse count: expenses tagged with impulse-related tag names
  // (approximated by checking tag count via ExpenseTags table)
  final expenseRepo = ref.watch(expenseRepositoryProvider);
  int impulsePurchaseCount = 0;
  for (final expense in expenses.take(50)) { // limit to avoid N+1 on large datasets
    final tagIds = await expenseRepo.getTagsForExpense(expense.id);
    // Count expenses with any tag as "tracked" impulse indicator
    if (tagIds.isNotEmpty) impulsePurchaseCount++;
  }

  // Spending variance: standard deviation of weekly spend as ratio to mean
  // Simplified: ratio of max-category-spend to total spend (spread indicator)
  double spendingVariance = 0.0;
  if (categoriesWithPlan.isNotEmpty && totalSpent > 0) {
    final categorySpends = <double>[];
    for (final catId in categoriesWithPlan) {
      final catSpend = expenses.where((e) => e.categoryId == catId).fold(0.0, (s, e) => s + e.amount);
      categorySpends.add(catSpend);
    }
    final mean = totalSpent / categorySpends.length;
    final variance = categorySpends.map((s) => (s - mean) * (s - mean)).fold(0.0, (a, b) => a + b) / categorySpends.length;
    final stdDev = sqrt(variance);
    spendingVariance = (stdDev / (mean > 0 ? mean : 1)).clamp(0.0, 1.0);
  }

  final score = calc.calculate(FafoInput(
    savingsRate: savingsRate,
    budgetComplianceRate: budgetComplianceRate,
    impulsePurchaseCount: impulsePurchaseCount.clamp(0, 10),
    savingsWithdrawalCount: 0, // withdrawal detection needs dedicated tracking
    overspendCount: overspendCount,
    spendingVariance: spendingVariance,
  ));

  return FafoResult(score: score, level: calc.levelData(score));
});
