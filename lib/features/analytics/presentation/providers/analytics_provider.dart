import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:cashthefuckout/core/database/app_database.dart';
import 'package:cashthefuckout/features/analytics/data/repositories/analytics_repository.dart';
import 'package:cashthefuckout/features/expenses/presentation/providers/expenses_provider.dart';
import 'package:cashthefuckout/features/funding_periods/presentation/providers/funding_periods_provider.dart';

final analyticsRepositoryProvider = Provider<AnalyticsRepository>(
  (ref) => AnalyticsRepository(
    db: ref.watch(appDatabaseProvider),
    expenseRepo: ref.watch(expenseRepositoryProvider),
    periodRepo: ref.watch(fundingPeriodRepositoryProvider),
    planRepo: ref.watch(spendingPlanRepositoryProvider),
  ),
);

final periodSummaryProvider = FutureProvider.family<PeriodSummary, String>(
  (ref, periodId) =>
      ref.watch(analyticsRepositoryProvider).summaryForPeriod(periodId),
);

final financialPersonalityProvider = FutureProvider.family<String, String>(
  (ref, periodId) =>
      ref.watch(analyticsRepositoryProvider).financialPersonalityKey(periodId),
);
