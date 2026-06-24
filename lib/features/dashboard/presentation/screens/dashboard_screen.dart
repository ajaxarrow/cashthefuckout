import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';
import 'package:cashthefuckout/features/analytics/presentation/providers/analytics_provider.dart';
import 'package:cashthefuckout/features/expenses/presentation/widgets/active_installments_widget.dart';
import 'package:cashthefuckout/features/fafo_score/presentation/providers/fafo_provider.dart';
import 'package:cashthefuckout/features/fafo_score/presentation/widgets/fafo_score_gauge.dart';
import 'package:cashthefuckout/features/funding_periods/presentation/providers/funding_periods_provider.dart';
import 'package:cashthefuckout/features/onboarding/domain/entities/user_settings.dart';
import 'package:cashthefuckout/features/onboarding/presentation/providers/settings_provider.dart';
import 'package:cashthefuckout/core/utils/currency_formatter.dart';
import 'package:cashthefuckout/core/theme/app_colors.dart';
import 'package:cashthefuckout/core/widgets/brutalist_card.dart';
import 'package:cashthefuckout/features/dashboard/presentation/widgets/financial_crimes_timeline.dart';
import 'package:cashthefuckout/core/database/app_database.dart';
import 'package:cashthefuckout/core/utils/localized_text.dart';
import 'package:cashthefuckout/core/widgets/net_worth_card.dart';
import 'package:cashthefuckout/features/dashboard/domain/dashboard_subtitles.dart';

