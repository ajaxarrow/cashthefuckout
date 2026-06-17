import 'package:cashthefuckout/core/database/app_database.dart';
import 'package:cashthefuckout/features/expenses/data/repositories/expense_repository.dart';
import 'package:cashthefuckout/features/funding_periods/data/repositories/funding_period_repository.dart';
import 'package:cashthefuckout/features/funding_periods/data/repositories/spending_plan_repository.dart';

class PeriodSummary {
  final double totalBudget;
  final double totalSpent;
  final double remaining;
  final double burnRate;     // pesos per day
  final int daysUntilBroke;
  final Map<String, double> spentByCategory; // categoryId → amount

  const PeriodSummary({
    required this.totalBudget,
    required this.totalSpent,
    required this.remaining,
    required this.burnRate,
    required this.daysUntilBroke,
    required this.spentByCategory,
  });
}

class AnalyticsRepository {
  final AppDatabase _db;
  final ExpenseRepository _expenseRepo;
  final FundingPeriodRepository _periodRepo;
  final SpendingPlanRepository _planRepo;

  const AnalyticsRepository({
    required AppDatabase db,
    required ExpenseRepository expenseRepo,
    required FundingPeriodRepository periodRepo,
    required SpendingPlanRepository planRepo,
  })  : _db = db,
        _expenseRepo = expenseRepo,
        _periodRepo = periodRepo,
        _planRepo = planRepo;

  Future<PeriodSummary> summaryForPeriod(String periodId) async {
    final period = await _periodRepo.getById(periodId);
    if (period == null) {
      return const PeriodSummary(
        totalBudget: 0,
        totalSpent: 0,
        remaining: 0,
        burnRate: 0,
        daysUntilBroke: 9999,
        spentByCategory: {},
      );
    }

    final expenses = await _expenseRepo.getForPeriod(periodId);
    final totalSpent = expenses.fold(0.0, (sum, e) => sum + e.amount);
    final remaining = period.totalBudget - totalSpent;

    // Build category spend map
    final spentByCategory = <String, double>{};
    for (final expense in expenses) {
      spentByCategory[expense.categoryId] =
          (spentByCategory[expense.categoryId] ?? 0) + expense.amount;
    }

    // Burn rate: totalSpent / daysSinceStart (min 1 day to avoid division by zero)
    final startDate = DateTime.parse(period.startDate);
    final now = DateTime.now().toUtc();
    final daysSinceStart = now.difference(startDate).inDays.clamp(1, 9999);
    final burnRate = totalSpent / daysSinceStart;

    // Days until broke
    final daysUntilBroke =
        burnRate > 0 ? (remaining / burnRate).floor().clamp(0, 9999) : 9999;

    return PeriodSummary(
      totalBudget: period.totalBudget,
      totalSpent: totalSpent,
      remaining: remaining,
      burnRate: burnRate,
      daysUntilBroke: daysUntilBroke,
      spentByCategory: spentByCategory,
    );
  }

  // Returns one of 5 personality keys based on top spending category
  Future<String> financialPersonalityKey(String periodId) async {
    final summary = await summaryForPeriod(periodId);
    if (summary.spentByCategory.isEmpty) return 'balanced';

    final topCategoryId = summary.spentByCategory.entries
        .reduce((a, b) => a.value > b.value ? a : b)
        .key;

    // Look up category name
    final categories = await (_db.select(_db.spendingCategories)
          ..where((t) => t.id.equals(topCategoryId)))
        .getSingleOrNull();

    if (categories == null) return 'balanced';
    final name = categories.name.toLowerCase();

    if (name.contains('book')) return 'book_goblin';
    if (name.contains('food delivery') || name.contains('delivery')) {
      return 'food_panda_investor';
    }
    if (name.contains('savings')) return 'savings_hoarder';
    if (name.contains('bad decision') || name.contains('luho')) {
      return 'impulse_assassin';
    }
    if (name.contains('groceries') || name.contains('transport')) {
      return 'budget_speedrunner';
    }
    return 'balanced';
  }
}
