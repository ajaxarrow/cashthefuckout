import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:cashthefuckout/core/theme/app_colors.dart';
import 'package:cashthefuckout/core/utils/currency_formatter.dart';
import 'package:cashthefuckout/features/analytics/domain/entities/financial_personality.dart';
import 'package:cashthefuckout/features/analytics/presentation/providers/analytics_provider.dart';
import 'package:cashthefuckout/features/categories/presentation/providers/categories_provider.dart';
import 'package:cashthefuckout/features/fafo_score/presentation/providers/fafo_provider.dart';
import 'package:cashthefuckout/features/fafo_score/presentation/widgets/fafo_score_gauge.dart';
import 'package:cashthefuckout/features/funding_periods/presentation/providers/funding_periods_provider.dart';
import 'package:cashthefuckout/features/onboarding/domain/entities/user_settings.dart';
import 'package:cashthefuckout/features/onboarding/presentation/providers/settings_provider.dart';
import 'package:cashthefuckout/features/roast_engine/domain/entities/roast_context.dart';
import 'package:cashthefuckout/features/roast_engine/domain/usecases/roast_generator.dart';

class MonthlyReportScreen extends ConsumerWidget {
  final String periodId;
  const MonthlyReportScreen({super.key, required this.periodId});

  static const _gen = RoastGenerator();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final period = ref.watch(fundingPeriodByIdProvider(periodId));
    final fafo = ref.watch(fafoScoreProvider(periodId));
    final summary = ref.watch(periodSummaryProvider(periodId));
    final personality = ref.watch(financialPersonalityProvider(periodId));
    final settings = ref.watch(settingsProvider);
    final categories = ref.watch(categoriesProvider);
    final t = Theme.of(context).textTheme;

    final userName = settings.valueOrNull?.userName;
    final language = settings.valueOrNull?.roastLanguage ?? RoastLanguage.taglish;
    final intensity = settings.valueOrNull?.roastIntensity ?? RoastIntensity.judgmental;

