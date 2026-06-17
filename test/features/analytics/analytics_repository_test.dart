import 'dart:ffi';
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:sqlite3/open.dart';
import 'package:cashthefuckout/core/database/app_database.dart';
import 'package:cashthefuckout/features/accounts/data/repositories/account_repository.dart';
import 'package:cashthefuckout/features/analytics/data/repositories/analytics_repository.dart';
import 'package:cashthefuckout/features/categories/data/repositories/category_repository.dart';
import 'package:cashthefuckout/features/expenses/data/repositories/expense_repository.dart';
import 'package:cashthefuckout/features/funding_periods/data/repositories/funding_period_repository.dart';
import 'package:cashthefuckout/features/funding_periods/data/repositories/spending_plan_repository.dart';

void main() {
  setUpAll(() {
    open.overrideFor(
        OperatingSystem.linux, () => DynamicLibrary.open('libsqlite3.so.0'));
  });

  late AppDatabase db;
  late AnalyticsRepository repo;
  late ExpenseRepository expenseRepo;
  late FundingPeriodRepository periodRepo;
  late AccountRepository accountRepo;
  late CategoryRepository categoryRepo;
  late SpendingPlanRepository planRepo;
  late String periodId;
  late String accountId;
  late String categoryId;

  setUp(() async {
    db = AppDatabase.forTesting(NativeDatabase.memory());
    expenseRepo = ExpenseRepository(db);
    periodRepo = FundingPeriodRepository(db);
    accountRepo = AccountRepository(db);
    categoryRepo = CategoryRepository(db);
    planRepo = SpendingPlanRepository(db);
    repo = AnalyticsRepository(
      db: db,
      expenseRepo: expenseRepo,
      periodRepo: periodRepo,
      planRepo: planRepo,
    );

    periodId = await periodRepo.create(
      title: 'Test',
      startDate: DateTime.now().subtract(const Duration(days: 10)),
      endDate: DateTime.now().add(const Duration(days: 80)),
      totalBudget: 210000,
    );
    accountId = await accountRepo.create(name: 'BPI', currentBalance: 0);
    categoryId = await categoryRepo.create(name: 'Groceries');
  });
  tearDown(() async => db.close());

  test('burnRate is totalSpent / days since start', () async {
    // Spend ₱30,000 in 10 days → ~₱3,000/day
    for (var i = 0; i < 10; i++) {
      await expenseRepo.record(
        amount: 3000,
        categoryId: categoryId,
        accountId: accountId,
        fundingPeriodId: periodId,
        expenseDate: DateTime.now().subtract(Duration(days: i)),
      );
    }
    final summary = await repo.summaryForPeriod(periodId);
    expect(summary.burnRate,
        closeTo(3000, 500)); // allow some tolerance for start-date calc
    expect(summary.totalSpent, 30000);
  });

  test('daysUntilBroke is remaining / burnRate', () async {
    for (var i = 0; i < 10; i++) {
      await expenseRepo.record(
        amount: 3000,
        categoryId: categoryId,
        accountId: accountId,
        fundingPeriodId: periodId,
        expenseDate: DateTime.now().subtract(Duration(days: i)),
      );
    }
    final summary = await repo.summaryForPeriod(periodId);
    // remaining ≈ 210000 - 30000 = 180000, burnRate ≈ 3000 → daysUntilBroke ≈ 60
    expect(summary.daysUntilBroke, closeTo(60, 10));
  });

  test('spentByCategory groups expenses correctly', () async {
    await expenseRepo.record(
      amount: 5000,
      categoryId: categoryId,
      accountId: accountId,
      fundingPeriodId: periodId,
      expenseDate: DateTime.now(),
    );
    await expenseRepo.record(
      amount: 3000,
      categoryId: categoryId,
      accountId: accountId,
      fundingPeriodId: periodId,
      expenseDate: DateTime.now(),
    );
    final summary = await repo.summaryForPeriod(periodId);
    expect(summary.spentByCategory[categoryId], 8000);
  });
}
