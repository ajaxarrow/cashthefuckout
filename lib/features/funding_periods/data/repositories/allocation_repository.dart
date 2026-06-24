import 'package:drift/drift.dart';
import 'package:uuid/uuid.dart';
import 'package:cashthefuckout/core/database/app_database.dart';

class AllocationExceedsBudgetException implements Exception {
  final String message;
  const AllocationExceedsBudgetException(this.message);
  @override
  String toString() => message;
}

class DuplicateAccountAllocationException implements Exception {
  final String existingId;
  final double existingAmount;
  const DuplicateAccountAllocationException({
    required this.existingId,
    required this.existingAmount,
  });
}

class AllocationRepository {
  final AppDatabase _db;
  const AllocationRepository(this._db);

  Future<void> allocate({
    required String fundingPeriodId,
    required String accountId,
    required double amount,
  }) async {
    // Only check for PENDING (non-transferred) duplicates
    final duplicate = await (_db.select(_db.accountAllocations)
          ..where((t) =>
              t.fundingPeriodId.equals(fundingPeriodId) &
              t.accountId.equals(accountId) &
              t.isTransferred.equals(false)))
        .getSingleOrNull();
    if (duplicate != null) {
      throw DuplicateAccountAllocationException(
        existingId: duplicate.id,
        existingAmount: duplicate.amount,
      );
    }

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

  Future<void> updateAllocation(String id, double newAmount) async {
    final allocation = await (_db.select(_db.accountAllocations)
          ..where((t) => t.id.equals(id)))
        .getSingle();

    if (allocation.isTransferred) {
      throw Exception('Cannot edit a transferred allocation.');
    }

    final period = await (_db.select(_db.fundingPeriods)
          ..where((t) => t.id.equals(allocation.fundingPeriodId)))
        .getSingle();

    final allAllocations = await getAllocationsForPeriod(allocation.fundingPeriodId);
    final totalOthers = allAllocations
        .where((a) => a.id != id)
        .fold(0.0, (sum, a) => sum + a.amount);

    if (totalOthers + newAmount > period.totalBudget + 0.001) {
      throw AllocationExceedsBudgetException(
        'Updated allocation would exceed budget of ₱${period.totalBudget.toStringAsFixed(0)}.',
      );
    }

    await (_db.update(_db.accountAllocations)..where((t) => t.id.equals(id)))
        .write(AccountAllocationsCompanion(amount: Value(newAmount)));
  }

  Future<void> markAsTransferred(String allocationId, String transferId) =>
      (_db.update(_db.accountAllocations)
            ..where((t) => t.id.equals(allocationId)))
          .write(AccountAllocationsCompanion(
            isTransferred: const Value(true),
            transferId: Value(transferId),
          ));

  Future<void> deleteAllocation(String id) async {
    final row = await (_db.select(_db.accountAllocations)
          ..where((t) => t.id.equals(id)))
        .getSingleOrNull();
    if (row == null || row.isTransferred) {
      throw Exception('Cannot delete a transferred allocation.');
    }
    await (_db.delete(_db.accountAllocations)..where((t) => t.id.equals(id))).go();
  }

  Future<List<AccountAllocation>> getAllocationsForPeriod(String fundingPeriodId) =>
      (_db.select(_db.accountAllocations)
            ..where((t) => t.fundingPeriodId.equals(fundingPeriodId)))
          .get();

  Stream<List<AccountAllocation>> watchAllocationsForPeriod(String fundingPeriodId) =>
      (_db.select(_db.accountAllocations)
            ..where((t) => t.fundingPeriodId.equals(fundingPeriodId)))
          .watch();

  Stream<List<AccountAllocation>> watchAllocationsForAccount(String accountId) =>
      (_db.select(_db.accountAllocations)
            ..where((t) => t.accountId.equals(accountId))
            ..orderBy([(t) => OrderingTerm.desc(t.createdAt)]))
          .watch();

  Future<double> getTotalAllocated(String fundingPeriodId) async {
    final allocations = await getAllocationsForPeriod(fundingPeriodId);
    return allocations.fold<double>(0.0, (sum, a) => sum + a.amount);
  }

  Future<void> allocateCarryover({
    required String fundingPeriodId,
    required String accountId,
    required double amount,
  }) async {
    final id = const Uuid().v4();
    final now = DateTime.now().toUtc().toIso8601String();
    await _db.into(_db.accountAllocations).insert(AccountAllocationsCompanion(
      id: Value(id),
      fundingPeriodId: Value(fundingPeriodId),
      accountId: Value(accountId),
      amount: Value(amount),
      isBalanceCarryover: const Value(true),
      createdAt: Value(now),
    ));
  }
}