    return Scaffold(
      appBar: AppBar(
        title: period.when(
          loading: () => const Text('Report'),
          error: (_, __) => const Text('Report'),
          data: (p) => Text(p?.title ?? 'Report'),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          // Period info
          period.when(
            loading: () => const SizedBox.shrink(),
            error: (_, __) => const SizedBox.shrink(),
            data: (p) => p == null ? const SizedBox.shrink() : Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(p.title, style: t.headlineLarge),
                Text(
                  '${p.startDate.substring(0, 10)} → ${p.endDate.substring(0, 10)}',
                  style: t.bodyMedium?.copyWith(color: AppColors.muted),
                ),
                const SizedBox(height: 24),
              ],
            ),
          ),

          // FAFO Score gauge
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

          // Income / Expenses / Savings row
          summary.when(
            loading: () => const Center(child: CircularProgressIndicator()),
            error: (e, _) => Text('Error: $e'),
            data: (s) => Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Row(children: [
                Expanded(child: _MetricCard('Budget', formatPHP(s.totalBudget), AppColors.accent)),
                const SizedBox(width: 8),
                Expanded(child: _MetricCard('Spent', formatPHP(s.totalSpent), AppColors.primary)),
                const SizedBox(width: 8),
                Expanded(child: _MetricCard(
                  'Saved',
                  formatPHP(s.remaining.clamp(0, double.maxFinite)),
                  s.remaining >= 0 ? AppColors.success : AppColors.danger,
                )),
              ]),
              const SizedBox(height: 16),

              // Budget progress
              LinearProgressIndicator(
                value: s.totalBudget > 0 ? (s.totalSpent / s.totalBudget).clamp(0.0, 1.0) : 0,
                color: s.totalSpent > s.totalBudget ? AppColors.danger : AppColors.primary,
                backgroundColor: AppColors.muted.withAlpha(51),
                minHeight: 8,
              ),
              const SizedBox(height: 4),
              Text(
                '${((s.totalSpent / (s.totalBudget > 0 ? s.totalBudget : 1)) * 100).toStringAsFixed(1)}% of budget used',
                style: t.bodyMedium?.copyWith(color: AppColors.muted),
              ),
              const SizedBox(height: 16),

              // Burn rate + projection
              Row(children: [
                Expanded(child: _MetricCard('Burn Rate', '${formatPHP(s.burnRate)}/day', AppColors.secondary)),
                const SizedBox(width: 8),
                Expanded(child: _MetricCard(
                  'Days Until Broke',
                  s.daysUntilBroke >= 9999 ? '∞' : '${s.daysUntilBroke}d',
                  s.daysUntilBroke < 7 ? AppColors.danger : AppColors.success,
                )),
              ]),
              const SizedBox(height: 24),

              // Category breakdown
              Text('Spending Breakdown', style: t.headlineMedium),
              const SizedBox(height: 12),
              ...() {
                final sorted = s.spentByCategory.entries
                    .where((e) => e.value > 0)
                    .toList()
                    ..sort((a, b) => b.value.compareTo(a.value));
                return sorted.take(10).map((entry) {
                  final catName = categories.valueOrNull
                      ?.where((c) => c.id == entry.key)
                      .firstOrNull
                      ?.name ?? entry.key;
                  final pct = s.totalSpent > 0 ? entry.value / s.totalSpent : 0.0;
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 10),
                    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                      Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                        Text(catName, style: t.bodyMedium),
                        Text('${(pct * 100).toStringAsFixed(1)}% · ${formatPHP(entry.value)}', style: t.bodyMedium),
                      ]),
                      const SizedBox(height: 4),
                      LinearProgressIndicator(
                        value: pct.toDouble(),
                        color: AppColors.accent,
                        backgroundColor: AppColors.muted.withAlpha(51),
                      ),
                    ]),
                  );
                });
              }(),
            ]),
          ),

          // Financial Personality
          personality.when(
            loading: () => const SizedBox.shrink(),
            error: (_, __) => const SizedBox.shrink(),
            data: (key) {
              final profile = FinancialPersonality.forKey(key);
              return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text('Financial Personality', style: t.headlineMedium),
                const SizedBox(height: 8),
                Card(child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Text(profile.emoji, style: const TextStyle(fontSize: 32)),
                    const SizedBox(width: 12),
                    Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                      Text(profile.title, style: t.titleLarge),
                      const SizedBox(height: 4),
                      Text(profile.description, style: t.bodyMedium),
                    ])),
                  ]),
                )),
                const SizedBox(height: 24),
              ]);
            },
          ),

          // Verdict roast — the pièce de résistance
          fafo.when(
            loading: () => const SizedBox.shrink(),
            error: (_, __) => const SizedBox.shrink(),
            data: (result) {
              final roast = _gen.forMonthlyReport(
                RoastContext(
                  userName: userName,
                  language: language,
                  intensity: intensity,
                  amount: 0,
                  categoryName: '',
                ),
                fafoScore: result.score,
              );
              return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text('The Verdict', style: t.headlineMedium),
                const SizedBox(height: 8),
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: AppColors.dark,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    roast,
                    style: t.headlineMedium?.copyWith(color: Colors.white),
                  ),
                ),
                const SizedBox(height: 32),
              ]);
            },
          ),
        ]),
      ),
    );
  }
}

class _MetricCard extends StatelessWidget {
  final String label;
  final String value;
  final Color color;
  const _MetricCard(this.label, this.value, this.color);

  @override
  Widget build(BuildContext context) => Card(
    child: Padding(
      padding: const EdgeInsets.all(12),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(label, style: Theme.of(context).textTheme.labelLarge?.copyWith(color: AppColors.muted)),
        const SizedBox(height: 4),
        Text(value, style: Theme.of(context).textTheme.titleLarge?.copyWith(color: color, fontSize: 14)),
      ]),
    ),
  );
}
