import 'package:drift/drift.dart';
import 'package:uuid/uuid.dart';
import 'package:cashthefuckout/core/database/app_database.dart';

class FundingSourceTypeRepository {
  final AppDatabase _db;
  const FundingSourceTypeRepository(this._db);

  Future<String> create({required String name}) async {
    final id = const Uuid().v4();
    final now = DateTime.now().toUtc().toIso8601String();
    await _db.into(_db.fundingSourceTypes).insert(FundingSourceTypesCompanion(
      id: Value(id), name: Value(name), createdAt: Value(now),
    ));
    return id;
  }

  Future<List<FundingSourceType>> getAll({bool includeArchived = false}) {
    final q = _db.select(_db.fundingSourceTypes);
    if (!includeArchived) q.where((t) => t.isArchived.equals(false));
    return q.get();
  }

  Stream<List<FundingSourceType>> watchAll({bool includeArchived = false}) {
    final q = _db.select(_db.fundingSourceTypes);
    if (!includeArchived) q.where((t) => t.isArchived.equals(false));
    return q.watch();
  }

  Future<void> archive(String id) =>
      (_db.update(_db.fundingSourceTypes)..where((t) => t.id.equals(id))).write(
        const FundingSourceTypesCompanion(isArchived: Value(true)),
      );

  Future<void> rename(String id, String newName) =>
      (_db.update(_db.fundingSourceTypes)..where((t) => t.id.equals(id))).write(
        FundingSourceTypesCompanion(name: Value(newName)),
      );

  Future<void> hardDelete(String id) =>
      (_db.delete(_db.fundingSourceTypes)..where((t) => t.id.equals(id))).go();
}
