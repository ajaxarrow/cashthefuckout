import 'package:drift/drift.dart';
import 'package:uuid/uuid.dart';
import 'package:cashthefuckout/core/database/app_database.dart';

class FundingPeriodRepository {
  final AppDatabase _db;
  const FundingPeriodRepository(this._db);

  Future<String> create({
    required String title,
    required DateTime startDate,
    required DateTime endDate,
    required double totalBudget,
    String? notes,
  }) async {
    final id = const Uuid().v4();
    final now = DateTime.now().toUtc().toIso8601String();
    await _db.into(_db.fundingPeriods).insert(FundingPeriodsCompanion(
      id: Value(id),
      title: Value(title),
      startDate: Value(startDate.toUtc().toIso8601String()),
      endDate: Value(endDate.toUtc().toIso8601String()),
      totalBudget: Value(totalBudget),
      notes: Value(notes),
      createdAt: Value(now),
      updatedAt: Value(now),
    ));
    return id;
  }

  Future<List<FundingPeriod>> getAll() => _db.select(_db.fundingPeriods).get();

  Stream<List<FundingPeriod>> watchAll() => _db.select(_db.fundingPeriods).watch();

  Future<FundingPeriod?> getById(String id) =>
      (_db.select(_db.fundingPeriods)..where((t) => t.id.equals(id))).getSingleOrNull();

  Future<FundingPeriod?> getActive() async {
    final now = DateTime.now().toUtc().toIso8601String();
    final q = _db.select(_db.fundingPeriods)
      ..where((t) => t.startDate.isSmallerOrEqualValue(now) & t.endDate.isBiggerOrEqualValue(now))
      ..limit(1);
    return q.getSingleOrNull();
  }
}
