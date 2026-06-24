import 'package:drift/drift.dart';
import 'package:uuid/uuid.dart';
import 'package:cashthefuckout/core/database/app_database.dart';

class CategoryFundingExceedsPlanException implements Exception {
  final String message;
  const CategoryFundingExceedsPlanException(this.message);
  @override
  String toString() => message;
}

class DuplicateSpendingPlanException implements Exception {
  final String existingId;
  final double existingAmount;
  const DuplicateSpendingPlanException({
    required this.existingId,
    required this.existingAmount,
  });
}

class SpendingPlanRepository {
  final AppDatabase _db;
  const SpendingPlanRepository(this._db);

  Future<String> createPlan({
    required String fundingPeriodId,
    required String categoryId,
    required double plannedAmount,
  }) async {
    // Check for duplicate before insert
    final duplicate = await (_db.select(_db.spendingPlans)
          ..where((t) =>
              t.fundingPeriodId.equals(fundingPeriodId) &
              t.categoryId.equals(categoryId)))
        .getSingleOrNull();
    if (duplicate != null) {
      throw DuplicateSpendingPlanException(
        existingId: duplicate.id,
        existingAmount: duplicate.plannedAmount,
      );
    }

    final id = const Uuid().v4();
    final now = DateTime.now().toUtc().toIso8601String();
    await _db.into(_db.spendingPlans).insert(SpendingPlansCompanion(
      id: Value(id),
      fundingPeriodId: Value(fundingPeriodId),
      categoryId: Value(categoryId),
      plannedAmount: Value(plannedAmount),
      createdAt: Value(now),
      updatedAt: Value(now),
    ));
    return id;
  }

  Future<void> updatePlan(String id, double newAmount) async {
    final now = DateTime.now().toUtc().toIso8601String();
    await (_db.update(_db.spendingPlans)..where((t) => t.id.equals(id))).write(
      SpendingPlansCompanion(
        plannedAmount: Value(newAmount),
        updatedAt: Value(now),
      ),
    );
  }

  Future<void> deletePlan(String id) =>
      (_db.delete(_db.spendingPlans)..where((t) => t.id.equals(id))).go();

  Future<List<SpendingPlan>> getPlansForPeriod(String fundingPeriodId) =>
      (_db.select(_db.spendingPlans)
            ..where((t) => t.fundingPeriodId.equals(fundingPeriodId)))
          .get();

  Stream<List<SpendingPlan>> watchPlansForPeriod(String fundingPeriodId) =>
      (_db.select(_db.spendingPlans)
            ..where((t) => t.fundingPeriodId.equals(fundingPeriodId)))
          .watch();

  Future<void> fundCategory({
    required String spendingPlanId,
    required String accountId,
    required double amount,
  }) async {
    await _db.transaction(() async {
      final plan = await (_db.select(_db.spendingPlans)
            ..where((t) => t.id.equals(spendingPlanId)))
          .getSingle();

      final existing = await (_db.select(_db.categoryFundingSources)
            ..where((t) => t.spendingPlanId.equals(spendingPlanId)))
          .get();

      final totalFunded = existing.fold(0.0, (sum, f) => sum + f.amount);

      if (totalFunded + amount > plan.plannedAmount + 0.001) {
        throw CategoryFundingExceedsPlanException(
          'Cannot fund ₱${(totalFunded + amount).toStringAsFixed(0)} — '
          'this category plan is only ₱${plan.plannedAmount.toStringAsFixed(0)}. '
          'Your math is not mathing.',
        );
      }

      final id = const Uuid().v4();
      await _db.into(_db.categoryFundingSources).insert(CategoryFundingSourcesCompanion(
        id: Value(id),
        spendingPlanId: Value(spendingPlanId),
        accountId: Value(accountId),
        amount: Value(amount),
      ));
    });
  }

  Future<List<CategoryFundingSource>> getFundingForPlan(String spendingPlanId) =>
      (_db.select(_db.categoryFundingSources)
            ..where((t) => t.spendingPlanId.equals(spendingPlanId)))
          .get();
}
