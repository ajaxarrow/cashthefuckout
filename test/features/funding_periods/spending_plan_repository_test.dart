import 'dart:ffi';
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:sqlite3/open.dart';
import 'package:cashthefuckout/core/database/app_database.dart';
import 'package:cashthefuckout/features/funding_periods/data/repositories/funding_period_repository.dart';
import 'package:cashthefuckout/features/funding_periods/data/repositories/spending_plan_repository.dart';
import 'package:cashthefuckout/features/categories/data/repositories/category_repository.dart';
import 'package:cashthefuckout/features/accounts/data/repositories/account_repository.dart';

void main() {
  setUpAll(() {
    open.overrideFor(OperatingSystem.linux, () => DynamicLibrary.open('libsqlite3.so.0'));
  });

  late AppDatabase db;
  late FundingPeriodRepository periodRepo;
  late SpendingPlanRepository planRepo;
  late CategoryRepository categoryRepo;
  late AccountRepository accountRepo;

  setUp(() {
    db = AppDatabase.forTesting(NativeDatabase.memory());
    periodRepo = FundingPeriodRepository(db);
    planRepo = SpendingPlanRepository(db);
    categoryRepo = CategoryRepository(db);
    accountRepo = AccountRepository(db);
  });
  tearDown(() async => db.close());

  test('creates spending plan', () async {
    final periodId = await periodRepo.create(
      title: 'Test',
      startDate: DateTime(2025, 7, 1),
      endDate: DateTime(2025, 9, 30),
      totalBudget: 100000,
    );
    final categoryId = await categoryRepo.create(name: 'Groceries');
    await planRepo.createPlan(
      fundingPeriodId: periodId,
      categoryId: categoryId,
      plannedAmount: 7000,
    );
    final plans = await planRepo.getPlansForPeriod(periodId);
    expect(plans.length, 1);
    expect(plans.first.plannedAmount, 7000);
  });

  test('funding category exceeding plan throws CategoryFundingExceedsPlanException', () async {
    final periodId = await periodRepo.create(
      title: 'Test',
      startDate: DateTime(2025, 7, 1),
      endDate: DateTime(2025, 9, 30),
      totalBudget: 100000,
    );
    final categoryId = await categoryRepo.create(name: 'Groceries');
    final accountId = await accountRepo.create(name: 'BPI', currentBalance: 0);
    final planId = await planRepo.createPlan(
      fundingPeriodId: periodId,
      categoryId: categoryId,
      plannedAmount: 7000,
    );
    await expectLater(
      () => planRepo.fundCategory(
        spendingPlanId: planId,
        accountId: accountId,
        amount: 8000,
      ),
      throwsA(isA<CategoryFundingExceedsPlanException>()),
    );
  });
}
