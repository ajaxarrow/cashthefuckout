import 'package:drift/drift.dart';
import 'package:uuid/uuid.dart';
import 'package:cashthefuckout/core/database/app_database.dart';

class AccountRepository {
  final AppDatabase _db;
  const AccountRepository(this._db);

  Future<String> create({
    required String name,
    required double currentBalance,
    String? icon,
    String? color,
    String? notes,
  }) async {
    final id = const Uuid().v4();
    final now = DateTime.now().toUtc().toIso8601String();
    await _db.into(_db.bankAccounts).insert(BankAccountsCompanion(
      id: Value(id),
      name: Value(name),
      currentBalance: Value(currentBalance),
      icon: Value(icon),
      color: Value(color),
      notes: Value(notes),
      createdAt: Value(now),
      updatedAt: Value(now),
    ));
    return id;
  }

  Future<List<BankAccount>> getAll({bool includeArchived = false}) {
    final q = _db.select(_db.bankAccounts);
    if (!includeArchived) q.where((t) => t.isArchived.equals(false));
    return q.get();
  }

  Stream<List<BankAccount>> watchAll({bool includeArchived = false}) {
    final q = _db.select(_db.bankAccounts);
    if (!includeArchived) q.where((t) => t.isArchived.equals(false));
    return q.watch();
  }

  Future<void> updateBalance(String id, double newBalance) =>
      (_db.update(_db.bankAccounts)..where((t) => t.id.equals(id))).write(
        BankAccountsCompanion(
          currentBalance: Value(newBalance),
          updatedAt: Value(DateTime.now().toUtc().toIso8601String()),
        ),
      );

  Future<void> update({
    required String id,
    String? name,
    String? icon,
    String? color,
    String? notes,
  }) => (_db.update(_db.bankAccounts)..where((t) => t.id.equals(id))).write(
      BankAccountsCompanion(
        name: name != null ? Value(name) : const Value.absent(),
        icon: icon != null ? Value(icon) : const Value.absent(),
        color: color != null ? Value(color) : const Value.absent(),
        notes: notes != null ? Value(notes) : const Value.absent(),
        updatedAt: Value(DateTime.now().toUtc().toIso8601String()),
      ));

  Future<void> archive(String id) =>
      (_db.update(_db.bankAccounts)..where((t) => t.id.equals(id))).write(
        BankAccountsCompanion(
          isArchived: const Value(true),
          updatedAt: Value(DateTime.now().toUtc().toIso8601String()),
        ),
      );
}
