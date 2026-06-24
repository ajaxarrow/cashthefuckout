import 'package:drift/drift.dart';
import 'package:uuid/uuid.dart';
import 'package:cashthefuckout/core/database/app_database.dart';

class TagRepository {
  final AppDatabase _db;
  const TagRepository(this._db);

  Future<String> create({required String name, String? color}) async {
    final id = const Uuid().v4();
    final now = DateTime.now().toUtc().toIso8601String();
    await _db.into(_db.spendingTags).insert(SpendingTagsCompanion(
      id: Value(id), name: Value(name), color: Value(color), createdAt: Value(now),
    ));
    return id;
  }

  Future<void> update(String id, String name) =>
      (_db.update(_db.spendingTags)..where((t) => t.id.equals(id))).write(
        SpendingTagsCompanion(name: Value(name)),
      );

  Future<void> hardDelete(String id) =>
      (_db.delete(_db.spendingTags)..where((t) => t.id.equals(id))).go();

  Future<List<SpendingTag>> getAll({bool includeArchived = false}) {
    final q = _db.select(_db.spendingTags);
    if (!includeArchived) q.where((t) => t.isArchived.equals(false));
    return q.get();
  }

  Stream<List<SpendingTag>> watchAll({bool includeArchived = false}) {
    final q = _db.select(_db.spendingTags);
    if (!includeArchived) q.where((t) => t.isArchived.equals(false));
    return q.watch();
  }

  Future<void> archive(String id) =>
      (_db.update(_db.spendingTags)..where((t) => t.id.equals(id))).write(
        const SpendingTagsCompanion(isArchived: Value(true)),
      );
}
