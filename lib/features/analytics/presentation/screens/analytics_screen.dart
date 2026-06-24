import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';
import 'package:cashthefuckout/core/theme/app_colors.dart';
import 'package:cashthefuckout/core/utils/currency_formatter.dart';
import 'package:cashthefuckout/core/widgets/brutalist_card.dart';
import 'package:cashthefuckout/core/widgets/brutalist_empty_state.dart';
import 'package:cashthefuckout/features/accounts/presentation/providers/accounts_provider.dart';
import 'package:cashthefuckout/features/analytics/domain/entities/financial_personality.dart';
import 'package:cashthefuckout/features/analytics/presentation/providers/analytics_provider.dart';
import 'package:cashthefuckout/features/categories/presentation/providers/categories_provider.dart';
import 'package:cashthefuckout/features/debts/presentation/providers/debt_provider.dart';
import 'package:cashthefuckout/features/fafo_score/presentation/providers/fafo_provider.dart';
import 'package:cashthefuckout/features/fafo_score/presentation/widgets/fafo_score_gauge.dart';
import 'package:cashthefuckout/features/funding_periods/presentation/providers/funding_periods_provider.dart';
import 'package:cashthefuckout/features/onboarding/domain/entities/user_settings.dart';
import 'package:cashthefuckout/features/onboarding/presentation/providers/settings_provider.dart';
import 'package:cashthefuckout/core/utils/localized_text.dart';

class AnalyticsScreen extends ConsumerWidget {
  const AnalyticsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final periods = ref.watch(fundingPeriodsProvider);

