import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:cashthefuckout/features/onboarding/presentation/providers/settings_provider.dart';
import 'package:cashthefuckout/features/accounts/presentation/screens/accounts_screen.dart';
import 'package:cashthefuckout/features/accounts/presentation/screens/account_detail_screen.dart';
import 'package:cashthefuckout/features/categories/presentation/screens/categories_screen.dart';
import 'package:cashthefuckout/features/funding_source_types/presentation/screens/funding_source_types_screen.dart';
import 'package:cashthefuckout/features/onboarding/presentation/screens/onboarding_screen.dart';
import 'package:cashthefuckout/features/onboarding/presentation/screens/disclaimer_screen.dart';
import 'package:cashthefuckout/features/onboarding/presentation/screens/walkthrough_screen.dart';
import 'package:cashthefuckout/features/tags/presentation/screens/tags_screen.dart';
import 'package:cashthefuckout/features/funding_periods/presentation/screens/funding_periods_screen.dart';
import 'package:cashthefuckout/features/funding_periods/presentation/screens/create_funding_period_screen.dart';
import 'package:cashthefuckout/features/funding_periods/presentation/screens/funding_period_detail_screen.dart';
import 'package:cashthefuckout/features/analytics/presentation/screens/analytics_screen.dart';
import 'package:cashthefuckout/features/analytics/presentation/screens/monthly_report_screen.dart';
import 'package:cashthefuckout/features/expenses/presentation/screens/add_expense_screen.dart';
import 'package:cashthefuckout/features/dashboard/presentation/screens/dashboard_screen.dart';
import 'package:cashthefuckout/features/dashboard/presentation/widgets/scaffold_with_bottom_nav.dart';
import 'package:cashthefuckout/features/profile/presentation/screens/profile_screen.dart';
import 'package:cashthefuckout/features/transfers/presentation/screens/add_transfer_screen.dart';
import 'package:cashthefuckout/features/debts/presentation/screens/debts_screen.dart';
import 'package:cashthefuckout/features/goals/presentation/screens/goals_screen.dart';
import 'package:cashthefuckout/features/analytics/presentation/screens/criminal_record_screen.dart';
import 'package:cashthefuckout/features/analytics/presentation/screens/rap_sheet_screen.dart';
import 'package:cashthefuckout/features/analytics/presentation/screens/wanted_poster_screen.dart';
import 'package:cashthefuckout/features/categories/presentation/screens/manage_categories_screen.dart';
import 'package:cashthefuckout/features/tags/presentation/screens/manage_tags_screen.dart';
import 'package:cashthefuckout/features/expenses/presentation/screens/daily_expenses_screen.dart';
import 'package:cashthefuckout/features/expenses/presentation/screens/spending_history_screen.dart';
import 'package:cashthefuckout/features/investments/presentation/screens/investments_screen.dart';
import 'package:cashthefuckout/features/backup/presentation/screens/backup_restore_screen.dart';
import 'package:cashthefuckout/features/profile/presentation/screens/preset_manager_screen.dart';
import 'package:cashthefuckout/features/profile/presentation/screens/edit_preset_screen.dart';

