import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';
import 'package:cashthefuckout/core/theme/app_colors.dart';
import 'package:cashthefuckout/core/utils/currency_formatter.dart';
import 'package:cashthefuckout/core/utils/localized_text.dart';
import 'package:cashthefuckout/core/widgets/brutalist_card.dart';
import 'package:cashthefuckout/features/analytics/data/repositories/analytics_repository.dart';
import 'package:cashthefuckout/features/analytics/domain/entities/financial_personality.dart';
import 'package:cashthefuckout/features/analytics/presentation/providers/analytics_provider.dart';
import 'package:cashthefuckout/features/onboarding/domain/entities/user_settings.dart';
import 'package:cashthefuckout/features/onboarding/presentation/providers/settings_provider.dart';

class RapSheetScreen extends ConsumerWidget {
  const RapSheetScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final t = Theme.of(context).textTheme;
    final settings = ref.watch(settingsProvider);
    final language = settings.valueOrNull?.roastLanguage ?? RoastLanguage.english;

    final personalityAsync = ref.watch(lifetimePersonalityProvider);
    final timeAsync = ref.watch(lifetimeTimeOfDayProvider);
    final badgesAsync = ref.watch(villainBadgesProvider);
    final statsAsync = ref.watch(lifetimeStatsProvider);

    return Scaffold(
      appBar: AppBar(
        title: Row(children: [
          PhosphorIcon(PhosphorIcons.fingerprint(PhosphorIconsStyle.bold), size: 20, color: AppColors.accent),
          const SizedBox(width: 8),
          const LocalizedText('RAP SHEET'),
        ]),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ── Archetype ──────────────────────────────────────────────────
            LocalizedText('YOUR ARCHETYPE', style: t.headlineMedium),
            const SizedBox(height: 4),
            LocalizedText('What kind of financial criminal you are.', style: t.bodySmall?.copyWith(color: AppColors.muted)),
            const SizedBox(height: 12),
            personalityAsync.when(
              loading: () => const SizedBox.shrink(),
              error: (_, __) => const SizedBox.shrink(),
              data: (key) {
                final p = FinancialPersonality.forKey(key);
                return BrutalistCard(
                  accentColor: AppColors.accent,
                  child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Container(
                      width: 56,
                      height: 56,
                      color: AppColors.accent,
                      child: Center(
                        child: PhosphorIcon(
                          _personalityIcon(p.iconName),
                          size: 28,
                          color: AppColors.dark,
                        ),
                      ),
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                        Text(
                          p.title.toUpperCase(),
                          style: t.titleMedium?.copyWith(fontWeight: FontWeight.w900, letterSpacing: 1),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          p.getDescription(language),
                          style: t.bodyMedium?.copyWith(color: AppColors.muted, height: 1.4),
                        ),
                      ]),
                    ),
                  ]),
                );
              },
            ),
            const SizedBox(height: 24),

            // ── Badges ─────────────────────────────────────────────────────
            LocalizedText('BADGES OF DISGRACE', style: t.headlineMedium),
            const SizedBox(height: 4),
            LocalizedText('Earned through consistent financial crimes.', style: t.bodySmall?.copyWith(color: AppColors.muted)),
            const SizedBox(height: 12),
            badgesAsync.when(
              loading: () => const SizedBox.shrink(),
              error: (_, __) => const SizedBox.shrink(),
              data: (badges) => Column(
                children: badges.map((badge) => Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: badge.unlocked ? AppColors.dark : Colors.transparent,
                      border: Border.all(
                        color: badge.unlocked ? AppColors.secondary : AppColors.border,
                        width: badge.unlocked ? 2 : 1,
                      ),
                    ),
                    child: Row(children: [
                      Container(
                        width: 36,
                        height: 36,
                        color: badge.unlocked ? AppColors.secondary : AppColors.border,
                        child: Center(
                          child: PhosphorIcon(
                            badge.unlocked
                                ? PhosphorIcons.skull(PhosphorIconsStyle.bold)
                                : PhosphorIcons.lock(PhosphorIconsStyle.bold),
                            size: 18,
                            color: badge.unlocked ? AppColors.dark : AppColors.muted,
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                          Text(
                            badge.label,
                            style: t.labelLarge?.copyWith(
                              fontWeight: FontWeight.w900,
                              letterSpacing: 1,
                              color: badge.unlocked ? Colors.white : AppColors.muted,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            badge.description,
                            style: t.bodySmall?.copyWith(
                              color: badge.unlocked ? Colors.white54 : AppColors.muted,
                            ),
                          ),
                        ]),
                      ),
                      if (badge.unlocked) ...[
                        const SizedBox(width: 8),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                          color: AppColors.secondary,
                          child: Text(
                            'EARNED',
                            style: t.labelSmall?.copyWith(
                              color: AppColors.dark,
                              fontWeight: FontWeight.w900,
                              letterSpacing: 1,
                            ),
                          ),
                        ),
                      ],
                    ]),
                  ),
                )).toList(),
              ),
            ),
            const SizedBox(height: 24),

            // ── Crime Schedule ─────────────────────────────────────────────
            LocalizedText('CRIME SCHEDULE', style: t.headlineMedium),
            const SizedBox(height: 4),
            LocalizedText('When you commit the most financial sins.', style: t.bodySmall?.copyWith(color: AppColors.muted)),
            const SizedBox(height: 12),
            timeAsync.when(
              loading: () => const SizedBox.shrink(),
              error: (_, __) => const SizedBox.shrink(),
              data: (brackets) => _CrimeScheduleGrid(brackets: brackets),
            ),
            const SizedBox(height: 24),

            // ── Hall of Infamy ─────────────────────────────────────────────
            LocalizedText('HALL OF INFAMY', style: t.headlineMedium),
            const SizedBox(height: 4),
            LocalizedText('The numbers that will haunt you.', style: t.bodySmall?.copyWith(color: AppColors.muted)),
            const SizedBox(height: 12),
            statsAsync.when(
              loading: () => const SizedBox.shrink(),
              error: (_, __) => const SizedBox.shrink(),
              data: (stats) => _HallOfInfamy(stats: stats, textTheme: t),
            ),
            const SizedBox(height: 8),
            GestureDetector(
              onTap: () => context.push('/criminal-record'),
              child: BrutalistCard(
                accentColor: AppColors.primary,
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                child: Row(children: [
                  PhosphorIcon(PhosphorIcons.skull(PhosphorIconsStyle.bold), color: AppColors.primary, size: 20),
                  const SizedBox(width: 12),
                  Expanded(child: Text('CRIMINAL RECORD', style: t.titleMedium?.copyWith(fontWeight: FontWeight.w900, letterSpacing: 1))),
                  PhosphorIcon(PhosphorIcons.arrowRight(PhosphorIconsStyle.bold), size: 14, color: AppColors.muted),
                ]),
              ),
            ),
            const SizedBox(height: 32),
          ],
        ),
      ),
    );
  }

  PhosphorIconData _personalityIcon(String iconName) {
    switch (iconName) {
      case 'books':                  return PhosphorIcons.books(PhosphorIconsStyle.bold);
      case 'motorcycle':             return PhosphorIcons.motorcycle(PhosphorIconsStyle.bold);
      case 'shoppingCart':           return PhosphorIcons.shoppingCart(PhosphorIconsStyle.bold);
      case 'piggyBank':              return PhosphorIcons.piggyBank(PhosphorIconsStyle.bold);
      case 'lightning':              return PhosphorIcons.lightning(PhosphorIconsStyle.bold);
      case 'arrowsCounterClockwise': return PhosphorIcons.arrowsCounterClockwise(PhosphorIconsStyle.bold);
      case 'scales':                 return PhosphorIcons.scales(PhosphorIconsStyle.bold);
      default:                       return PhosphorIcons.question(PhosphorIconsStyle.bold);
    }
  }
}

