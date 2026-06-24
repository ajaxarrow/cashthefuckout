import 'package:drift/drift.dart';
import 'package:cashthefuckout/core/database/app_database.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:uuid/uuid.dart';

class DebtRepository {
  final AppDatabase _db;
  const DebtRepository(this._db);

  Stream<List<Debt>> watchAll() =>
      (_db.select(_db.debts)..orderBy([(t) => OrderingTerm.desc(t.createdAt)])).watch();

  Stream<List<Debt>> watchUnsettled() => (_db.select(_db.debts)
        ..where((t) => t.isSettled.equals(false))
        ..orderBy([(t) => OrderingTerm.desc(t.createdAt)]))
      .watch();

  Future<void> create({
    required String personName,
    required double amount,
    String? description,
    required bool isOwedByMe,
    String? dueDate,
    bool isFromBankAccount = false,
    String? bankAccountId,
  }) async {
    final now = DateTime.now().toIso8601String();
    await _db.transaction(() async {
      await _db.into(_db.debts).insert(DebtsCompanion(
        id: Value(const Uuid().v4()),
        personName: Value(personName),
        amount: Value(amount),
        description: Value(description),
        isOwedByMe: Value(isOwedByMe),
        dueDate: Value(dueDate),
        isFromBankAccount: Value(isFromBankAccount),
        bankAccountId: Value(bankAccountId),
        createdAt: Value(now),
        updatedAt: Value(now),
      ));

      if (isFromBankAccount && bankAccountId != null) {
        final account = await (_db.select(_db.bankAccounts)
              ..where((t) => t.id.equals(bankAccountId)))
            .getSingleOrNull();
        if (account != null) {
          // THEY OWE ME = I lent from bank (bank decreases)
          // I OWE THEM = I received/borrowed (bank increases)
          final delta = isOwedByMe ? amount : -amount;
          await (_db.update(_db.bankAccounts)
                ..where((t) => t.id.equals(bankAccountId)))
              .write(BankAccountsCompanion(
            currentBalance: Value(account.currentBalance + delta),
          ));
        }
      }
    });
  }

  Future<void> settle(String id) async {
    final now = DateTime.now().toIso8601String();
    await (_db.update(_db.debts)..where((t) => t.id.equals(id)))
        .write(DebtsCompanion(isSettled: const Value(true), updatedAt: Value(now)));
  }

  Future<void> delete(String id) async {
    await (_db.delete(_db.debts)..where((t) => t.id.equals(id))).go();
  }
}

final debtRepositoryProvider = Provider((ref) =>
    DebtRepository(ref.watch(appDatabaseProvider)));
