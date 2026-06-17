import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:cashthefuckout/features/analytics/presentation/providers/analytics_provider.dart';
import 'package:cashthefuckout/features/expenses/presentation/widgets/active_installments_widget.dart';
import 'package:cashthefuckout/features/fafo_score/presentation/providers/fafo_provider.dart';
import 'package:cashthefuckout/features/fafo_score/presentation/widgets/fafo_score_gauge.dart';
import 'package:cashthefuckout/features/funding_periods/presentation/providers/funding_periods_provider.dart';
import 'package:cashthefuckout/features/onboarding/presentation/providers/settings_provider.dart';
import 'package:cashthefuckout/core/utils/currency_formatter.dart';
import 'package:cashthefuckout/core/theme/app_colors.dart';
import 'package:cashthefuckout/features/dashboard/presentation/widgets/financial_crimes_timeline.dart';

class DashboardScreen extends ConsumerWidget {
  const DashboardScreen({super.key});

  static const _titles = [
    'Financial Damage Report',
    'Wallet Crime Scene',
    'The Fuckening',
    'State of Your Finances (Critical)',
    'Where Did It All Go',
    'Accounting for Chaos',
    'Budget: Status Unknown',
  ];

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final settings = ref.watch(settingsProvider);
    final periods = ref.watch(fundingPeriodsProvider);
    final t = Theme.of(context).textTheme;

    final userName = settings.valueOrNull?.userName ?? 'Boss';
    final titleIndex = DateTime.now().weekday % _titles.length;
    final dashTitle = _titles[titleIndex];

    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            // Header
            Text(dashTitle, style: t.headlineLarge),
            const SizedBox(height: 4),
            Text('Hey $userName.', style: t.headlineMedium),
            const SizedBox(height: 24),

            // FAFO Score + Period Summary (if period exists)
            periods.when(
              loading: () => const Center(child: CircularProgressIndicator()),
              error: (_, __) => const SizedBox.shrink(),
              data: (list) {
                if (list.isEmpty) {
                  return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Text('No funding period yet.', style: t.bodyLarge),
                    const SizedBox(height: 8),
                    Text('Create one to start tracking.', style: t.bodyMedium?.copyWith(color: AppColors.muted)),
                  ]);
                }
                final period = list.last;
                return _PeriodSection(periodId: period.id, periodTitle: period.title);
              },
            ),

            const SizedBox(height: 24),

            // Active Financial Mistakes (installments)
            const ActiveInstallmentsWidget(),

            const SizedBox(height: 24),

            // Financial Crimes Timeline
            periods.when(
              loading: () => const SizedBox.shrink(),
              error: (_, __) => const SizedBox.shrink(),
              data: (list) => list.isEmpty
                  ? const SizedBox.shrink()
                  : FinancialCrimesTimeline(periodId: list.last.id),
            ),
          ]),
        ),
      ),
    );
  }
}

class _PeriodSection extends ConsumerWidget {
  final String periodId;
  final String periodTitle;
  const _PeriodSection({required this.periodId, required this.periodTitle});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final fafo = ref.watch(fafoScoreProvider(periodId));
    final summary = ref.watch(periodSummaryProvider(periodId));
    final t = Theme.of(context).textTheme;

    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Text(periodTitle, style: t.titleLarge),
      const SizedBox(height: 16),

      // FAFO Gauge
      fafo.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (_, __) => const SizedBox.shrink(),
        data: (result) => Center(
          child: FafoScoreGauge(
            score: result.score, label: result.label, description: result.description,
          ),
        ),
      ),

      const SizedBox(height: 24),

      // Period summary stats
      summary.when(
        loading: () => const SizedBox.shrink(),
        error: (_, __) => const SizedBox.shrink(),
        data: (s) => Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Row(children: [
            Expanded(child: _StatCard('Remaining', formatPHP(s.remaining),
                color: s.remaining >= 0 ? AppColors.success : AppColors.danger)),
            const SizedBox(width: 12),
            Expanded(child: _StatCard('Spent', formatPHP(s.totalSpent), color: AppColors.primary)),
          ]),
          const SizedBox(height: 12),
          Row(children: [
            Expanded(child: _StatCard('Burn Rate', '${formatPHP(s.burnRate)}/day', color: AppColors.secondary)),
            const SizedBox(width: 12),
            Expanded(child: _StatCard(
              'Days Left',
              s.daysUntilBroke >= 9999 ? '∞' : '${s.daysUntilBroke}',
              color: s.daysUntilBroke < 7 ? AppColors.danger : AppColors.accent,
            )),
          ]),
        ]),
      ),
    ]);
  }
}

class _StatCard extends StatelessWidget {
  final String label;
  final String value;
  final Color color;
  const _StatCard(this.label, this.value, {required this.color});

  @override
  Widget build(BuildContext context) => Card(
    child: Padding(
      padding: const EdgeInsets.all(16),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(label, style: Theme.of(context).textTheme.labelLarge?.copyWith(color: AppColors.muted)),
        const SizedBox(height: 4),
        Text(value, style: Theme.of(context).textTheme.titleLarge?.copyWith(color: color)),
      ]),
    ),
  );
}
