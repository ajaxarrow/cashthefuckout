import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:cashthefuckout/core/database/app_database.dart';
import 'package:cashthefuckout/features/expenses/data/repositories/expense_repository.dart';

final expenseRepositoryProvider = Provider<ExpenseRepository>(
  (ref) => ExpenseRepository(ref.watch(appDatabaseProvider)),
);

final periodExpensesProvider = StreamProvider.family<List<Expense>, String>(
  (ref, periodId) => ref.watch(expenseRepositoryProvider).watchForPeriod(periodId),
);

final allExpensesProvider = StreamProvider<List<Expense>>(
  (ref) => ref.watch(expenseRepositoryProvider).watchAll(),
);

final todayExpensesProvider = StreamProvider<List<Expense>>((ref) {
  final today = DateTime.now().toIso8601String().substring(0, 10);
  return ref.watch(expenseRepositoryProvider).watchForDate(today);
});

final dailyExpensesForAccountProvider = StreamProvider.family<List<Expense>, String>(
  (ref, accountId) {
    final today = DateTime.now().toIso8601String().substring(0, 10);
    return ref.watch(expenseRepositoryProvider).watchForDate(today, accountId: accountId);
  },
);

// Family keyed by (date, accountId?) for the day-navigation crimes view
typedef DailyExpensesParams = ({String date, String? accountId});
final dailyExpensesByDateProvider = StreamProvider.family<List<Expense>, DailyExpensesParams>(
  (ref, p) => ref.watch(expenseRepositoryProvider).watchForDate(p.date, accountId: p.accountId),
);