class DashboardScreen extends ConsumerWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final settings = ref.watch(settingsProvider);
    final periods = ref.watch(fundingPeriodsProvider);
    final t = Theme.of(context).textTheme;

    final userName = settings.valueOrNull?.userName ?? 'BOSS';
    final lang = settings.valueOrNull?.roastLanguage ?? RoastLanguage.english;
    final titleIndex = DateTime.now().weekday % dashboardTitles.length;
    final dashTitle = dashboardTitles[titleIndex].getText(lang);
    final dashSubtitle = dashboardSubtitles[titleIndex % dashboardSubtitles.length].getText(lang);

    return Scaffold(
      appBar: AppBar(
        title: Text(dashTitle),
        centerTitle: false,
      ),
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ── Brutalist greeting banner ──────────────────────────────
            Container(
              width: double.infinity,
              color: AppColors.dark,
              padding: const EdgeInsets.fromLTRB(16, 14, 16, 14),
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(
                  'HEY ${userName.toUpperCase()}.',
                  style: t.headlineLarge?.copyWith(
                    color: AppColors.secondary,
                    fontWeight: FontWeight.w900,
                    letterSpacing: -0.5,
                  ),
                ),
                const SizedBox(height: 3),
                Text(dashSubtitle, style: t.bodySmall?.copyWith(color: AppColors.muted)),
              ]),
            ),
            Expanded(child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            // Daily Budget Cage
            _DailyBudgetCage(),
            const SizedBox(height: 16),

            // Streak tracker
            _StreakWidget(),
            const SizedBox(height: 24),

            // FAFO Score + Period Summary
            periods.when(
              loading: () => const Center(child: CircularProgressIndicator()),
              error: (_, __) => const SizedBox.shrink(),
              data: (list) {
                if (list.isEmpty) {
                  return BrutalistCard(
                    accentColor: AppColors.warning,
                    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                      LocalizedText('NO FUNDING PERIOD YET.', style: t.titleLarge?.copyWith(fontWeight: FontWeight.w900)),
                      const SizedBox(height: 4),
                      LocalizedText('GO TO BUDGET TAB TO CREATE ONE.', style: t.bodyMedium?.copyWith(color: AppColors.muted, letterSpacing: 1)),
                    ]),
                  );
                }
                final period = list.last;
                return _PeriodSection(periodId: period.id, periodTitle: period.title);
              },
            ),

            const SizedBox(height: 24),

            // Net Worth
            const NetWorthCard(),
            const SizedBox(height: 24),

            // Financial Arsenal
            const _FinancialArsenal(),
            const SizedBox(height: 24),

            const ActiveInstallmentsWidget(),
            const SizedBox(height: 24),

            periods.when(
              loading: () => const SizedBox.shrink(),
              error: (_, __) => const SizedBox.shrink(),
              data: (list) => list.isEmpty
                  ? const SizedBox.shrink()
                  : FinancialCrimesTimeline(periodId: list.last.id),
            ),
          ]),
        )),
      ],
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
    final settings = ref.watch(settingsProvider);
    final t = Theme.of(context).textTheme;

    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Text(periodTitle.toUpperCase(), style: t.titleLarge?.copyWith(fontWeight: FontWeight.w900)),
      const SizedBox(height: 16),

      fafo.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (_, __) => const SizedBox.shrink(),
        data: (result) {
          final lang = settings.valueOrNull?.roastLanguage ?? RoastLanguage.english;
          return GestureDetector(
            onTap: () => context.push('/analytics'),
            child: FafoScoreGauge(
              score: result.score,
              label: result.getLabel(lang),
              description: result.getDescription(lang),
            ),
          );
        },
      ),

      const SizedBox(height: 24),

      summary.when(
        loading: () => const SizedBox.shrink(),
        error: (_, __) => const SizedBox.shrink(),
        data: (s) => Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          IntrinsicHeight(child: Row(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
            Expanded(child: BrutalistStatCard(
              'Remaining', formatPHP(s.remaining),
              valueColor: s.remaining >= 0 ? AppColors.success : AppColors.danger,
              accentColor: s.remaining >= 0 ? AppColors.success : AppColors.danger,
              onTap: () => context.push('/accounts'),
            )),
            const SizedBox(width: 12),
            Expanded(child: BrutalistStatCard(
              'Spent', formatPHP(s.totalSpent),
              valueColor: AppColors.primary, accentColor: AppColors.primary,
              onTap: () => context.push('/expenses/history'),
            )),
          ])),
          const SizedBox(height: 12),
          IntrinsicHeight(child: Row(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
            Expanded(child: BrutalistStatCard(
              'Burn Rate', '${formatPHP(s.burnRate)}/day',
              valueColor: AppColors.secondaryDark, accentColor: AppColors.secondaryDark,
              onTap: () => context.push('/analytics'),
            )),
            const SizedBox(width: 12),
            Expanded(child: BrutalistStatCard(
              'Days Left',
              s.daysUntilBroke >= 9999 ? 'SAFE' : '${s.daysUntilBroke}d',
              valueColor: s.daysUntilBroke < 7 ? AppColors.danger : AppColors.accent,
              accentColor: s.daysUntilBroke < 7 ? AppColors.danger : AppColors.accent,
              onTap: () => context.push('/analytics'),
            )),
          ])),
          if (s.daysUntilBroke >= 0 && s.daysUntilBroke < 7) ...[
            const SizedBox(height: 12),
            _DeathwatchBanner(daysLeft: s.daysUntilBroke),
          ],
        ]),
      ),
    ]);
  }
}

class _DeathwatchBanner extends StatefulWidget {
  final int daysLeft;
  const _DeathwatchBanner({required this.daysLeft});
  @override
  State<_DeathwatchBanner> createState() => _DeathwatchBannerState();
}

class _DeathwatchBannerState extends State<_DeathwatchBanner>
    with SingleTickerProviderStateMixin {
  late final AnimationController _ctrl;
  late final Animation<double> _opacity;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(vsync: this, duration: const Duration(milliseconds: 800))
      ..repeat(reverse: true);
    _opacity = Tween(begin: 1.0, end: 0.5).animate(_ctrl);
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context).textTheme;
    final headline = widget.daysLeft == 0
        ? 'TOO LATE. YOU\'RE ALREADY BROKE.'
        : 'AT THIS RATE: BROKE IN ${widget.daysLeft} ${widget.daysLeft == 1 ? 'DAY' : 'DAYS'}';
    return FadeTransition(
      opacity: _opacity,
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        decoration: BoxDecoration(
          color: AppColors.primary,
          border: Border.all(color: AppColors.dark, width: 2),
        ),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(
            headline,
            style: t.titleLarge?.copyWith(
              color: Colors.white,
              fontWeight: FontWeight.w900,
              letterSpacing: 0.5,
            ),
          ),
          const SizedBox(height: 4),
          LocalizedText(
            widget.daysLeft == 0 ? 'The budget is gone. Act accordingly.' : 'Cut something. Anything. NOW.',
            style: t.bodyMedium?.copyWith(color: Colors.white70),
          ),
        ]),
      ),
    );
  }
}