final appRouterProvider = Provider<GoRouter>((ref) {
  final notifier = _SettingsRefreshNotifier(ref);
  final router = GoRouter(
    initialLocation: '/onboarding',
    refreshListenable: notifier,
    redirect: (context, state) {
      final settings = ref.read(settingsProvider);
      if (settings.isLoading) return null;
      final s = settings.valueOrNull;
      final hasName = s?.userName != null;
      final hasSeenTour = s?.hasSeenTour ?? false;
      final loc = state.matchedLocation;

      if (loc == '/onboarding' && hasName) return '/dashboard';
      if (loc != '/onboarding' && loc != '/disclaimer' && !hasName) {
        return '/onboarding';
      }
      if (hasName && !hasSeenTour &&
          loc != '/walkthrough' &&
          loc != '/onboarding' &&
          loc != '/disclaimer') {
        return '/walkthrough';
      }
      if (loc == '/walkthrough' && hasSeenTour) return '/dashboard';
      return null;
    },
    routes: [
      GoRoute(
        path: '/onboarding',
        builder: (_, __) => const OnboardingScreen(),
      ),
      GoRoute(
        path: '/disclaimer',
        builder: (_, __) => const DisclaimerScreen(),
      ),
      GoRoute(
        path: '/walkthrough',
        builder: (_, __) => const WalkthroughScreen(),
      ),
      ShellRoute(
        builder: (_, __, child) => ScaffoldWithBottomNav(child: child),
        routes: [
          GoRoute(path: '/dashboard', pageBuilder: (_, s) => NoTransitionPage(key: s.pageKey, child: const DashboardScreen())),
          GoRoute(path: '/expenses/add', pageBuilder: (_, s) => NoTransitionPage(key: s.pageKey, child: const AddExpenseScreen())),
          GoRoute(path: '/expenses/history', pageBuilder: (_, s) => NoTransitionPage(key: s.pageKey, child: const SpendingHistoryScreen())),
          GoRoute(path: '/expenses/daily', pageBuilder: (_, s) => NoTransitionPage(key: s.pageKey, child: const DailyExpensesScreen())),
          GoRoute(path: '/funding-periods', pageBuilder: (_, s) => NoTransitionPage(key: s.pageKey, child: const FundingPeriodsScreen())),
          GoRoute(path: '/funding-periods/create', pageBuilder: (_, s) => NoTransitionPage(key: s.pageKey, child: const CreateFundingPeriodScreen())),
          GoRoute(
            path: '/funding-periods/:id',
            pageBuilder: (_, s) => NoTransitionPage(key: s.pageKey, child: FundingPeriodDetailScreen(periodId: s.pathParameters['id']!)),
          ),
          GoRoute(
            path: '/funding-periods/:id/report',
            pageBuilder: (_, s) => NoTransitionPage(key: s.pageKey, child: MonthlyReportScreen(periodId: s.pathParameters['id']!)),
          ),
          GoRoute(path: '/analytics', pageBuilder: (_, s) => NoTransitionPage(key: s.pageKey, child: const AnalyticsScreen())),
          GoRoute(path: '/accounts', pageBuilder: (_, s) => NoTransitionPage(key: s.pageKey, child: const AccountsScreen())),
          GoRoute(
            path: '/accounts/:accountId',
            pageBuilder: (_, s) => NoTransitionPage(
              key: s.pageKey,
              child: AccountDetailScreen(accountId: s.pathParameters['accountId']!),
            ),
          ),
          GoRoute(path: '/categories', pageBuilder: (_, s) => NoTransitionPage(key: s.pageKey, child: const CategoriesScreen())),
          GoRoute(path: '/tags', pageBuilder: (_, s) => NoTransitionPage(key: s.pageKey, child: const TagsScreen())),
          GoRoute(path: '/funding-source-types', pageBuilder: (_, s) => NoTransitionPage(key: s.pageKey, child: const FundingSourceTypesScreen())),
          GoRoute(path: '/profile', pageBuilder: (_, s) => NoTransitionPage(key: s.pageKey, child: const ProfileScreen())),
          GoRoute(
            path: '/transfers/add',
            pageBuilder: (_, s) {
              final extra = s.extra as Map<String, dynamic>?;
              return NoTransitionPage(
                key: s.pageKey,
                child: AddTransferScreen(
                  prefilledFromId: extra?['fromId'] as String?,
                  prefilledToId: extra?['toId'] as String?,
                  prefilledAmount: extra?['amount'] as double?,
                  prefilledAllocationId: extra?['allocationId'] as String?,
                ),
              );
            },
          ),
          GoRoute(path: '/debts', pageBuilder: (_, s) => NoTransitionPage(key: s.pageKey, child: const DebtsScreen())),
          GoRoute(path: '/goals', pageBuilder: (_, s) => NoTransitionPage(key: s.pageKey, child: const GoalsScreen())),
          GoRoute(path: '/criminal-record', pageBuilder: (_, s) => NoTransitionPage(key: s.pageKey, child: const CriminalRecordScreen())),
          GoRoute(path: '/rap-sheet', pageBuilder: (_, s) => NoTransitionPage(key: s.pageKey, child: const RapSheetScreen())),
          GoRoute(path: '/wanted-posters', pageBuilder: (_, s) => NoTransitionPage(key: s.pageKey, child: const WantedPosterScreen())),
          GoRoute(path: '/settings/categories', pageBuilder: (_, s) => NoTransitionPage(key: s.pageKey, child: const ManageCategoriesScreen())),
          GoRoute(path: '/settings/tags', pageBuilder: (_, s) => NoTransitionPage(key: s.pageKey, child: const ManageTagsScreen())),
          GoRoute(path: '/investments', pageBuilder: (_, s) => NoTransitionPage(key: s.pageKey, child: const InvestmentsScreen())),
          GoRoute(path: '/backup-restore', pageBuilder: (_, s) => NoTransitionPage(key: s.pageKey, child: const BackupRestoreScreen())),
          GoRoute(path: '/preset-manager', pageBuilder: (_, s) => NoTransitionPage(key: s.pageKey, child: const PresetManagerScreen())),
          GoRoute(path: '/preset-manager/create', pageBuilder: (_, s) => NoTransitionPage(key: s.pageKey, child: const EditPresetScreen())),
          GoRoute(
            path: '/preset-manager/edit/:id',
            pageBuilder: (_, s) => NoTransitionPage(key: s.pageKey, child: EditPresetScreen(presetId: s.pathParameters['id'])),
          ),
        ],
      ),
    ],
  );
  ref.onDispose(router.dispose);
  return router;
});

class _SettingsRefreshNotifier extends ChangeNotifier {
  _SettingsRefreshNotifier(Ref ref) {
    ref.listen(settingsProvider, (_, __) => notifyListeners());
  }
}
