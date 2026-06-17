import 'dart:ffi';
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:sqlite3/open.dart';
import 'package:cashthefuckout/core/database/app_database.dart';
import 'package:cashthefuckout/features/funding_periods/data/repositories/funding_period_repository.dart';
import 'package:cashthefuckout/features/funding_periods/data/repositories/allocation_repository.dart';
import 'package:cashthefuckout/features/accounts/data/repositories/account_repository.dart';

void main() {
  setUpAll(() {
    open.overrideFor(OperatingSystem.linux, () => DynamicLibrary.open('libsqlite3.so.0'));
  });

  late AppDatabase db;
  late FundingPeriodRepository periodRepo;
  late AllocationRepository allocationRepo;
  late AccountRepository accountRepo;

  setUp(() {
    db = AppDatabase.forTesting(NativeDatabase.memory());
    periodRepo = FundingPeriodRepository(db);
    allocationRepo = AllocationRepository(db);
    accountRepo = AccountRepository(db);
  });
  tearDown(() async => db.close());

  test('creates and retrieves funding period', () async {
    await periodRepo.create(
      title: 'July - September 2025',
      startDate: DateTime(2025, 7, 1),
      endDate: DateTime(2025, 9, 30),
      totalBudget: 210000,
    );
    final periods = await periodRepo.getAll();
    expect(periods.length, 1);
    expect(periods.first.title, 'July - September 2025');
    expect(periods.first.totalBudget, 210000);
  });

  test('allocate within budget succeeds', () async {
    final periodId = await periodRepo.create(
      title: 'Test Period',
      startDate: DateTime(2025, 7, 1),
      endDate: DateTime(2025, 9, 30),
      totalBudget: 100000,
    );
    final accountId = await accountRepo.create(name: 'BPI', currentBalance: 0);
    await allocationRepo.allocate(
      fundingPeriodId: periodId,
      accountId: accountId,
      amount: 50000,
    );
    final total = await allocationRepo.getTotalAllocated(periodId);
    expect(total, 50000);
  });

  test('allocate exceeding budget throws AllocationExceedsBudgetException', () async {
    final periodId = await periodRepo.create(
      title: 'Test Period',
      startDate: DateTime(2025, 7, 1),
      endDate: DateTime(2025, 9, 30),
      totalBudget: 100000,
    );
    final accountId = await accountRepo.create(name: 'BPI', currentBalance: 0);
    await allocationRepo.allocate(
      fundingPeriodId: periodId,
      accountId: accountId,
      amount: 100000,
    );
    await expectLater(
      () => allocationRepo.allocate(
        fundingPeriodId: periodId,
        accountId: accountId,
        amount: 1,
      ),
      throwsA(isA<AllocationExceedsBudgetException>()),
    );
  });
}
