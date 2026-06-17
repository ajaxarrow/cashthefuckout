import 'package:drift/drift.dart';
import 'package:uuid/uuid.dart';
import 'package:cashthefuckout/core/database/app_database.dart';

class CategoryRepository {
  final AppDatabase _db;
  const CategoryRepository(this._db);

  Future<String> create({required String name, String? icon, String? color}) async {
    final id = const Uuid().v4();
    final now = DateTime.now().toUtc().toIso8601String();
    await _db.into(_db.spendingCategories).insert(SpendingCategoriesCompanion(
      id: Value(id), name: Value(name), icon: Value(icon), color: Value(color), createdAt: Value(now),
    ));
    return id;
  }

  Future<List<SpendingCategory>> getAll({bool includeArchived = false}) {
    final q = _db.select(_db.spendingCategories);
    if (!includeArchived) q.where((t) => t.isArchived.equals(false));
    return q.get();
  }

  Stream<List<SpendingCategory>> watchAll({bool includeArchived = false}) {
    final q = _db.select(_db.spendingCategories);
    if (!includeArchived) q.where((t) => t.isArchived.equals(false));
    return q.watch();
  }

  Future<void> archive(String id) =>
      (_db.update(_db.spendingCategories)..where((t) => t.id.equals(id))).write(
        const SpendingCategoriesCompanion(isArchived: Value(true)),
      );
}
