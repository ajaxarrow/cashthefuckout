import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:cashthefuckout/core/database/app_database.dart';
import 'package:cashthefuckout/features/funding_periods/data/repositories/allocation_repository.dart';
import 'package:cashthefuckout/features/funding_periods/data/repositories/funding_period_repository.dart';
import 'package:cashthefuckout/features/funding_periods/data/repositories/spending_plan_repository.dart';

final fundingPeriodRepositoryProvider = Provider<FundingPeriodRepository>(
  (ref) => FundingPeriodRepository(ref.watch(appDatabaseProvider)),
);

final allocationRepositoryProvider = Provider<AllocationRepository>(
  (ref) => AllocationRepository(ref.watch(appDatabaseProvider)),
);

final spendingPlanRepositoryProvider = Provider<SpendingPlanRepository>(
  (ref) => SpendingPlanRepository(ref.watch(appDatabaseProvider)),
);

final fundingPeriodsProvider = StreamProvider<List<FundingPeriod>>(
  (ref) => ref.watch(fundingPeriodRepositoryProvider).watchAll(),
);

final activeFundingPeriodProvider = FutureProvider<FundingPeriod?>((ref) {
  ref.watch(fundingPeriodsProvider);
  return ref.watch(fundingPeriodRepositoryProvider).getActive();
});

final periodAllocationsProvider = StreamProvider.family<List<AccountAllocation>, String>(
  (ref, periodId) =>
      ref.watch(allocationRepositoryProvider).watchAllocationsForPeriod(periodId),
);

final periodSpendingPlansProvider = StreamProvider.family<List<SpendingPlan>, String>(
  (ref, periodId) =>
      ref.watch(spendingPlanRepositoryProvider).watchPlansForPeriod(periodId),
);

final fundingPeriodByIdProvider = FutureProvider.family<FundingPeriod?, String>(
  (ref, id) {
    // Watch the stream so this re-runs whenever any period is updated (e.g. editBudget).
    ref.watch(fundingPeriodsProvider);
    return ref.watch(fundingPeriodRepositoryProvider).getById(id);
  },
);

final accountAllocationsForAccountProvider = StreamProvider.family<List<AccountAllocation>, String>(
  (ref, accountId) =>
      ref.watch(allocationRepositoryProvider).watchAllocationsForAccount(accountId),
);
