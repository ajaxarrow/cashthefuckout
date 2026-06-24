import 'dart:ffi';
import 'package:drift/drift.dart' show Value;
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:sqlite3/open.dart';
import 'package:cashthefuckout/core/database/app_database.dart';
import 'package:cashthefuckout/features/accounts/data/repositories/account_repository.dart';
import 'package:cashthefuckout/features/categories/data/repositories/category_repository.dart';
import 'package:cashthefuckout/features/expenses/data/repositories/expense_repository.dart';
import 'package:cashthefuckout/features/funding_periods/data/repositories/funding_period_repository.dart';
import 'package:cashthefuckout/features/funding_periods/data/repositories/spending_plan_repository.dart';

void main() {
  setUpAll(() {
    open.overrideFor(OperatingSystem.linux, () => DynamicLibrary.open('libsqlite3.so.0'));
  });

  late AppDatabase db;
  late ExpenseRepository repo;
  late FundingPeriodRepository periodRepo;
  late AccountRepository accountRepo;
  late CategoryRepository categoryRepo;
  late SpendingPlanRepository planRepo;
  late String periodId;
  late String accountId;
  late String categoryId;

  setUp(() async {
    db = AppDatabase.forTesting(NativeDatabase.memory());
    repo = ExpenseRepository(db);
    periodRepo = FundingPeriodRepository(db);
    accountRepo = AccountRepository(db);
    categoryRepo = CategoryRepository(db);
    planRepo = SpendingPlanRepository(db);

    periodId = await periodRepo.create(
      title: 'Test Period', startDate: DateTime(2025, 7, 1), endDate: DateTime(2025, 9, 30), totalBudget: 210000,
    );
    accountId = await accountRepo.create(name: 'BPI', currentBalance: 50000);
    categoryId = await categoryRepo.create(name: 'Groceries');
  });
  tearDown(() async => db.close());

  test('records expense and retrieves for period', () async {
    await repo.record(
      amount: 2000, categoryId: categoryId, accountId: accountId,
      fundingPeriodId: periodId, expenseDate: DateTime(2025, 7, 5),
    );
    final expenses = await repo.getForPeriod(periodId);
    expect(expenses.length, 1);
    expect(expenses.first.amount, 2000);
  });

  test('validateExpense returns ok when within budget', () async {
    await planRepo.createPlan(fundingPeriodId: periodId, categoryId: categoryId, plannedAmount: 7000);
    final result = await repo.validateExpense(
      amount: 2000, categoryId: categoryId, fundingPeriodId: periodId,
    );
    expect(result.exceedsBudget, isFalse);
    expect(result.remaining, closeTo(5000, 0.01));
  });

  test('validateExpense warns when over budget', () async {
    await planRepo.createPlan(fundingPeriodId: periodId, categoryId: categoryId, plannedAmount: 7000);
    final result = await repo.validateExpense(
      amount: 10000, categoryId: categoryId, fundingPeriodId: periodId,
    );
    expect(result.exceedsBudget, isTrue);
    expect(result.message, isNotEmpty);
  });

  test('validateExpense returns ok with no plan (no budget constraint)', () async {
    final result = await repo.validateExpense(
      amount: 999999, categoryId: categoryId, fundingPeriodId: periodId,
    );
    expect(result.exceedsBudget, isFalse);
  });

  test('records expense with tags', () async {
    await db.into(db.spendingTags).insert(
      SpendingTagsCompanion(
        id: const Value('tag-1'), name: const Value('Impulse'), createdAt: Value(DateTime.now().toUtc().toIso8601String()),
      ),
    );
    await repo.record(
      amount: 500, categoryId: categoryId, accountId: accountId,
      fundingPeriodId: periodId, expenseDate: DateTime(2025, 7, 6),
      tagIds: ['tag-1'],
    );
    final expenses = await repo.getForPeriod(periodId);
    final tags = await repo.getTagsForExpense(expenses.first.id);
    expect(tags, contains('tag-1'));
  });
}
