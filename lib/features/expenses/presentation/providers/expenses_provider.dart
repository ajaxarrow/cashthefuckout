import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:cashthefuckout/core/database/app_database.dart';
import 'package:cashthefuckout/features/expenses/data/repositories/expense_repository.dart';

final expenseRepositoryProvider = Provider<ExpenseRepository>(
  (ref) => ExpenseRepository(ref.watch(appDatabaseProvider)),
);

final periodExpensesProvider = StreamProvider.family<List<Expense>, String>(
  (ref, periodId) => ref.watch(expenseRepositoryProvider).watchForPeriod(periodId),
);