class _DailyBudgetCage extends ConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final db = ref.watch(appDatabaseProvider);
    final t = Theme.of(context).textTheme;
    final today = DateTime.now().toIso8601String().substring(0, 10);

    return FutureBuilder(
      future: Future.wait([
        (db.select(db.userSettings)..where((r) => r.key.equals('daily_budget_limit'))).getSingleOrNull(),
        db.select(db.expenses).get(),
      ]),
      builder: (context, snap) {
        if (!snap.hasData) return const SizedBox.shrink();
        final limitRow = snap.data![0] as dynamic;
        final allExpenses = snap.data![1] as List<Expense>;
        final todayExpenses = allExpenses.where((e) => e.expenseDate.startsWith(today)).toList();

        final limit = double.tryParse(limitRow?.value ?? '') ?? 0;
        if (limit <= 0) return const SizedBox.shrink();

        final spent = todayExpenses.fold<double>(0, (s, e) => s + e.amount);
        final pct = (spent / limit).clamp(0.0, 1.0);
        final isOver = spent > limit;

        return BrutalistCard(
          accentColor: isOver ? AppColors.danger : AppColors.warning,
          padding: const EdgeInsets.all(14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                Row(children: [
                  PhosphorIcon(
                    PhosphorIcons.lock(PhosphorIconsStyle.bold),
                    size: 16,
                    color: isOver ? AppColors.danger : AppColors.warning,
                  ),
                  const SizedBox(width: 6),
                  LocalizedText(
                    'DAILY BUDGET CAGE',
                    style: t.labelLarge?.copyWith(
                      color: isOver ? AppColors.danger : AppColors.muted,
                      letterSpacing: 1.5,
                      fontSize: 10,
                    ),
                  ),
                ]),
                LocalizedText(
                  isOver ? 'OVER BUDGET. STOP.' : 'STILL ALIVE',
                  style: t.labelLarge?.copyWith(
                    color: isOver ? AppColors.danger : AppColors.success,
                    fontWeight: FontWeight.w900,
                    fontSize: 10,
                    letterSpacing: 1.5,
                  ),
                ),
              ]),
              const SizedBox(height: 8),
              Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                LocalizedText(
                  "TODAY'S DAMAGE",
                  style: t.bodyMedium?.copyWith(color: AppColors.muted, letterSpacing: 0.5),
                ),
                Text(
                  '${formatPHP(spent)} / ${formatPHP(limit)}',
                  style: t.titleLarge?.copyWith(fontWeight: FontWeight.w900, color: isOver ? AppColors.danger : AppColors.dark),
                ),
              ]),
              const SizedBox(height: 8),
              Container(
                height: 14,
                decoration: BoxDecoration(
                  color: AppColors.dark,
                  border: Border.all(color: AppColors.border, width: 2),
                ),
                child: FractionallySizedBox(
                  widthFactor: pct,
                  alignment: Alignment.centerLeft,
                  child: Container(color: isOver ? AppColors.danger : AppColors.warning),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class _StreakWidget extends ConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final db = ref.watch(appDatabaseProvider);
    final t = Theme.of(context).textTheme;

    return FutureBuilder(
      future: Future.wait([
        (db.select(db.userSettings)..where((r) => r.key.equals('daily_budget_limit'))).getSingleOrNull(),
        db.select(db.expenses).get(),
      ]),
      builder: (context, snap) {
        if (!snap.hasData) return const SizedBox.shrink();
        final limitRow = snap.data![0] as dynamic;
        final allExpenses = snap.data![1] as List<Expense>;

        final limit = double.tryParse(limitRow?.value ?? '') ?? 0;
        if (limit <= 0) return const SizedBox.shrink();

        final streak = _computeStreak(allExpenses, limit);
        if (streak == 0) return const SizedBox.shrink();

        return BrutalistCard(
          accentColor: AppColors.primary,
          padding: const EdgeInsets.all(14),
          child: Row(children: [
            PhosphorIcon(
              PhosphorIcons.fire(PhosphorIconsStyle.fill),
              size: 32,
              color: AppColors.primary,
            ),
            const SizedBox(width: 12),
            Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(
                'ON BEHAVIOR STREAK: $streak ${streak == 1 ? 'DAY' : 'DAYS'}',
                style: t.titleLarge?.copyWith(fontWeight: FontWeight.w900),
              ),
              Text(
                'Under budget for $streak consecutive ${streak == 1 ? 'day' : 'days'}. Keep going.',
                style: t.bodyMedium?.copyWith(color: AppColors.muted),
              ),
            ]),
          ]),
        );
      },
    );
  }

  int _computeStreak(List<Expense> expenses, double dailyLimit) {
    final byDay = <String, double>{};
    for (final e in expenses) {
      final day = e.expenseDate.substring(0, 10);
      byDay[day] = (byDay[day] ?? 0) + e.amount;
    }

    int streak = 0;
    final today = DateTime.now();
    for (var i = 0; i < 365; i++) {
      final day = today.subtract(Duration(days: i)).toIso8601String().substring(0, 10);
      final spent = byDay[day] ?? 0;
      if (spent > dailyLimit) break;
      streak++;
    }
    return streak;
  }
}

