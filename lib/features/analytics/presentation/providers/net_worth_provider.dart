import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:cashthefuckout/core/database/app_database.dart';
import 'package:cashthefuckout/features/accounts/presentation/providers/accounts_provider.dart';
import 'package:cashthefuckout/features/debts/presentation/providers/debt_provider.dart';
import 'package:cashthefuckout/features/investments/presentation/providers/investments_provider.dart';

class NetWorthSummary {
  final double bankBalances;
  final double receivables;
  final double investmentValue;
  final List<BankAccount> accounts;
  final List<Debt> debtsOwedToMe;
  final List<Investment> investments;

  double get total => bankBalances + receivables + investmentValue;

  const NetWorthSummary({
    required this.bankBalances,
    required this.receivables,
    required this.investmentValue,
    required this.accounts,
    required this.debtsOwedToMe,
    required this.investments,
  });
}

final netWorthProvider = Provider<AsyncValue<NetWorthSummary>>((ref) {
  final accounts = ref.watch(accountsProvider);
  final debts = ref.watch(unsettledDebtsProvider);
  final investments = ref.watch(investmentsProvider);

  if (accounts.isLoading || debts.isLoading || investments.isLoading) {
    return const AsyncValue.loading();
  }

  final allAccounts = accounts.valueOrNull ?? <BankAccount>[];
  final allDebts = debts.valueOrNull ?? <Debt>[];
  final allInvestments = investments.valueOrNull ?? <Investment>[];

  final bankBalances = allAccounts.fold<double>(0, (s, a) => s + a.currentBalance);
  final debtsOwedToMe = allDebts.where((d) => !d.isOwedByMe).toList();
  final receivables = debtsOwedToMe.fold<double>(0, (s, d) => s + d.amount);
  final investmentValue = allInvestments.fold<double>(0, (s, i) => s + i.amountInvested + i.profitEarned);

  return AsyncValue.data(NetWorthSummary(
    bankBalances: bankBalances,
    receivables: receivables,
    investmentValue: investmentValue,
    accounts: allAccounts,
    debtsOwedToMe: debtsOwedToMe,
    investments: allInvestments,
  ));
});
