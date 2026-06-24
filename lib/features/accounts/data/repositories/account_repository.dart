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
    bool isSavingsAccount = false,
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
      isSavingsAccount: Value(isSavingsAccount),
      createdAt: Value(now),
      updatedAt: Value(now),
    ));
    return id;
  }

  Future<BankAccount?> getById(String id) =>
      (_db.select(_db.bankAccounts)..where((t) => t.id.equals(id))).getSingleOrNull();

  Future<List<BankAccount>> getAll({bool includeArchived = false}) {
    final q = _db.select(_db.bankAccounts);
    if (!includeArchived) q.where((t) => t.isArchived.equals(false));
    return q.get();
  }

  Stream<List<BankAccount>> watchAll({bool includeArchived = false}) {
    final q = _db.select(_db.bankAccounts)
      ..orderBy([
        (t) => OrderingTerm.asc(t.sortOrder),
        (t) => OrderingTerm.asc(t.createdAt),
      ]);
    if (!includeArchived) q.where((t) => t.isArchived.equals(false));
    return q.watch();
  }

  Future<void> updateSortOrder(List<String> orderedIds) async {
    final now = DateTime.now().toUtc().toIso8601String();
    for (var i = 0; i < orderedIds.length; i++) {
      await (_db.update(_db.bankAccounts)..where((t) => t.id.equals(orderedIds[i])))
          .write(BankAccountsCompanion(sortOrder: Value(i), updatedAt: Value(now)));
    }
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
    bool? isSavingsAccount,
  }) => (_db.update(_db.bankAccounts)..where((t) => t.id.equals(id))).write(
      BankAccountsCompanion(
        name: name != null ? Value(name) : const Value.absent(),
        icon: icon != null ? Value(icon) : const Value.absent(),
        color: color != null ? Value(color) : const Value.absent(),
        notes: notes != null ? Value(notes) : const Value.absent(),
        isSavingsAccount: isSavingsAccount != null ? Value(isSavingsAccount) : const Value.absent(),
        updatedAt: Value(DateTime.now().toUtc().toIso8601String()),
      ));

  Future<void> archive(String id) =>
      (_db.update(_db.bankAccounts)..where((t) => t.id.equals(id))).write(
        BankAccountsCompanion(
          isArchived: const Value(true),
          updatedAt: Value(DateTime.now().toUtc().toIso8601String()),
        ),
      );

  Future<double> computeEffectiveBalance(String accountId) async {
    final account = await (_db.select(_db.bankAccounts)
          ..where((t) => t.id.equals(accountId)))
        .getSingleOrNull();
    if (account == null) return 0;

    final expenses = await (_db.select(_db.expenses)
          ..where((t) => t.accountId.equals(accountId)))
        .get();
    final savingsIn = await (_db.select(_db.expenses)
          ..where((t) => t.savingsTargetAccountId.equals(accountId)))
        .get();

    return account.currentBalance -
        expenses.fold(0.0, (s, e) => s + e.amount) +
        savingsIn.fold(0.0, (s, e) => s + e.amount);
  }
}
