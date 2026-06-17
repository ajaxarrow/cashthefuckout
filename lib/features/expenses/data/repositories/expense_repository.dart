import 'package:drift/drift.dart';
import 'package:uuid/uuid.dart';
import 'package:cashthefuckout/core/database/app_database.dart';
import 'package:cashthefuckout/features/expenses/domain/entities/smart_validation_result.dart';

class ExpenseRepository {
  final AppDatabase _db;
  const ExpenseRepository(this._db);

  // Validates without blocking. Returns a result indicating whether the
  // expense would exceed the spending plan for this category+period.
  Future<SmartValidationResult> validateExpense({
    required double amount,
    required String categoryId,
    required String fundingPeriodId,
  }) async {
    // Find the spending plan for this category in this period
    final plans = await (_db.select(_db.spendingPlans)
          ..where((t) =>
              t.fundingPeriodId.equals(fundingPeriodId) &
              t.categoryId.equals(categoryId)))
        .get();

    if (plans.isEmpty) {
      return const SmartValidationResult(
        exceedsBudget: false,
        message: 'No spending plan for this category.',
        remaining: double.infinity,
      );
    }

    final plannedAmount = plans.first.plannedAmount;

    // Sum existing expenses for this category+period
    final existing = await (_db.select(_db.expenses)
          ..where((t) =>
              t.fundingPeriodId.equals(fundingPeriodId) &
              t.categoryId.equals(categoryId)))
        .get();

    final totalSpent = existing.fold(0.0, (sum, e) => sum + e.amount);
    final remaining = plannedAmount - totalSpent;

    if (totalSpent + amount > plannedAmount) {
      return SmartValidationResult(
        exceedsBudget: true,
        message: 'You\'re ₱${(totalSpent + amount - plannedAmount).toStringAsFixed(0)} '
            'over your ₱${plannedAmount.toStringAsFixed(0)} budget for this category. '
            'Classic.',
        remaining: remaining,
      );
    }

    return SmartValidationResult.ok(remaining - amount);
  }

  Future<String> record({
    required double amount,
    required String categoryId,
    required String accountId,
    required String fundingPeriodId,
    required DateTime expenseDate,
    String? fundingSourceTypeId,
    String? notes,
    String? receiptImagePath,
    ExpenseType expenseType = ExpenseType.oneTime,
    List<String> tagIds = const [],
  }) async {
    final id = const Uuid().v4();
    final now = DateTime.now().toUtc().toIso8601String();

    await _db.transaction(() async {
      await _db.into(_db.expenses).insert(ExpensesCompanion(
        id: Value(id),
        amount: Value(amount),
        categoryId: Value(categoryId),
        accountId: Value(accountId),
        fundingPeriodId: Value(fundingPeriodId),
        fundingSourceTypeId: Value(fundingSourceTypeId),
        notes: Value(notes),
        receiptImagePath: Value(receiptImagePath),
        expenseDate: Value(expenseDate.toUtc().toIso8601String()),
        expenseType: Value(expenseType),
        createdAt: Value(now),
        updatedAt: Value(now),
      ));

      for (final tagId in tagIds) {
        await _db.into(_db.expenseTags).insert(ExpenseTagsCompanion(
          expenseId: Value(id),
          tagId: Value(tagId),
        ));
      }
    });

    return id;
  }

  Future<List<Expense>> getForPeriod(String fundingPeriodId) =>
      (_db.select(_db.expenses)
            ..where((t) => t.fundingPeriodId.equals(fundingPeriodId))
            ..orderBy([(t) => OrderingTerm.desc(t.expenseDate)]))
          .get();

  Stream<List<Expense>> watchForPeriod(String fundingPeriodId) =>
      (_db.select(_db.expenses)
            ..where((t) => t.fundingPeriodId.equals(fundingPeriodId))
            ..orderBy([(t) => OrderingTerm.desc(t.expenseDate)]))
          .watch();

  Future<List<Expense>> getForDateRange(DateTime start, DateTime end) =>
      (_db.select(_db.expenses)
            ..where((t) =>
                t.expenseDate.isBiggerOrEqualValue(start.toUtc().toIso8601String()) &
                t.expenseDate.isSmallerOrEqualValue(end.toUtc().toIso8601String()))
            ..orderBy([(t) => OrderingTerm.desc(t.expenseDate)]))
          .get();

  Future<List<String>> getTagsForExpense(String expenseId) async {
    final rows = await (_db.select(_db.expenseTags)
          ..where((t) => t.expenseId.equals(expenseId)))
        .get();
    return rows.map((r) => r.tagId).toList();
  }
}
