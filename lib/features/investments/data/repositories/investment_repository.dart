import 'package:drift/drift.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:uuid/uuid.dart';
import 'package:cashthefuckout/core/database/app_database.dart';

class InvestmentRepository {
  final AppDatabase _db;
  const InvestmentRepository(this._db);

  Stream<List<Investment>> watchAll() =>
      (_db.select(_db.investments)
            ..orderBy([(t) => OrderingTerm.desc(t.createdAt)]))
          .watch();

  Future<void> create({
    required String name,
    String? platform,
    required double amountInvested,
    String? notes,
    required DateTime startDate,
  }) async {
    final now = DateTime.now().toIso8601String();
    await _db.into(_db.investments).insert(InvestmentsCompanion(
      id: Value(const Uuid().v4()),
      name: Value(name),
      platform: Value(platform),
      amountInvested: Value(amountInvested),
      profitEarned: const Value(0),
      notes: Value(notes),
      startDate: Value(startDate.toIso8601String()),
      createdAt: Value(now),
      updatedAt: Value(now),
    ));
  }

  Future<void> update({
    required String id,
    required String name,
    String? platform,
    required double amountInvested,
    required double profitEarned,
    String? notes,
  }) async {
    final now = DateTime.now().toIso8601String();
    await (_db.update(_db.investments)..where((t) => t.id.equals(id)))
        .write(InvestmentsCompanion(
      name: Value(name),
      platform: Value(platform),
      amountInvested: Value(amountInvested),
      profitEarned: Value(profitEarned),
      notes: Value(notes),
      updatedAt: Value(now),
    ));
  }

  Future<void> delete(String id) async {
    await (_db.delete(_db.investments)..where((t) => t.id.equals(id))).go();
  }
}

final investmentRepositoryProvider = Provider(
  (ref) => InvestmentRepository(ref.watch(appDatabaseProvider)),
);
