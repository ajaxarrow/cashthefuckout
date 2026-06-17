import 'dart:ffi';
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:sqlite3/open.dart';
import 'package:cashthefuckout/core/database/app_database.dart';
import 'package:cashthefuckout/features/accounts/data/repositories/account_repository.dart';
import 'package:cashthefuckout/features/categories/data/repositories/category_repository.dart';
import 'package:cashthefuckout/features/expenses/data/repositories/expense_repository.dart';
import 'package:cashthefuckout/features/expenses/data/repositories/installment_repository.dart';
import 'package:cashthefuckout/features/funding_periods/data/repositories/funding_period_repository.dart';

void main() {
  setUpAll(() {
    open.overrideFor(OperatingSystem.linux, () => DynamicLibrary.open('libsqlite3.so.0'));
  });

  late AppDatabase db;
  late InstallmentRepository repo;
  late ExpenseRepository expenseRepo;
  late FundingPeriodRepository periodRepo;
  late AccountRepository accountRepo;
  late CategoryRepository categoryRepo;
  late String expenseId;

  setUp(() async {
    db = AppDatabase.forTesting(NativeDatabase.memory());
    repo = InstallmentRepository(db);
    expenseRepo = ExpenseRepository(db);
    periodRepo = FundingPeriodRepository(db);
    accountRepo = AccountRepository(db);
    categoryRepo = CategoryRepository(db);

    final periodId = await periodRepo.create(
      title: 'Test', startDate: DateTime(2025, 7, 1), endDate: DateTime(2025, 9, 30), totalBudget: 100000,
    );
    final accountId = await accountRepo.create(name: 'BPI', currentBalance: 0);
    final categoryId = await categoryRepo.create(name: 'Electronics');

    expenseId = await expenseRepo.record(
      amount: 60000, categoryId: categoryId, accountId: accountId,
      fundingPeriodId: periodId, expenseDate: DateTime(2025, 7, 1),
      expenseType: ExpenseType.installment,
    );

    await repo.create(
      expenseId: expenseId,
      productName: 'iPhone',
      totalPrice: 60000,
      downpayment: 0,
      monthlyPayment: 5000,
      totalPayments: 12,
      startDate: DateTime(2025, 7, 1),
    );
  });
  tearDown(() async => db.close());

  test('getByExpenseId returns installment', () async {
    final inst = await repo.getByExpenseId(expenseId);
    expect(inst, isNotNull);
    expect(inst!.productName, 'iPhone');
    expect(inst.remainingBalance, 60000);
    expect(inst.paymentsMade, 0);
  });

  test('recordPayment updates balance and paymentsMade', () async {
    await repo.recordPayment(expenseId);
    final inst = await repo.getByExpenseId(expenseId);
    expect(inst!.paymentsMade, 1);
    expect(inst.remainingBalance, closeTo(55000, 0.01));
    expect(inst.isCompleted, isFalse);
  });

  test('recordPayment marks completed after last payment', () async {
    // Record 11 payments
    for (var i = 0; i < 11; i++) await repo.recordPayment(expenseId);
    // 12th payment completes it
    await repo.recordPayment(expenseId);
    final inst = await repo.getByExpenseId(expenseId);
    expect(inst!.isCompleted, isTrue);
    expect(inst.remainingBalance, 0.0);
    expect(inst.paymentsMade, 12);
  });

  test('getActive excludes completed installments', () async {
    for (var i = 0; i < 12; i++) await repo.recordPayment(expenseId);
    final active = await repo.getActive();
    expect(active, isEmpty);
  });
}
