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
import 'package:cashthefuckout/features/expenses/presentation/screens/add_expense_screen.dart';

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
      GoRoute(path: '/onboarding', builder: (_, __) => const OnboardingScreen()),
      GoRoute(path: '/dashboard',  builder: (_, __) => const _DashboardPlaceholder()),
      GoRoute(path: '/accounts',             builder: (_, __) => const AccountsScreen()),
      GoRoute(path: '/categories',           builder: (_, __) => const CategoriesScreen()),
      GoRoute(path: '/tags',                 builder: (_, __) => const TagsScreen()),
      GoRoute(path: '/funding-source-types', builder: (_, __) => const FundingSourceTypesScreen()),
      GoRoute(path: '/funding-periods',        builder: (_, __) => const FundingPeriodsScreen()),
      GoRoute(path: '/funding-periods/create', builder: (_, __) => const CreateFundingPeriodScreen()),
      GoRoute(
        path: '/funding-periods/:id',
        builder: (_, state) => FundingPeriodDetailScreen(
          periodId: state.pathParameters['id']!,
        ),
      ),
      GoRoute(path: '/expenses/add', builder: (_, __) => const AddExpenseScreen()),
      GoRoute(path: '/analytics', builder: (_, __) => const AnalyticsScreen()),
    ],
  );
  ref.onDispose(router.dispose);
  return router;
});

class _DashboardPlaceholder extends StatelessWidget {
  const _DashboardPlaceholder();
  @override
  Widget build(BuildContext context) => const Scaffold(body: Center(child: Text('Dashboard — coming soon')));
}

class _SettingsRefreshNotifier extends ChangeNotifier {
  _SettingsRefreshNotifier(Ref ref) {
    ref.listen(settingsProvider, (_, __) => notifyListeners());
  }
}
