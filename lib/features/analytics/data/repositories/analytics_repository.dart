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

class SpendingAutopsy {
  final Expense? biggestCrime;
  final String? peakHourBracket;
  final String? firstOverspendCategory;
  final Expense? finalBlow;

  const SpendingAutopsy({
    this.biggestCrime,
    this.peakHourBracket,
    this.firstOverspendCategory,
    this.finalBlow,
  });
}

class LifetimeStats {
  final double totalSpentAllTime;
  final int totalExpensesAllTime;
  final Expense? biggestCrimeEver;
  final FundingPeriod? worstPeriod;
  final FundingPeriod? bestPeriod;
  final int totalPeriodsCount;

  const LifetimeStats({
    required this.totalSpentAllTime,
    required this.totalExpensesAllTime,
    this.biggestCrimeEver,
    this.worstPeriod,
    this.bestPeriod,
    required this.totalPeriodsCount,
  });
}

class VillainBadge {
  final String id;
  final String label;
  final String description;
  final bool unlocked;

  const VillainBadge({
    required this.id,
    required this.label,
    required this.description,
    required this.unlocked,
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

  // ── Spending Autopsy ──────────────────────────────────────────────────────

  Future<SpendingAutopsy> autopsyForPeriod(String periodId) async {
    final period = await _periodRepo.getById(periodId);
    final expenses = await _expenseRepo.getForPeriod(periodId);
    if (expenses.isEmpty || period == null) {
      return const SpendingAutopsy();
    }

    // Biggest single crime
    final biggest = expenses.reduce((a, b) => a.amount > b.amount ? a : b);

    // Peak hour bracket from createdAt (converted to local time)
    final bracketTotals = <String, double>{};
    for (final e in expenses) {
      final bracket = _hourBracket(e.createdAt);
      bracketTotals[bracket] = (bracketTotals[bracket] ?? 0) + e.amount;
    }
    final peakBracket = bracketTotals.isEmpty
        ? null
        : bracketTotals.entries.reduce((a, b) => a.value > b.value ? a : b).key;

    // First category to exceed its plan
    final plans = await _planRepo.getPlansForPeriod(periodId);
    final planMap = {for (final p in plans) p.categoryId: p.plannedAmount};
    final runningByCategory = <String, double>{};
    String? firstOverspend;
    final sortedByDate = [...expenses]..sort((a, b) => a.expenseDate.compareTo(b.expenseDate));
    for (final e in sortedByDate) {
      runningByCategory[e.categoryId] = (runningByCategory[e.categoryId] ?? 0) + e.amount;
      final plan = planMap[e.categoryId];
      if (plan != null && runningByCategory[e.categoryId]! > plan && firstOverspend == null) {
        final cat = await (_db.select(_db.spendingCategories)
              ..where((t) => t.id.equals(e.categoryId)))
            .getSingleOrNull();
        firstOverspend = cat?.name;
      }
    }

    // Final blow: expense that pushed total over budget
    Expense? finalBlow;
    double runningTotal = 0;
    for (final e in sortedByDate) {
      runningTotal += e.amount;
      if (runningTotal > period.totalBudget && finalBlow == null) {
        finalBlow = e;
      }
    }

    return SpendingAutopsy(
      biggestCrime: biggest,
      peakHourBracket: peakBracket,
      firstOverspendCategory: firstOverspend,
      finalBlow: finalBlow,
    );
  }

  // ── Time-of-Day Breakdown ────────────────────────────────────────────────

  Future<Map<String, double>> timeOfDayBreakdown(String periodId) async {
    final expenses = await _expenseRepo.getForPeriod(periodId);
    final result = <String, double>{
      'GRAVEYARD\n(12AM–6AM)': 0,
      'MORNING\n(6AM–12PM)': 0,
      'AFTERNOON\n(12PM–6PM)': 0,
      'PRIME TIME\n(6PM–12AM)': 0,
    };
    for (final e in expenses) {
      final key = _hourBracket(e.createdAt);
      result[key] = (result[key] ?? 0) + e.amount;
    }
    return result;
  }

  Future<String> lifetimePersonalityKey() async {
    final allExpenses = await _db.select(_db.expenses).get();
    if (allExpenses.isEmpty) return 'balanced';
    final byCategory = <String, double>{};
    for (final e in allExpenses) {
      byCategory[e.categoryId] = (byCategory[e.categoryId] ?? 0) + e.amount;
    }
    if (byCategory.isEmpty) return 'balanced';
    final topId = byCategory.entries.reduce((a, b) => a.value > b.value ? a : b).key;
    final cat = await (_db.select(_db.spendingCategories)..where((t) => t.id.equals(topId))).getSingleOrNull();
    if (cat == null) return 'balanced';
    final name = cat.name.toLowerCase();
    if (name.contains('book')) return 'book_goblin';
    if (name.contains('food delivery') || name.contains('delivery')) return 'food_panda_investor';
    if (name.contains('online shopping') || name.contains('shopping')) return 'online_shopaholic';
    if (name.contains('savings')) return 'savings_hoarder';
    if (name.contains('bad decision') || name.contains('luho')) return 'impulse_assassin';
    if (name.contains('groceries') || name.contains('transport')) return 'budget_speedrunner';
    return 'balanced';
  }

  Future<Map<String, double>> lifetimeTimeOfDayBreakdown() async {
    final allExpenses = await _db.select(_db.expenses).get();
    final result = <String, double>{
      'GRAVEYARD\n(12AM–6AM)': 0,
      'MORNING\n(6AM–12PM)': 0,
      'AFTERNOON\n(12PM–6PM)': 0,
      'PRIME TIME\n(6PM–12AM)': 0,
    };
    for (final e in allExpenses) {
      final key = _hourBracket(e.createdAt);
      result[key] = (result[key] ?? 0) + e.amount;
    }
    return result;
  }

  // ── Lifetime Stats ───────────────────────────────────────────────────────

  Future<LifetimeStats> lifetimeStats() async {
    final allExpenses = await (_db.select(_db.expenses)).get();
    final allPeriods = await _periodRepo.getAll();

    final totalSpent = allExpenses.fold(0.0, (s, e) => s + e.amount);
    final biggest = allExpenses.isEmpty
        ? null
        : allExpenses.reduce((a, b) => a.amount > b.amount ? a : b);

    FundingPeriod? worst;
    FundingPeriod? best;
    double worstRatio = 0;
    double bestRatio = double.infinity;

    for (final period in allPeriods) {
      if (period.totalBudget <= 0) continue;
      final spent = allExpenses
          .where((e) => e.fundingPeriodId == period.id)
          .fold(0.0, (s, e) => s + e.amount);
      final ratio = spent / period.totalBudget;
      if (ratio > worstRatio) { worstRatio = ratio; worst = period; }
      if (ratio < bestRatio) { bestRatio = ratio; best = period; }
    }

    return LifetimeStats(
      totalSpentAllTime: totalSpent,
      totalExpensesAllTime: allExpenses.length,
      biggestCrimeEver: biggest,
      worstPeriod: worst,
      bestPeriod: best,
      totalPeriodsCount: allPeriods.length,
    );
  }

  // ── Helpers ───────────────────────────────────────────────────────────────

  static String _hourBracket(String isoTimestamp) {
    final hour = DateTime.tryParse(isoTimestamp)?.toLocal().hour ?? 0;
    if (hour < 6) return 'GRAVEYARD\n(12AM–6AM)';
    if (hour < 12) return 'MORNING\n(6AM–12PM)';
    if (hour < 18) return 'AFTERNOON\n(12PM–6PM)';
    return 'PRIME TIME\n(6PM–12AM)';
  }

  // ── Villain Arc Badge System ─────────────────────────────────────────────

  Future<List<VillainBadge>> computeVillainBadges() async {
    final expenses = await _db.select(_db.expenses).get();
    final periods = await _db.select(_db.fundingPeriods).get();

    // BRAND LOYAL IDIOT — same merchant 3+ times in expense history
    final merchantCounts = <String, int>{};
    for (final e in expenses) {
      if (e.merchant != null && e.merchant!.isNotEmpty) {
        final key = e.merchant!.toLowerCase().trim();
        merchantCounts[key] = (merchantCounts[key] ?? 0) + 1;
      }
    }
    final brandLoyalIdiot = merchantCounts.values.any((c) => c >= 3);

    // TRIPLE THREAT — 3+ expenses on a single calendar day
    final byDay = <String, int>{};
    for (final e in expenses) {
      final day = e.expenseDate.substring(0, 10);
      byDay[day] = (byDay[day] ?? 0) + 1;
    }
    final tripleThreat = byDay.values.any((c) => c >= 3);

    // NIGHT CRIMINAL — 5+ expenses recorded after 10PM local time
    int nightCount = 0;
    for (final e in expenses) {
      final hour = DateTime.tryParse(e.createdAt)?.toLocal().hour ?? 0;
      if (hour >= 22 || hour < 2) nightCount++;
    }
    final nightCriminal = nightCount >= 5;

    // BIG SWINGER — single expense >= ₱5,000
    final bigSwinger = expenses.any((e) => e.amount >= 5000);

    // SERIAL OFFENDER — 20+ expenses total
    final serialOffender = expenses.length >= 20;

    // FREQUENT FLYER — 50+ expenses total
    final frequentFlyer = expenses.length >= 50;

    // CHRONICALLY BROKE — went over budget in any period
    bool chronicallyBroke = false;
    for (final period in periods) {
      if (period.totalBudget <= 0) continue;
      final spent = expenses
          .where((e) => e.fundingPeriodId == period.id)
          .fold(0.0, (s, e) => s + e.amount);
      if (spent > period.totalBudget) { chronicallyBroke = true; break; }
    }

    // THE UNTOUCHABLE — stayed under budget in any period that has expenses
    bool untouchable = false;
    for (final period in periods) {
      if (period.totalBudget <= 0) continue;
      final periodExpenses = expenses.where((e) => e.fundingPeriodId == period.id).toList();
      if (periodExpenses.isEmpty) continue;
      final spent = periodExpenses.fold(0.0, (s, e) => s + e.amount);
      if (spent <= period.totalBudget) { untouchable = true; break; }
    }

    return [
      VillainBadge(id: 'brand_loyal_idiot', label: 'BRAND LOYAL IDIOT', description: 'Hit the same merchant 3+ times. They know you. They love you.', unlocked: brandLoyalIdiot),
      VillainBadge(id: 'triple_threat', label: 'TRIPLE THREAT', description: '3 or more expenses in a single day. Relentless.', unlocked: tripleThreat),
      VillainBadge(id: 'night_criminal', label: 'NIGHT CRIMINAL', description: '5+ expenses logged after 10PM. You know what you\'re doing.', unlocked: nightCriminal),
      VillainBadge(id: 'big_swinger', label: 'BIG SWINGER', description: 'Single expense of ₱5,000 or more. Bold.', unlocked: bigSwinger),
      VillainBadge(id: 'serial_offender', label: 'SERIAL OFFENDER', description: '20+ crimes recorded. You\'re committed.', unlocked: serialOffender),
      VillainBadge(id: 'frequent_flyer', label: 'FREQUENT FLYER', description: '50+ expenses. A natural. A menace.', unlocked: frequentFlyer),
      VillainBadge(id: 'chronically_broke', label: 'CHRONICALLY BROKE', description: 'Went over budget in at least one period. Expected.', unlocked: chronicallyBroke),
      VillainBadge(id: 'untouchable', label: 'THE UNTOUCHABLE', description: 'Stayed within budget for a full period. We\'re shocked.', unlocked: untouchable),
    ];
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
    if (name.contains('online shopping') || name.contains('shopping')) {
      return 'online_shopaholic';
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
