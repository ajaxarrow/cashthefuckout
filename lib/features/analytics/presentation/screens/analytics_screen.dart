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

class AnalyticsScreen extends ConsumerWidget {
  const AnalyticsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final periods = ref.watch(fundingPeriodsProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Analytics')),
      body: periods.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => Center(child: Text('$e')),
        data: (periodList) {
          if (periodList.isEmpty) {
            return const Center(child: Text('Create a funding period first.'));
          }
          // Use most recent period
          final period = periodList.last;
          return _AnalyticsContent(periodId: period.id);
        },
      ),
    );
  }
}

class _AnalyticsContent extends ConsumerWidget {
  final String periodId;
  const _AnalyticsContent({required this.periodId});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final summary = ref.watch(periodSummaryProvider(periodId));
    final personality = ref.watch(financialPersonalityProvider(periodId));
    final fafo = ref.watch(fafoScoreProvider(periodId));
    final categories = ref.watch(categoriesProvider);
    final t = Theme.of(context).textTheme;

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // FAFO Score
          fafo.when(
            loading: () => const Center(child: CircularProgressIndicator()),
            error: (_, __) => const SizedBox.shrink(),
            data: (result) => Center(
              child: FafoScoreGauge(
                score: result.score,
                label: result.label,
                description: result.description,
              ),
            ),
          ),
          const SizedBox(height: 24),

          // Period Summary
          summary.when(
            loading: () => const Center(child: CircularProgressIndicator()),
            error: (e, _) => Text('Error: $e'),
            data: (s) => Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Period Summary', style: t.headlineMedium),
                const SizedBox(height: 12),
                _StatRow('Total Budget', formatPHP(s.totalBudget)),
                _StatRow('Total Spent', formatPHP(s.totalSpent),
                    isNegative: true),
                _StatRow('Remaining', formatPHP(s.remaining),
                    highlight: s.remaining >= 0),
                const SizedBox(height: 8),
                LinearProgressIndicator(
                  value: s.totalBudget > 0
                      ? (s.totalSpent / s.totalBudget).clamp(0, 1)
                      : 0,
                  color: s.totalSpent > s.totalBudget
                      ? AppColors.danger
                      : AppColors.primary,
                  backgroundColor: AppColors.muted.withAlpha(51),
                ),
                const SizedBox(height: 16),
                _StatRow('Burn Rate', '${formatPHP(s.burnRate)}/day'),
                _StatRow(
                  'Days Until Broke',
                  s.daysUntilBroke >= 9999
                      ? 'Not broke yet'
                      : '${s.daysUntilBroke} days',
                  isNegative: s.daysUntilBroke < 7,
                ),

                // Category breakdown
                const SizedBox(height: 24),
                Text('Spending by Category', style: t.headlineMedium),
                const SizedBox(height: 12),
                ..._buildCategoryRows(s, categories, t),
              ],
            ),
          ),

          // Financial Personality
          personality.when(
            loading: () => const SizedBox.shrink(),
            error: (_, __) => const SizedBox.shrink(),
            data: (key) {
              final profile = FinancialPersonality.forKey(key);
              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 24),
                  Text('Financial Personality', style: t.headlineMedium),
                  const SizedBox(height: 12),
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(profile.emoji,
                              style: const TextStyle(fontSize: 40)),
                          const SizedBox(width: 16),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(profile.title, style: t.titleLarge),
                                const SizedBox(height: 4),
                                Text(profile.description,
                                    style: t.bodyMedium),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              );
            },
          ),
        ],
      ),
    );
  }

  List<Widget> _buildCategoryRows(
    dynamic s,
    AsyncValue<List<dynamic>> categories,
    TextTheme t,
  ) {
    final sorted = (s.spentByCategory as Map<String, double>)
        .entries
        .where((e) => e.value > 0)
        .toList()
      ..sort((a, b) => b.value.compareTo(a.value));

    return sorted.take(10).map((entry) {
      final catName = categories.valueOrNull
              ?.where((c) => c.id == entry.key)
              .firstOrNull
              ?.name ??
          entry.key;
      final pct =
          (s.totalSpent as double) > 0 ? entry.value / s.totalSpent : 0.0;
      return Padding(
        padding: const EdgeInsets.only(bottom: 8),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(catName, style: t.bodyMedium),
                Text(
                  '${(pct * 100).toStringAsFixed(1)}% — ${formatPHP(entry.value)}',
                  style: t.bodyMedium,
                ),
              ],
            ),
            const SizedBox(height: 4),
            LinearProgressIndicator(
              value: pct,
              color: AppColors.accent,
              backgroundColor: AppColors.muted.withAlpha(51),
            ),
          ],
        ),
      );
    }).toList();
  }
}

class _StatRow extends StatelessWidget {
  final String label;
  final String value;
  final bool isNegative;
  final bool highlight;

  const _StatRow(this.label, this.value,
      {this.isNegative = false, this.highlight = false});

  @override
  Widget build(BuildContext context) {
    final color = isNegative
        ? AppColors.danger
        : highlight
            ? AppColors.success
            : null;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: Theme.of(context).textTheme.bodyMedium),
          Text(
            value,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  fontWeight: FontWeight.w600,
                  color: color,
                ),
          ),
        ],
      ),
    );
  }
}