    return Scaffold(
      appBar: AppBar(title: const LocalizedText('ANALYTICS')),
      body: periods.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => Center(child: Text('$e')),
        data: (periodList) {
          if (periodList.isEmpty) {
            return BrutalistEmptyState(
              icon: PhosphorIcons.chartBar(PhosphorIconsStyle.bold),
              title: 'NO DATA YET.',
              subtitle: 'CREATE A FUNDING PERIOD TO SEE YOUR FINANCIAL CRIMES.',
            );
          }
          return _AnalyticsContent(periodId: periodList.last.id);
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
    final settings = ref.watch(settingsProvider);
    final accounts = ref.watch(accountsProvider);
    final debts = ref.watch(allDebtsProvider);
    final t = Theme.of(context).textTheme;

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          fafo.when(
            loading: () => const Center(child: CircularProgressIndicator()),
            error: (_, __) => const SizedBox.shrink(),
            data: (result) {
              final lang = settings.valueOrNull?.roastLanguage ?? RoastLanguage.english;
              return Center(
                child: FafoScoreGauge(
                  score: result.score,
                  label: result.getLabel(lang),
                  description: result.getDescription(lang),
                ),
              );
            },
          ),
          const SizedBox(height: 24),

          // ── Net Worth / How Fucked Are You ─────────────────────────────────
          _buildNetWorthSection(context, accounts, debts, t),
          const SizedBox(height: 24),

          // ── Period Summary ─────────────────────────────────────────────────
          summary.when(
            loading: () => const Center(child: CircularProgressIndicator()),
            error: (e, _) => Text('Error: $e'),
            data: (s) => Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                LocalizedText('PERIOD SUMMARY', style: t.headlineMedium),
                const SizedBox(height: 12),
                BrutalistCard(
                  padding: const EdgeInsets.all(0),
                  child: Column(
                    children: [
                      _StatRow('Total Budget', formatPHP(s.totalBudget)),
                      const Divider(height: 1),
                      _StatRow('Total Spent', formatPHP(s.totalSpent), isNegative: true),
                      const Divider(height: 1),
                      _StatRow('Remaining', formatPHP(s.remaining), highlight: s.remaining >= 0),
                      const Divider(height: 1),
                      _StatRow('Burn Rate', '${formatPHP(s.burnRate)}/day'),
                      const Divider(height: 1),
                      _StatRow(
                        'Days Until Broke',
                        s.daysUntilBroke >= 9999 ? 'NOT BROKE YET' : '${s.daysUntilBroke} DAYS',
                        isNegative: s.daysUntilBroke < 7,
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 12),
                Container(
                  height: 16,
                  decoration: BoxDecoration(
                    border: Border.all(color: AppColors.border, width: 2),
                  ),
                  child: ClipRect(
                    child: FractionallySizedBox(
                      widthFactor: s.totalBudget > 0
                          ? (s.totalSpent / s.totalBudget).clamp(0.0, 1.0)
                          : 0,
                      alignment: Alignment.centerLeft,
                      child: Container(
                        color: s.totalSpent > s.totalBudget
                            ? AppColors.danger
                            : AppColors.primary,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  '${((s.totalSpent / (s.totalBudget > 0 ? s.totalBudget : 1)) * 100).toStringAsFixed(1)}% OF BUDGET BURNED',
                  style: t.bodyMedium?.copyWith(color: AppColors.muted, letterSpacing: 1),
                ),
                const SizedBox(height: 24),
                LocalizedText('SPENDING BY CATEGORY', style: t.headlineMedium),
                const SizedBox(height: 12),
                ..._buildCategoryRows(s, categories, t),
              ],
            ),
          ),

          // ── Time-of-Day Analysis ──────────────────────────────────────────
          ref.watch(timeOfDayProvider(periodId)).when(
            loading: () => const SizedBox.shrink(),
            error: (_, __) => const SizedBox.shrink(),
            data: (brackets) {
              final total = brackets.values.fold(0.0, (s, v) => s + v);
              if (total <= 0) return const SizedBox.shrink();
              final peak = brackets.entries.reduce((a, b) => a.value > b.value ? a : b).key;
              final peakLabel = peak.replaceAll('\n', ' ');
              final peakPct = (brackets[peak]! / total * 100).toStringAsFixed(0);
              return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                const SizedBox(height: 24),
                LocalizedText('WHEN DO YOU CRIME?', style: t.headlineMedium),
                const SizedBox(height: 12),
                ...brackets.entries.map((entry) {
                  final pct = total > 0 ? entry.value / total : 0.0;
                  final isPeak = entry.key == peak;
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 10),
                    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                      Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                        Text(
                          entry.key.replaceAll('\n', ' '),
                          style: t.bodyMedium?.copyWith(
                            fontWeight: isPeak ? FontWeight.w900 : FontWeight.normal,
                            color: isPeak ? AppColors.primary : null,
                          ),
                        ),
                        Text(
                          formatPHP(entry.value),
                          style: t.bodyMedium?.copyWith(fontWeight: FontWeight.w700),
                        ),
                      ]),
                      const SizedBox(height: 4),
                      Container(
                        height: 12,
                        decoration: BoxDecoration(border: Border.all(color: AppColors.border, width: 1.5)),
                        child: FractionallySizedBox(
                          widthFactor: pct,
                          alignment: Alignment.centerLeft,
                          child: Container(color: isPeak ? AppColors.primary : AppColors.accent),
                        ),
                      ),
                    ]),
                  );
                }),
                const SizedBox(height: 6),
                Text(
                  'You spend $peakPct% of your money $peakLabel. Noted.',
                  style: t.bodyMedium?.copyWith(color: AppColors.muted, letterSpacing: 0.3),
                ),
              ]);
            },
          ),

          // ── Financial Personality ──────────────────────────────────────────
          personality.when(
            loading: () => const SizedBox.shrink(),
            error: (_, __) => const SizedBox.shrink(),
            data: (key) {
              final profile = FinancialPersonality.forKey(key);
              return settings.when(
                loading: () => const SizedBox.shrink(),
                error: (_, __) => const SizedBox.shrink(),
                data: (userSettings) => Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 24),
                    LocalizedText('FINANCIAL PERSONALITY', style: t.headlineMedium),
                    const SizedBox(height: 12),
                    BrutalistCard(
                      accentColor: AppColors.secondary,
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          PhosphorIcon(
                            PhosphorIcons.userCircle(PhosphorIconsStyle.bold),
                            size: 40,
                            color: AppColors.dark,
                          ),
                          const SizedBox(width: 16),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(profile.title.toUpperCase(), style: t.titleLarge?.copyWith(fontWeight: FontWeight.w900)),
                                const SizedBox(height: 4),
                                Text(profile.getDescription(userSettings.roastLanguage), style: t.bodyMedium),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 16),
                  ],
                ),
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _buildNetWorthSection(
    BuildContext context,
    AsyncValue<List<dynamic>> accounts,
    AsyncValue<List<dynamic>> debts,
    TextTheme t,
  ) {
    final totalAssets = accounts.valueOrNull
        ?.where((a) => !(a.isArchived as bool))
        .fold<double>(0, (sum, a) => sum + (a.currentBalance as double)) ?? 0;

    final totalDebtsOwed = debts.valueOrNull
        ?.where((d) => (d.isOwedByMe as bool) && !(d.isSettled as bool))
        .fold<double>(0, (sum, d) => sum + (d.amount as double)) ?? 0;

    final netWorth = totalAssets - totalDebtsOwed;

    String label;
    Color labelColor;
    if (netWorth < 0) {
      label = 'SEND HELP';
      labelColor = AppColors.danger;
    } else if (netWorth < 50000) {
      label = 'SURVIVING';
      labelColor = AppColors.primary;
    } else if (netWorth < 100000) {
      label = 'FUNCTIONAL HUMAN';
      labelColor = AppColors.secondary;
    } else {
      label = 'DOING OKAY';
      labelColor = AppColors.success;
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        LocalizedText('HOW FUCKED ARE YOU?', style: t.headlineMedium),
        const SizedBox(height: 12),
        BrutalistCard(
          accentColor: netWorth < 0 ? AppColors.danger : AppColors.success,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  LocalizedText('TOTAL ASSETS', style: t.bodyMedium?.copyWith(color: AppColors.muted, letterSpacing: 1)),
                  Text(formatPHP(totalAssets), style: t.bodyLarge?.copyWith(fontWeight: FontWeight.w900, color: AppColors.success)),
                ],
              ),
              const SizedBox(height: 8),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  LocalizedText('TOTAL DEBTS', style: t.bodyMedium?.copyWith(color: AppColors.muted, letterSpacing: 1)),
                  Text('-${formatPHP(totalDebtsOwed)}', style: t.bodyLarge?.copyWith(fontWeight: FontWeight.w900, color: AppColors.danger)),
                ],
              ),
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 10),
                child: Divider(height: 1, thickness: 2, color: AppColors.border),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  LocalizedText('NET WORTH', style: t.titleLarge?.copyWith(fontWeight: FontWeight.w900)),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text(
                        formatPHP(netWorth),
                        style: t.titleLarge?.copyWith(fontWeight: FontWeight.w900, color: netWorth < 0 ? AppColors.danger : AppColors.success),
                      ),
                      Text(label, style: t.labelLarge?.copyWith(color: labelColor, letterSpacing: 1.5)),
                    ],
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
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
      final pct = (s.totalSpent as double) > 0 ? entry.value / s.totalSpent : 0.0;
      return Padding(
        padding: const EdgeInsets.only(bottom: 12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(catName.toUpperCase(), style: t.bodyMedium?.copyWith(fontWeight: FontWeight.w700, letterSpacing: 0.5)),
                Text(
                  '${(pct * 100).toStringAsFixed(1)}% — ${formatPHP(entry.value)}',
                  style: t.bodyMedium?.copyWith(fontWeight: FontWeight.w600),
                ),
              ],
            ),
            const SizedBox(height: 6),
            Container(
              height: 12,
              decoration: BoxDecoration(
                border: Border.all(color: AppColors.border, width: 1.5),
              ),
              child: FractionallySizedBox(
                widthFactor: pct,
                alignment: Alignment.centerLeft,
                child: Container(color: AppColors.accent),
              ),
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
      padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label.toUpperCase(),
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: AppColors.muted,
                    letterSpacing: 0.5,
                  )),
          Text(
            value,
            style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                  fontWeight: FontWeight.w900,
                  color: color,
                ),
          ),
        ],
      ),
    );
  }
}
