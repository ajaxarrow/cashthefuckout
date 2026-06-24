import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';
import 'package:share_plus/share_plus.dart' show Share;
import 'package:cashthefuckout/core/theme/app_colors.dart';
import 'package:cashthefuckout/core/utils/currency_formatter.dart';
import 'package:cashthefuckout/core/widgets/brutalist_card.dart';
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
import 'package:cashthefuckout/core/utils/localized_text.dart';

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
          loading: () => const LocalizedText('REPORT'),
          error: (_, __) => const LocalizedText('REPORT'),
          data: (p) => Text(p?.title.toUpperCase() ?? 'REPORT'),
        ),
        actions: [
          IconButton(
            icon: PhosphorIcon(PhosphorIcons.export(PhosphorIconsStyle.bold)),
            tooltip: 'SHARE EVIDENCE',
            onPressed: () => _shareReport(context, ref, periodId, language, intensity, userName),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          period.when(
            loading: () => const SizedBox.shrink(),
            error: (_, __) => const SizedBox.shrink(),
            data: (p) => p == null ? const SizedBox.shrink() : Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(p.title.toUpperCase(), style: t.headlineLarge),
                Text(
                  '${formatDate(p.startDate)} → ${formatDate(p.endDate)}',
                  style: t.bodyMedium?.copyWith(color: AppColors.muted, letterSpacing: 1),
                ),
                const SizedBox(height: 24),
              ],
            ),
          ),

          fafo.when(
            loading: () => const Center(child: CircularProgressIndicator()),
            error: (_, __) => const SizedBox.shrink(),
            data: (result) => Center(
              child: FafoScoreGauge(
                score: result.score,
                label: result.getLabel(language),
                description: result.getDescription(language),
              ),
            ),
          ),
          const SizedBox(height: 24),

          summary.when(
            loading: () => const Center(child: CircularProgressIndicator()),
            error: (e, _) => Text('Error: $e'),
            data: (s) => Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              // 3-card metric row
              IntrinsicHeight(child: Row(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
                Expanded(child: BrutalistStatCard('Budget', formatPHP(s.totalBudget), valueColor: AppColors.accent)),
                const SizedBox(width: 8),
                Expanded(child: BrutalistStatCard('Spent', formatPHP(s.totalSpent), valueColor: AppColors.primary)),
                const SizedBox(width: 8),
                Expanded(child: BrutalistStatCard(
                  'Saved',
                  formatPHP(s.remaining.clamp(0, double.maxFinite)),
                  valueColor: s.remaining >= 0 ? AppColors.success : AppColors.danger,
                )),
              ])),
              const SizedBox(height: 16),

              // Brutal progress bar
              Container(
                height: 20,
                decoration: BoxDecoration(
                  color: AppColors.dark,
                  border: Border.all(color: AppColors.border, width: 2),
                ),
                child: FractionallySizedBox(
                  widthFactor: s.totalBudget > 0
                      ? (s.totalSpent / s.totalBudget).clamp(0.0, 1.0)
                      : 0,
                  alignment: Alignment.centerLeft,
                  child: Container(
                    color: s.totalSpent > s.totalBudget ? AppColors.danger : AppColors.primary,
                  ),
                ),
              ),
              const SizedBox(height: 6),
              Text(
                '${((s.totalSpent / (s.totalBudget > 0 ? s.totalBudget : 1)) * 100).toStringAsFixed(1)}% OF BUDGET BURNED',
                style: t.bodyMedium?.copyWith(color: AppColors.muted, letterSpacing: 1),
              ),
              const SizedBox(height: 16),

              IntrinsicHeight(child: Row(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
                Expanded(child: BrutalistStatCard('Burn Rate', '${formatPHP(s.burnRate)}/day', valueColor: AppColors.secondary)),
                const SizedBox(width: 8),
                Expanded(child: BrutalistStatCard(
                  'Days Until Broke',
                  s.daysUntilBroke >= 9999 ? 'SAFE' : '${s.daysUntilBroke}d',
                  valueColor: s.daysUntilBroke < 7 ? AppColors.danger : AppColors.success,
                )),
              ])),
              const SizedBox(height: 24),

              LocalizedText('SPENDING BREAKDOWN', style: t.headlineMedium),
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
                    padding: const EdgeInsets.only(bottom: 12),
                    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                      Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                        Text(catName.toUpperCase(), style: t.bodyMedium?.copyWith(fontWeight: FontWeight.w700)),
                        Text('${(pct * 100).toStringAsFixed(1)}% · ${formatPHP(entry.value)}', style: t.bodyMedium),
                      ]),
                      const SizedBox(height: 6),
                      Container(
                        height: 12,
                        decoration: BoxDecoration(
                          border: Border.all(color: AppColors.border, width: 1.5),
                        ),
                        child: FractionallySizedBox(
                          widthFactor: pct.toDouble(),
                          alignment: Alignment.centerLeft,
                          child: Container(color: AppColors.accent),
                        ),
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
                LocalizedText('FINANCIAL PERSONALITY', style: t.headlineMedium),
                const SizedBox(height: 8),
                BrutalistCard(
                  accentColor: AppColors.secondary,
                  child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    PhosphorIcon(
                      PhosphorIcons.userCircle(PhosphorIconsStyle.bold),
                      size: 36, color: AppColors.dark,
                    ),
                    const SizedBox(width: 12),
                    Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                      Text(profile.title.toUpperCase(), style: t.titleLarge?.copyWith(fontWeight: FontWeight.w900)),
                      const SizedBox(height: 4),
                      Text(profile.getDescription(language), style: t.bodyMedium),
                    ])),
                  ]),
                ),
                const SizedBox(height: 24),
              ]);
            },
          ),

          // Spending Autopsy
          ref.watch(autopsyProvider(periodId)).when(
            loading: () => const SizedBox.shrink(),
            error: (_, __) => const SizedBox.shrink(),
            data: (autopsy) {
              if (autopsy.biggestCrime == null) return const SizedBox.shrink();
              final catName = categories.valueOrNull
                      ?.where((c) => c.id == autopsy.biggestCrime!.categoryId)
                      .firstOrNull
                      ?.name ??
                  '?';
              return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                LocalizedText('SPENDING AUTOPSY', style: t.headlineMedium),
                const SizedBox(height: 8),
                BrutalistCard(
                  accentColor: AppColors.primary,
                  padding: const EdgeInsets.all(0),
                  child: Column(children: [
                    _AutopsyRow('BIGGEST CRIME',
                        '${formatPHP(autopsy.biggestCrime!.amount)} · $catName'),
                    const Divider(height: 1),
                    if (autopsy.peakHourBracket != null)
                      _AutopsyRow('PEAK HOUR',
                          '${autopsy.peakHourBracket!.replaceAll('\n', ' ')} (you knew)'),
                    if (autopsy.peakHourBracket != null) const Divider(height: 1),
                    if (autopsy.firstOverspendCategory != null)
                      _AutopsyRow('FIRST TO FALL', '${autopsy.firstOverspendCategory} budget'),
                    if (autopsy.firstOverspendCategory != null) const Divider(height: 1),
                    if (autopsy.finalBlow != null) ...[
                      _AutopsyRow('THE FINAL BLOW',
                          '${formatPHP(autopsy.finalBlow!.amount)} · ${autopsy.finalBlow!.expenseDate.substring(0, 10)}'),
                    ],
                  ]),
                ),
                const SizedBox(height: 24),
              ]);
            },
          ),

          // The Verdict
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
                LocalizedText('THE VERDICT', style: t.headlineMedium),
                const SizedBox(height: 8),
                BrutalistCard(
                  backgroundColor: AppColors.dark,
                  borderColor: AppColors.dark,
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

  static void _shareReport(
    BuildContext context,
    WidgetRef ref,
    String periodId,
    RoastLanguage language,
    RoastIntensity intensity,
    String? userName,
  ) {
    final summary = ref.read(periodSummaryProvider(periodId));
    final fafo = ref.read(fafoScoreProvider(periodId));
    final period = ref.read(fundingPeriodByIdProvider(periodId));

    final s = summary.valueOrNull;
    final f = fafo.valueOrNull;
    final p = period.valueOrNull;

    if (s == null || f == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: LocalizedText('LOADING DATA... TRY AGAIN.')),
      );
      return;
    }

    final roast = const RoastGenerator().forMonthlyReport(
      RoastContext(
        userName: userName,
        language: language,
        intensity: intensity,
        amount: 0,
        categoryName: '',
      ),
      fafoScore: f.score,
    );

    final report = '''
FINANCIAL CRIME REPORT
═══════════════════════
${p?.title.toUpperCase() ?? 'PERIOD REPORT'}
${p != null ? '${p.startDate.substring(0, 10)} → ${p.endDate.substring(0, 10)}' : ''}

FAFO SCORE: ${f.score}/100 — ${f.getLabel(language).toUpperCase()}

BUDGET:    ${formatPHP(s.totalBudget)}
SPENT:     ${formatPHP(s.totalSpent)}
REMAINING: ${formatPHP(s.remaining)}
BURN RATE: ${formatPHP(s.burnRate)}/day

THE VERDICT:
"$roast"

— Generated by CASHTHEFUCKOUT
   Financial Crimes Tracker
''';

    Share.share(report);
  }
}

class _AutopsyRow extends StatelessWidget {
  final String label;
  final String value;
  const _AutopsyRow(this.label, this.value);

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context).textTheme;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label,
              style: t.bodyMedium?.copyWith(
                  color: AppColors.muted, letterSpacing: 0.5)),
          Flexible(
            child: Text(value,
                textAlign: TextAlign.end,
                style: t.bodyLarge?.copyWith(fontWeight: FontWeight.w900)),
          ),
        ],
      ),
    );
  }
}
