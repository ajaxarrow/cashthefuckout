import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';
import 'package:cashthefuckout/core/theme/app_colors.dart';
import 'package:cashthefuckout/core/utils/currency_formatter.dart';
import 'package:cashthefuckout/core/widgets/brutalist_empty_state.dart';
import 'package:cashthefuckout/features/analytics/presentation/providers/analytics_provider.dart';
import 'package:cashthefuckout/features/categories/presentation/providers/categories_provider.dart';
import 'package:cashthefuckout/features/funding_periods/presentation/providers/funding_periods_provider.dart';
import 'package:cashthefuckout/core/utils/localized_text.dart';

class WantedPosterScreen extends ConsumerWidget {
  const WantedPosterScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final periods = ref.watch(fundingPeriodsProvider);
    final categories = ref.watch(categoriesProvider);
    final t = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(title: const LocalizedText('MOST WANTED')),
      body: periods.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => Center(child: Text('$e')),
        data: (periodList) {
          if (periodList.isEmpty) {
            return BrutalistEmptyState(
              icon: PhosphorIcons.skull(PhosphorIconsStyle.bold),
              title: 'NO SUSPECTS YET.',
              subtitle: 'START A FUNDING PERIOD TO IDENTIFY YOUR FINANCIAL CRIMINALS.',
            );
          }
          final periodId = periodList.last.id;
          final summary = ref.watch(periodSummaryProvider(periodId));
          return summary.when(
            loading: () => const Center(child: CircularProgressIndicator()),
            error: (e, _) => Center(child: Text('$e')),
            data: (s) {
              final sorted = s.spentByCategory
                  .entries
                  .where((e) => e.value > 0)
                  .toList()
                ..sort((a, b) => b.value.compareTo(a.value));

              final top5 = sorted.take(5).toList();

              if (top5.isEmpty) {
                return BrutalistEmptyState(
                  icon: PhosphorIcons.skull(PhosphorIconsStyle.bold),
                  title: 'NO CRIMES YET.',
                  subtitle: 'ADD SOME EXPENSES FIRST.',
                );
              }

              return ListView.separated(
                padding: const EdgeInsets.all(16),
                itemCount: top5.length,
                separatorBuilder: (_, __) => const SizedBox(height: 16),
                itemBuilder: (ctx, i) {
                  final entry = top5[i];
                  final catName = categories.valueOrNull
                          ?.where((c) => c.id == entry.key)
                          .firstOrNull
                          ?.name ??
                      entry.key;
                  final pct = s.totalSpent > 0 ? (entry.value / s.totalSpent * 100) : 0.0;
                  return _WantedPoster(
                    rank: i + 1,
                    categoryName: catName,
                    amount: entry.value,
                    pct: pct,
                    t: t,
                  );
                },
              );
            },
          );
        },
      ),
    );
  }
}

class _WantedPoster extends StatelessWidget {
  final int rank;
  final String categoryName;
  final double amount;
  final double pct;
  final TextTheme t;

  const _WantedPoster({
    required this.rank,
    required this.categoryName,
    required this.amount,
    required this.pct,
    required this.t,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: const Color(0xFFF5F0E8),
        border: Border.all(color: AppColors.dark, width: 3),
      ),
      child: Column(children: [
        // Top strip
        Container(
          width: double.infinity,
          color: AppColors.dark,
          padding: const EdgeInsets.symmetric(vertical: 6),
          child: LocalizedText(
            '★  W A N T E D  ★',
            textAlign: TextAlign.center,
            style: t.titleMedium?.copyWith(
                color: AppColors.secondary,
                fontWeight: FontWeight.w900,
                letterSpacing: 4),
          ),
        ),

        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
          child: Column(children: [
            // Rank badge
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
              color: AppColors.primary,
              child: Text(
                '#$rank MOST WANTED',
                style: t.labelSmall?.copyWith(
                    color: Colors.white, fontWeight: FontWeight.w900, letterSpacing: 2),
              ),
            ),
            const SizedBox(height: 12),

            // Category name
            Text(
              categoryName.toUpperCase(),
              textAlign: TextAlign.center,
              style: t.displaySmall?.copyWith(
                  color: AppColors.dark,
                  fontWeight: FontWeight.w900,
                  letterSpacing: -1),
            ),
            const SizedBox(height: 16),

            // Divider
            Container(height: 2, color: AppColors.dark),
            const SizedBox(height: 12),

            Text(
              '${formatPHP(amount)} THIS PERIOD',
              style: t.titleLarge?.copyWith(
                  color: AppColors.dark, fontWeight: FontWeight.w900),
            ),
            const SizedBox(height: 4),
            Text(
              '${pct.toStringAsFixed(1)}% OF TOTAL CRIMES',
              style: t.bodyLarge?.copyWith(color: AppColors.dark.withValues(alpha: 0.6)),
            ),

            const SizedBox(height: 12),
            Container(height: 2, color: AppColors.dark),
            const SizedBox(height: 12),
          ]),
        ),

        // Bottom strip
        Container(
          width: double.infinity,
          color: AppColors.dark,
          padding: const EdgeInsets.symmetric(vertical: 6),
          child: LocalizedText(
            'DEAD OR ALIVE',
            textAlign: TextAlign.center,
            style: t.titleSmall?.copyWith(
                color: Colors.white, fontWeight: FontWeight.w900, letterSpacing: 3),
          ),
        ),
      ]),
    );
  }
}
