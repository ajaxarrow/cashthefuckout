import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:cashthefuckout/core/theme/app_colors.dart';
import 'package:cashthefuckout/core/utils/currency_formatter.dart';
import 'package:cashthefuckout/core/widgets/brutalist_card.dart';
import 'package:cashthefuckout/features/analytics/presentation/providers/analytics_provider.dart';
import 'package:cashthefuckout/features/categories/presentation/providers/categories_provider.dart';
import 'package:cashthefuckout/core/utils/localized_text.dart';

class CriminalRecordScreen extends ConsumerWidget {
  const CriminalRecordScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final stats = ref.watch(lifetimeStatsProvider);
    final categories = ref.watch(categoriesProvider);
    final t = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(title: const LocalizedText('CRIMINAL RECORD')),
      body: stats.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => Center(child: Text('$e')),
        data: (s) => SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            // Header
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              color: AppColors.dark,
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                LocalizedText('ALL-TIME FINANCIAL CRIMES',
                    style: t.bodyMedium?.copyWith(color: Colors.white54, letterSpacing: 2)),
                const SizedBox(height: 4),
                Text(formatPHP(s.totalSpentAllTime),
                    style: t.displaySmall?.copyWith(
                        color: AppColors.primary, fontWeight: FontWeight.w900)),
                Text('${s.totalExpensesAllTime} transactions across ${s.totalPeriodsCount} operations',
                    style: t.bodyMedium?.copyWith(color: Colors.white60)),
              ]),
            ),
            const SizedBox(height: 24),

            // Biggest crime ever
            if (s.biggestCrimeEver != null) ...[
              LocalizedText('BIGGEST CRIME EVER', style: t.headlineMedium),
              const SizedBox(height: 12),
              BrutalistCard(
                accentColor: AppColors.primary,
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text(
                    formatPHP(s.biggestCrimeEver!.amount),
                    style: t.displaySmall?.copyWith(
                        color: AppColors.primary, fontWeight: FontWeight.w900),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    () {
                      final catName = categories.valueOrNull
                          ?.where((c) => c.id == s.biggestCrimeEver!.categoryId)
                          .firstOrNull
                          ?.name ?? 'Unknown category';
                      return '$catName · ${s.biggestCrimeEver!.expenseDate.substring(0, 10)}';
                    }(),
                    style: t.bodyLarge?.copyWith(color: AppColors.muted),
                  ),
                  if (s.biggestCrimeEver!.merchant != null) ...[
                    const SizedBox(height: 4),
                    Text(s.biggestCrimeEver!.merchant!,
                        style: t.bodyMedium?.copyWith(color: AppColors.muted)),
                  ],
                ]),
              ),
              const SizedBox(height: 24),
            ],

            // Worst and best operations
            if (s.worstPeriod != null || s.bestPeriod != null) ...[
              LocalizedText('HALL OF INFAMY', style: t.headlineMedium),
              const SizedBox(height: 12),
              if (s.worstPeriod != null)
                BrutalistCard(
                  accentColor: AppColors.danger,
                  child: _RecordRow(
                    label: 'WORST OPERATION',
                    title: s.worstPeriod!.title,
                    sub: '${s.worstPeriod!.startDate.substring(0, 10)} – ${s.worstPeriod!.endDate.substring(0, 10)}',
                    badge: 'CRIME SCENE',
                    badgeColor: AppColors.danger,
                    t: t,
                  ),
                ),
              if (s.worstPeriod != null) const SizedBox(height: 8),
              if (s.bestPeriod != null)
                BrutalistCard(
                  accentColor: AppColors.success,
                  child: _RecordRow(
                    label: 'BEST OPERATION',
                    title: s.bestPeriod!.title,
                    sub: '${s.bestPeriod!.startDate.substring(0, 10)} – ${s.bestPeriod!.endDate.substring(0, 10)}',
                    badge: 'LEAST TERRIBLE',
                    badgeColor: AppColors.success,
                    t: t,
                  ),
                ),
              const SizedBox(height: 24),
            ],

            // Summary stats
            BrutalistCard(
              backgroundColor: AppColors.dark,
              child: Column(children: [
                _DarkStatRow('TOTAL OPERATIONS', '${s.totalPeriodsCount}', t),
                const Divider(height: 1, color: Color(0xFF333333)),
                _DarkStatRow('TOTAL CRIMES', '${s.totalExpensesAllTime} transactions', t),
                const Divider(height: 1, color: Color(0xFF333333)),
                _DarkStatRow('ALL-TIME TOTAL', formatPHP(s.totalSpentAllTime), t),
              ]),
            ),

            const SizedBox(height: 32),
            Center(
              child: LocalizedText(
                'this is your legacy.',
                style: t.bodySmall?.copyWith(color: AppColors.muted, letterSpacing: 1),
              ),
            ),
            const SizedBox(height: 16),
          ]),
        ),
      ),
    );
  }
}

class _RecordRow extends StatelessWidget {
  final String label;
  final String title;
  final String sub;
  final String badge;
  final Color badgeColor;
  final TextTheme t;
  const _RecordRow({
    required this.label, required this.title, required this.sub,
    required this.badge, required this.badgeColor, required this.t,
  });

  @override
  Widget build(BuildContext context) {
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Text(label, style: t.bodyMedium?.copyWith(color: AppColors.muted, letterSpacing: 1)),
      const SizedBox(height: 4),
      Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
        Expanded(child: Text(title.toUpperCase(), style: t.titleLarge?.copyWith(fontWeight: FontWeight.w900))),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
          color: badgeColor,
          child: Text(badge, style: t.labelSmall?.copyWith(color: Colors.white, fontWeight: FontWeight.w900, letterSpacing: 1)),
        ),
      ]),
      Text(sub, style: t.bodySmall?.copyWith(color: AppColors.muted)),
    ]);
  }
}

class _DarkStatRow extends StatelessWidget {
  final String label;
  final String value;
  final TextTheme t;
  const _DarkStatRow(this.label, this.value, this.t);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
        Text(label, style: t.bodyMedium?.copyWith(color: Colors.white54, letterSpacing: 0.5)),
        Text(value, style: t.bodyLarge?.copyWith(color: Colors.white, fontWeight: FontWeight.w900)),
      ]),
    );
  }
}
