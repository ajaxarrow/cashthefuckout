import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:cashthefuckout/features/onboarding/presentation/providers/settings_provider.dart';
import 'package:cashthefuckout/features/accounts/presentation/screens/accounts_screen.dart';
import 'package:cashthefuckout/features/categories/presentation/screens/categories_screen.dart';
import 'package:cashthefuckout/features/funding_source_types/presentation/screens/funding_source_types_screen.dart';
import 'package:cashthefuckout/features/onboarding/presentation/screens/onboarding_screen.dart';
import 'package:cashthefuckout/features/tags/presentation/screens/tags_screen.dart';
import 'package:cashthefuckout/features/funding_periods/presentation/screens/funding_periods_screen.dart';
import 'package:cashthefuckout/features/funding_periods/presentation/screens/create_funding_period_screen.dart';
import 'package:cashthefuckout/features/funding_periods/presentation/screens/funding_period_detail_screen.dart';
import 'package:cashthefuckout/features/analytics/presentation/screens/analytics_screen.dart';
import 'package:cashthefuckout/features/analytics/presentation/screens/monthly_report_screen.dart';
import 'package:cashthefuckout/features/expenses/presentation/screens/add_expense_screen.dart';
import 'package:cashthefuckout/features/dashboard/presentation/screens/dashboard_screen.dart';
import 'package:cashthefuckout/features/dashboard/presentation/widgets/scaffold_with_bottom_nav.dart';

final appRouterProvider = Provider<GoRouter>((ref) {
  final notifier = _SettingsRefreshNotifier(ref);
  final router = GoRouter(
    initialLocation: '/onboarding',
    refreshListenable: notifier,
    redirect: (context, state) {
      final settings = ref.read(settingsProvider);
      if (settings.isLoading) return null;
      final hasName = settings.valueOrNull?.userName != null;
      if (state.matchedLocation == '/onboarding' && hasName) return '/dashboard';
      if (state.matchedLocation != '/onboarding' && !hasName) return '/onboarding';
      return null;
    },
    routes: [
      GoRoute(
        path: '/onboarding',
        builder: (_, __) => const OnboardingScreen(),
      ),
      ShellRoute(
        builder: (_, __, child) => ScaffoldWithBottomNav(child: child),
        routes: [
          GoRoute(path: '/dashboard', builder: (_, __) => const DashboardScreen()),
          GoRoute(path: '/expenses/add', builder: (_, __) => const AddExpenseScreen()),
          GoRoute(path: '/funding-periods', builder: (_, __) => const FundingPeriodsScreen()),
          GoRoute(path: '/funding-periods/create', builder: (_, __) => const CreateFundingPeriodScreen()),
          GoRoute(
            path: '/funding-periods/:id',
            builder: (_, state) => FundingPeriodDetailScreen(
              periodId: state.pathParameters['id']!,
            ),
          ),
          GoRoute(
            path: '/funding-periods/:id/report',
            builder: (_, state) => MonthlyReportScreen(periodId: state.pathParameters['id']!),
          ),
          GoRoute(path: '/analytics', builder: (_, __) => const AnalyticsScreen()),
          GoRoute(path: '/accounts', builder: (_, __) => const AccountsScreen()),
          GoRoute(path: '/categories', builder: (_, __) => const CategoriesScreen()),
          GoRoute(path: '/tags', builder: (_, __) => const TagsScreen()),
          GoRoute(path: '/funding-source-types', builder: (_, __) => const FundingSourceTypesScreen()),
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