class _CrimeScheduleGrid extends StatelessWidget {
  final Map<String, double> brackets;
  const _CrimeScheduleGrid({required this.brackets});

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context).textTheme;
    final maxAmount = brackets.values.fold(0.0, (a, b) => b > a ? b : a);
    final entries = brackets.entries.toList();

    Widget cell(MapEntry<String, double> entry) {
      final isTop = maxAmount > 0 && entry.value == maxAmount;
      final lines = entry.key.split('\n');
      return Expanded(
        child: Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: isTop ? AppColors.primary : AppColors.dark,
            border: Border.all(color: isTop ? AppColors.primary : AppColors.border, width: 2),
          ),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(lines[0], style: t.labelLarge?.copyWith(fontWeight: FontWeight.w900, color: Colors.white, fontSize: 11)),
            if (lines.length > 1)
              Text(lines[1], style: t.bodySmall?.copyWith(color: Colors.white54, fontSize: 10)),
            const SizedBox(height: 8),
            Text(formatPHP(entry.value), style: t.titleSmall?.copyWith(fontWeight: FontWeight.w900, color: Colors.white)),
            if (isTop) ...[
              const SizedBox(height: 4),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                color: Colors.white,
                child: Text('PEAK', style: t.labelSmall?.copyWith(color: AppColors.primary, fontWeight: FontWeight.w900, fontSize: 9)),
              ),
            ],
          ]),
        ),
      );
    }

    return Column(children: [
      Row(children: [
        cell(entries[0]),
        const SizedBox(width: 8),
        cell(entries[1]),
      ]),
      const SizedBox(height: 8),
      Row(children: [
        cell(entries[2]),
        const SizedBox(width: 8),
        cell(entries[3]),
      ]),
    ]);
  }
}

class _HallOfInfamy extends StatelessWidget {
  final LifetimeStats stats;
  final TextTheme textTheme;
  const _HallOfInfamy({required this.stats, required this.textTheme});

  @override
  Widget build(BuildContext context) {
    final t = textTheme;
    return BrutalistCard(
      accentColor: AppColors.secondary,
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Row(children: [
          Expanded(child: _StatCell(label: 'TOTAL SPENT', value: formatPHP(stats.totalSpentAllTime), t: t)),
          Container(width: 1, height: 48, color: AppColors.border),
          Expanded(child: _StatCell(label: 'TOTAL CRIMES', value: '${stats.totalExpensesAllTime}', t: t)),
        ]),
        Divider(color: AppColors.border, height: 1),
        if (stats.biggestCrimeEver != null) ...[
          const SizedBox(height: 12),
          Text('BIGGEST CRIME EVER', style: t.labelMedium?.copyWith(color: AppColors.muted, letterSpacing: 1)),
          const SizedBox(height: 4),
          Text(
            formatPHP(stats.biggestCrimeEver!.amount),
            style: t.headlineLarge?.copyWith(fontWeight: FontWeight.w900, color: AppColors.primary),
          ),
          const SizedBox(height: 2),
          Text(
            stats.biggestCrimeEver!.expenseDate.substring(0, 10),
            style: t.bodySmall?.copyWith(color: AppColors.muted),
          ),
        ],
      ]),
    );
  }
}

class _StatCell extends StatelessWidget {
  final String label;
  final String value;
  final TextTheme t;
  const _StatCell({required this.label, required this.value, required this.t});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(12),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(label, style: t.labelSmall?.copyWith(color: AppColors.muted, letterSpacing: 1)),
        const SizedBox(height: 4),
        Text(value, style: t.titleMedium?.copyWith(fontWeight: FontWeight.w900)),
      ]),
    );
  }
}
