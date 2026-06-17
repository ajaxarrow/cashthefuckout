import 'package:drift/drift.dart';
import 'package:uuid/uuid.dart';
import 'package:cashthefuckout/core/database/app_database.dart';

class AllocationExceedsBudgetException implements Exception {
  final String message;
  const AllocationExceedsBudgetException(this.message);
  @override
  String toString() => message;
}

class AllocationRepository {
  final AppDatabase _db;
  const AllocationRepository(this._db);

  Future<void> allocate({
    required String fundingPeriodId,
    required String accountId,
    required double amount,
  }) async {
    await _db.transaction(() async {
      final period = await (_db.select(_db.fundingPeriods)
            ..where((t) => t.id.equals(fundingPeriodId)))
          .getSingle();

      final existing = await (_db.select(_db.accountAllocations)
            ..where((t) => t.fundingPeriodId.equals(fundingPeriodId)))
          .get();

      final totalAllocated = existing.fold(0.0, (sum, a) => sum + a.amount);

      if (totalAllocated + amount > period.totalBudget + 0.001) {
        throw AllocationExceedsBudgetException(
          'Cannot allocate ₱${(totalAllocated + amount).toStringAsFixed(0)} — '
          'budget is only ₱${period.totalBudget.toStringAsFixed(0)}. '
          'Are we printing money now?',
        );
      }

      final id = const Uuid().v4();
      final now = DateTime.now().toUtc().toIso8601String();
      await _db.into(_db.accountAllocations).insert(AccountAllocationsCompanion(
        id: Value(id),
        fundingPeriodId: Value(fundingPeriodId),
        accountId: Value(accountId),
        amount: Value(amount),
        createdAt: Value(now),
      ));
    });
  }

  Future<List<AccountAllocation>> getAllocationsForPeriod(String fundingPeriodId) =>
      (_db.select(_db.accountAllocations)
            ..where((t) => t.fundingPeriodId.equals(fundingPeriodId)))
          .get();

  Stream<List<AccountAllocation>> watchAllocationsForPeriod(String fundingPeriodId) =>
      (_db.select(_db.accountAllocations)
            ..where((t) => t.fundingPeriodId.equals(fundingPeriodId)))
          .watch();

  Future<double> getTotalAllocated(String fundingPeriodId) async {
    final allocations = await getAllocationsForPeriod(fundingPeriodId);
    return allocations.fold(0.0, (sum, a) => sum + a.amount);
  }
}
