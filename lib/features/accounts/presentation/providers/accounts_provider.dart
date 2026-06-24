import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:cashthefuckout/core/database/app_database.dart';
import 'package:cashthefuckout/features/accounts/data/repositories/account_repository.dart';

final accountRepositoryProvider = Provider<AccountRepository>(
  (ref) => AccountRepository(ref.watch(appDatabaseProvider)),
);

final accountsProvider = StreamProvider<List<BankAccount>>(
  (ref) => ref.watch(accountRepositoryProvider).watchAll(),
);

final effectiveBalanceProvider = FutureProvider.family<double, String>(
  (ref, accountId) {
    // Watch the accounts stream so this recomputes whenever any balance changes
    // (deposits, transfers, updateBalance calls all trigger accountsProvider)
    ref.watch(accountsProvider);
    return ref.watch(accountRepositoryProvider).computeEffectiveBalance(accountId);
  },
);
