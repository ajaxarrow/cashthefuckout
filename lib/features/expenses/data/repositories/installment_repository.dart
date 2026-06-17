import 'package:drift/drift.dart';
import 'package:uuid/uuid.dart';
import 'package:cashthefuckout/core/database/app_database.dart';

class InstallmentRepository {
  final AppDatabase _db;
  const InstallmentRepository(this._db);

  Future<String> create({
    required String expenseId,
    required String productName,
    required double totalPrice,
    required double downpayment,
    required double monthlyPayment,
    required int totalPayments,
    required DateTime startDate,
  }) async {
    final id = const Uuid().v4();
    final now = DateTime.now().toUtc().toIso8601String();
    final endDate = DateTime(
      startDate.year,
      startDate.month + totalPayments,
      startDate.day,
    ).toUtc().toIso8601String();

    await _db.into(_db.installments).insert(InstallmentsCompanion(
      id: Value(id),
      expenseId: Value(expenseId),
      productName: Value(productName),
      totalPrice: Value(totalPrice),
      downpayment: Value(downpayment),
      remainingBalance: Value(totalPrice - downpayment),
      monthlyPayment: Value(monthlyPayment),
      startDate: Value(startDate.toUtc().toIso8601String()),
      endDate: Value(endDate),
      totalPayments: Value(totalPayments),
      createdAt: Value(now),
    ));

    return id;
  }

  Future<Installment?> getByExpenseId(String expenseId) =>
      (_db.select(_db.installments)
            ..where((t) => t.expenseId.equals(expenseId)))
          .getSingleOrNull();

  Future<List<Installment>> getActive() =>
      (_db.select(_db.installments)
            ..where((t) => t.isCompleted.equals(false)))
          .get();

  Stream<List<Installment>> watchActive() =>
      (_db.select(_db.installments)
            ..where((t) => t.isCompleted.equals(false)))
          .watch();

  Future<void> recordPayment(String expenseId) async {
    final installment = await getByExpenseId(expenseId);
    if (installment == null) return;

    final newPaymentsMade = installment.paymentsMade + 1;
    final newRemaining = installment.remainingBalance - installment.monthlyPayment;
    final isCompleted = newPaymentsMade >= installment.totalPayments;

    await (_db.update(_db.installments)
          ..where((t) => t.expenseId.equals(expenseId)))
        .write(InstallmentsCompanion(
      paymentsMade: Value(newPaymentsMade),
      remainingBalance: Value(isCompleted ? 0.0 : newRemaining),
      isCompleted: Value(isCompleted),
    ));
  }
}