class _FinancialArsenal extends StatelessWidget {
  const _FinancialArsenal();

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context).textTheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        LocalizedText('FINANCIAL ARSENAL', style: t.headlineMedium),
        const SizedBox(height: 12),
        IntrinsicHeight(child: Row(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
          Expanded(child: _ArsenalTile(
            icon: PhosphorIcons.handshake(PhosphorIconsStyle.bold),
            label: 'UTANG\nTRACKER',
            accentColor: AppColors.danger,
            route: '/debts',
          )),
          const SizedBox(width: 8),
          Expanded(child: _ArsenalTile(
            icon: PhosphorIcons.target(PhosphorIconsStyle.bold),
            label: 'OP: NOT\nBROKE',
            accentColor: AppColors.success,
            route: '/goals',
          )),
        ])),
        const SizedBox(height: 8),
        IntrinsicHeight(child: Row(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
          Expanded(child: _ArsenalTile(
            icon: PhosphorIcons.arrowsLeftRight(PhosphorIconsStyle.bold),
            label: 'FUND\nTRANSFER',
            accentColor: AppColors.secondary,
            route: '/transfers/add',
          )),
          const SizedBox(width: 8),
          Expanded(child: _ArsenalTile(
            icon: PhosphorIcons.bank(PhosphorIconsStyle.bold),
            label: 'ACCOUNTS',
            accentColor: AppColors.accent,
            route: '/accounts',
          )),
        ])),
        const SizedBox(height: 8),
        IntrinsicHeight(child: Row(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
          Expanded(child: _ArsenalTile(
            icon: PhosphorIcons.trendUp(PhosphorIconsStyle.bold),
            label: 'INVESTMENTS',
            accentColor: AppColors.success,
            route: '/investments',
          )),
          const SizedBox(width: 8),
          Expanded(child: _ArsenalTile(
            icon: PhosphorIcons.skull(PhosphorIconsStyle.bold),
            label: 'MOST WANTED',
            accentColor: AppColors.primary,
            route: '/wanted-posters',
          )),
        ])),
      ],
    );
  }
}

class _ArsenalTile extends StatelessWidget {
  final PhosphorIconData icon;
  final String label;
  final Color accentColor;
  final String route;
  const _ArsenalTile({required this.icon, required this.label, required this.accentColor, required this.route});

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context).textTheme;
    return GestureDetector(
      onTap: () => context.push(route),
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          border: Border(
            left: BorderSide(color: accentColor, width: 4),
            top: BorderSide(color: AppColors.border, width: 2),
            right: BorderSide(color: AppColors.border, width: 2),
            bottom: BorderSide(color: AppColors.border, width: 2),
          ),
        ),
        child: Row(children: [
          PhosphorIcon(icon, size: 22, color: accentColor),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              label,
              style: t.labelLarge?.copyWith(fontWeight: FontWeight.w900, letterSpacing: 0.5, height: 1.2),
            ),
          ),
          PhosphorIcon(PhosphorIcons.arrowRight(PhosphorIconsStyle.bold), size: 14, color: AppColors.muted),
        ]),
      ),
    );
  }
}
