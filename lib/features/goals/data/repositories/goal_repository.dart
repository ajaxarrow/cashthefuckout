import 'package:drift/drift.dart';
import 'package:cashthefuckout/core/database/app_database.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:uuid/uuid.dart';

class GoalRepository {
  final AppDatabase _db;
  const GoalRepository(this._db);

  Stream<List<SavingsGoal>> watchAll() =>
      (_db.select(_db.savingsGoals)
            ..orderBy([(t) => OrderingTerm.desc(t.createdAt)]))
          .watch();

  Future<void> create({
    required String title,
    required double targetAmount,
    String? targetDate,
    String? notes,
  }) async {
    final now = DateTime.now().toIso8601String();
    await _db.into(_db.savingsGoals).insert(SavingsGoalsCompanion(
      id: Value(const Uuid().v4()),
      title: Value(title),
      targetAmount: Value(targetAmount),
      targetDate: Value(targetDate),
      notes: Value(notes),
      createdAt: Value(now),
      updatedAt: Value(now),
    ));
  }

  Future<void> updateCurrentAmount(String id, double currentAmount) async {
    final now = DateTime.now().toIso8601String();
    await (_db.update(_db.savingsGoals)..where((t) => t.id.equals(id))).write(
      SavingsGoalsCompanion(
        currentAmount: Value(currentAmount),
        isCompleted: Value(currentAmount >= (await _getTarget(id))),
        updatedAt: Value(now),
      ),
    );
  }

  Future<double> _getTarget(String id) async {
    final row = await (_db.select(_db.savingsGoals)..where((t) => t.id.equals(id))).getSingleOrNull();
    return row?.targetAmount ?? 0;
  }

  Future<void> complete(String id) async {
    final now = DateTime.now().toIso8601String();
    await (_db.update(_db.savingsGoals)..where((t) => t.id.equals(id)))
        .write(SavingsGoalsCompanion(isCompleted: const Value(true), updatedAt: Value(now)));
  }

  Future<void> delete(String id) async {
    await (_db.delete(_db.savingsGoals)..where((t) => t.id.equals(id))).go();
  }
}

final goalRepositoryProvider = Provider((ref) =>
    GoalRepository(ref.watch(appDatabaseProvider)));
