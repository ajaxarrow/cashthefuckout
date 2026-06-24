import 'package:drift/drift.dart';
import 'package:cashthefuckout/core/database/app_database.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:uuid/uuid.dart';

class TransferRepository {
  final AppDatabase _db;
  const TransferRepository(this._db);

  Stream<List<Transfer>> watchAll() =>
      (_db.select(_db.transfers)
            ..orderBy([(t) => OrderingTerm.desc(t.createdAt)]))
          .watch();

  Future<String> createAccountTransfer({
    required String fromId,
    required String toId,
    required String fromName,
    required String toName,
    required double amount,
    String? notes,
    required String transferDate,
  }) async {
    final newId = const Uuid().v4();
    await _db.transaction(() async {
      final now = DateTime.now().toIso8601String();

      await (_db.update(_db.bankAccounts)..where((t) => t.id.equals(fromId)))
          .write(BankAccountsCompanion(
        currentBalance: Value(await _getAccountBalance(fromId) - amount),
        updatedAt: Value(now),
      ));

      await (_db.update(_db.bankAccounts)..where((t) => t.id.equals(toId)))
          .write(BankAccountsCompanion(
        currentBalance: Value(await _getAccountBalance(toId) + amount),
        updatedAt: Value(now),
      ));

      await _db.into(_db.transfers).insert(TransfersCompanion(
        id: Value(newId),
        transferType: const Value('account'),
        fromId: Value(fromId),
        toId: Value(toId),
        fromName: Value(fromName),
        toName: Value(toName),
        amount: Value(amount),
        notes: Value(notes),
        transferDate: Value(transferDate),
        createdAt: Value(now),
      ));
    });
    return newId;
  }

  Future<void> createBudgetTransfer({
    required String fromId,
    required String toId,
    required String fromName,
    required String toName,
    required double amount,
    String? notes,
    required String transferDate,
  }) async {
    await _db.transaction(() async {
      final now = DateTime.now().toIso8601String();

      await (_db.update(_db.spendingPlans)..where((t) => t.id.equals(fromId)))
          .write(SpendingPlansCompanion(
        plannedAmount: Value(await _getPlanAmount(fromId) - amount),
        updatedAt: Value(now),
      ));

      await (_db.update(_db.spendingPlans)..where((t) => t.id.equals(toId)))
          .write(SpendingPlansCompanion(
        plannedAmount: Value(await _getPlanAmount(toId) + amount),
        updatedAt: Value(now),
      ));

      await _db.into(_db.transfers).insert(TransfersCompanion(
        id: Value(const Uuid().v4()),
        transferType: const Value('budget'),
        fromId: Value(fromId),
        toId: Value(toId),
        fromName: Value(fromName),
        toName: Value(toName),
        amount: Value(amount),
        notes: Value(notes),
        transferDate: Value(transferDate),
        createdAt: Value(now),
      ));
    });
  }

  Future<void> logDeposit({
    required String toId,
    required String toName,
    required double amount,
  }) async {
    final now = DateTime.now().toIso8601String();
    await _db.into(_db.transfers).insert(TransfersCompanion(
      id: Value(const Uuid().v4()),
      transferType: const Value('deposit'),
      fromId: const Value(''),
      toId: Value(toId),
      fromName: const Value('External'),
      toName: Value(toName),
      amount: Value(amount),
      notes: const Value('Deposit'),
      transferDate: Value(now.substring(0, 10)),
      createdAt: Value(now),
    ));
  }

  Future<double> _getAccountBalance(String id) async {
    final row = await (_db.select(_db.bankAccounts)..where((t) => t.id.equals(id))).getSingleOrNull();
    return row?.currentBalance ?? 0;
  }

  Future<double> _getPlanAmount(String id) async {
    final row = await (_db.select(_db.spendingPlans)..where((t) => t.id.equals(id))).getSingleOrNull();
    return row?.plannedAmount ?? 0;
  }
}

final transferRepositoryProvider = Provider((ref) =>
    TransferRepository(ref.watch(appDatabaseProvider)));
