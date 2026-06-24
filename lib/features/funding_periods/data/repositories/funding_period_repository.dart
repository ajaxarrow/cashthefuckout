import 'package:drift/drift.dart';
import 'package:uuid/uuid.dart';
import 'package:cashthefuckout/core/database/app_database.dart';

class BudgetBelowAllocationException implements Exception {
  final double totalAllocated;
  const BudgetBelowAllocationException(this.totalAllocated);
}

class OverlappingPeriodException implements Exception {
  const OverlappingPeriodException();
}

class FundingPeriodRepository {
  final AppDatabase _db;
  const FundingPeriodRepository(this._db);

  Future<String> create({
    required String title,
    required DateTime startDate,
    required DateTime endDate,
    required double totalBudget,
    String? notes,
    String? sourceAccountId,
  }) async {
    if (await hasDateOverlap(startDate, endDate)) throw const OverlappingPeriodException();
    final id = const Uuid().v4();
    final now = DateTime.now().toUtc().toIso8601String();
    await _db.into(_db.fundingPeriods).insert(FundingPeriodsCompanion(
      id: Value(id),
      title: Value(title),
      startDate: Value(startDate.toUtc().toIso8601String()),
      endDate: Value(endDate.toUtc().toIso8601String()),
      totalBudget: Value(totalBudget),
      notes: Value(notes),
      sourceAccountId: Value(sourceAccountId),
      createdAt: Value(now),
      updatedAt: Value(now),
    ));
    return id;
  }

  Future<List<FundingPeriod>> getAll() => _db.select(_db.fundingPeriods).get();

  Stream<List<FundingPeriod>> watchAll() => _db.select(_db.fundingPeriods).watch();

  Future<FundingPeriod?> getById(String id) =>
      (_db.select(_db.fundingPeriods)..where((t) => t.id.equals(id))).getSingleOrNull();

  Future<void> updateBudget(String id, double newBudget) async {
    final now = DateTime.now().toUtc().toIso8601String();
    await (_db.update(_db.fundingPeriods)..where((t) => t.id.equals(id))).write(
      FundingPeriodsCompanion(
        totalBudget: Value(newBudget),
        updatedAt: Value(now),
      ),
    );
  }

  Future<FundingPeriod?> getActive() async {
    final now = DateTime.now().toUtc().toIso8601String();
    final q = _db.select(_db.fundingPeriods)
      ..where((t) => t.startDate.isSmallerOrEqualValue(now) & t.endDate.isBiggerOrEqualValue(now))
      ..limit(1);
    return q.getSingleOrNull();
  }

  Future<bool> hasDateOverlap(DateTime start, DateTime end, {String? excludeId}) async {
    final all = await getAll();
    return all.any((p) {
      if (p.id == excludeId) return false;
      final pStart = DateTime.parse(p.startDate);
      final pEnd = DateTime.parse(p.endDate);
      return start.isBefore(pEnd) && end.isAfter(pStart);
    });
  }

  Future<void> editBudget(String id, double newBudget, double totalAllocated) async {
    if (newBudget < totalAllocated) throw BudgetBelowAllocationException(totalAllocated);
    final now = DateTime.now().toUtc().toIso8601String();
    await (_db.update(_db.fundingPeriods)..where((t) => t.id.equals(id))).write(
      FundingPeriodsCompanion(totalBudget: Value(newBudget), updatedAt: Value(now)),
    );
  }
}
