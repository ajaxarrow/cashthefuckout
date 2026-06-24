import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';
import 'package:cashthefuckout/core/theme/app_colors.dart';
import 'package:cashthefuckout/core/utils/currency_formatter.dart';
import 'package:cashthefuckout/core/widgets/brutalist_card.dart';
import 'package:cashthefuckout/features/analytics/presentation/providers/net_worth_provider.dart';

class NetWorthCard extends ConsumerWidget {
  const NetWorthCard({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final nw = ref.watch(netWorthProvider);
    final t = Theme.of(context).textTheme;

    return nw.when(
      loading: () => const SizedBox.shrink(),
      error: (_, __) => const SizedBox.shrink(),
      data: (summary) => GestureDetector(
        onTap: () => _showBreakdown(context, summary),
        child: BrutalistCard(
          accentColor: AppColors.accent,
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(children: [
                    PhosphorIcon(PhosphorIcons.chartPieSlice(PhosphorIconsStyle.bold), size: 16, color: AppColors.accent),
                    const SizedBox(width: 6),
                    Text('TOTAL ASSETS', style: t.labelLarge?.copyWith(color: AppColors.muted, letterSpacing: 1.5, fontSize: 10)),
                  ]),
                  Row(children: [
                    Text('TAP TO BREAK DOWN', style: t.labelSmall?.copyWith(color: AppColors.muted, fontSize: 8, letterSpacing: 1)),
                    const SizedBox(width: 4),
                    PhosphorIcon(PhosphorIcons.arrowRight(PhosphorIconsStyle.bold), size: 12, color: AppColors.muted),
                  ]),
                ],
              ),
              const SizedBox(height: 6),
              Text(
                formatPHP(summary.total),
                style: t.headlineMedium?.copyWith(fontWeight: FontWeight.w900, color: AppColors.accent),
              ),
              const SizedBox(height: 14),
              Row(children: [
                _MiniPill('CASH', summary.bankBalances, AppColors.secondary),
                const SizedBox(width: 8),
                _MiniPill('OWED TO ME', summary.receivables, AppColors.success),
                const SizedBox(width: 8),
                _MiniPill('INVESTED', summary.investmentValue, AppColors.accent),
              ]),
            ],
          ),
        ),
      ),
    );
  }

  void _showBreakdown(BuildContext context, NetWorthSummary nw) {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      builder: (ctx) => _BreakdownSheet(nw: nw),
    );
  }
}

class _MiniPill extends StatelessWidget {
  final String label;
  final double amount;
  final Color color;
  const _MiniPill(this.label, this.amount, this.color);

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context).textTheme;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 7),
        decoration: BoxDecoration(
          border: Border(left: BorderSide(color: color, width: 3)),
          color: isDark ? const Color(0xFF111111) : AppColors.background,
        ),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(label, style: t.labelSmall?.copyWith(color: AppColors.muted, fontSize: 8, letterSpacing: 1, fontWeight: FontWeight.w900)),
          const SizedBox(height: 2),
          Text(
            formatPHP(amount),
            style: t.bodySmall?.copyWith(color: color, fontWeight: FontWeight.w900, fontSize: 11),
            overflow: TextOverflow.ellipsis,
          ),
        ]),
      ),
    );
  }
}

// ── Breakdown sheet ────────────────────────────────────────────────────────────

class _BreakdownSheet extends StatelessWidget {
  final NetWorthSummary nw;
  const _BreakdownSheet({required this.nw});

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context).textTheme;

    return DraggableScrollableSheet(
      expand: false,
      initialChildSize: 0.75,
      minChildSize: 0.4,
      maxChildSize: 0.95,
      builder: (ctx, scrollCtrl) => Column(
        children: [
          // drag handle
          Container(
            width: 40, height: 4,
            margin: const EdgeInsets.symmetric(vertical: 10),
            decoration: BoxDecoration(color: AppColors.border, borderRadius: BorderRadius.circular(2)),
          ),
          Expanded(
            child: ListView(
              controller: scrollCtrl,
              padding: const EdgeInsets.fromLTRB(20, 0, 20, 32),
              children: [
                Row(children: [
                  PhosphorIcon(PhosphorIcons.chartPieSlice(PhosphorIconsStyle.bold), size: 20, color: AppColors.accent),
                  const SizedBox(width: 10),
                  Text('FINANCIAL POWER BREAKDOWN', style: t.titleLarge?.copyWith(fontWeight: FontWeight.w900, letterSpacing: 0.5)),
                ]),
                const SizedBox(height: 20),

                // ── Cash & Accounts ──────────────────────────────────────
                _SectionHeader('CASH & ACCOUNTS', nw.bankBalances, AppColors.secondary),
                const SizedBox(height: 8),
                if (nw.accounts.isEmpty)
                  _EmptyRow('No accounts found', AppColors.secondary)
                else
                  ...nw.accounts.map((a) => _BreakdownRow(
                    label: a.name.toUpperCase(),
                    sublabel: a.isSavingsAccount ? 'SAVINGS' : a.id == 'physical_wallet' ? 'CASH' : 'BANK',
                    amount: a.currentBalance,
                    color: AppColors.secondary,
                    onTap: () {
                      Navigator.pop(ctx);
                      context.push('/accounts/${a.id}');
                    },
                  )),
                const SizedBox(height: 20),

                // ── Receivables ──────────────────────────────────────────
                _SectionHeader('THEY OWE ME', nw.receivables, AppColors.success),
                const SizedBox(height: 8),
                if (nw.debtsOwedToMe.isEmpty)
                  const _EmptyRow('No outstanding receivables', AppColors.success)
                else
                  ...nw.debtsOwedToMe.map((d) => _BreakdownRow(
                    label: d.personName.toUpperCase(),
                    sublabel: d.description ?? 'DEBT',
                    amount: d.amount,
                    color: AppColors.success,
                    onTap: () {
                      Navigator.pop(ctx);
                      context.push('/debts');
                    },
                  )),
                const SizedBox(height: 20),

                // ── Investments ──────────────────────────────────────────
                _SectionHeader('INVESTMENTS', nw.investmentValue, AppColors.accent),
                const SizedBox(height: 8),
                if (nw.investments.isEmpty)
                  _EmptyRow('No investments tracked', AppColors.accent)
                else
                  ...nw.investments.map((inv) => _BreakdownRow(
                    label: inv.name.toUpperCase(),
                    sublabel: inv.platform ?? 'INVESTMENT',
                    amount: inv.amountInvested + inv.profitEarned,
                    color: AppColors.accent,
                    badge: inv.profitEarned > 0
                        ? '+${formatPHP(inv.profitEarned)} PROFIT'
                        : null,
                    onTap: () {
                      Navigator.pop(ctx);
                      context.push('/investments');
                    },
                  )),
                const SizedBox(height: 24),

                // ── Total ────────────────────────────────────────────────
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: AppColors.dark,
                    border: Border.all(color: AppColors.accent, width: 2),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                        Text('TOTAL ASSETS', style: t.labelLarge?.copyWith(color: AppColors.muted, letterSpacing: 1.5, fontSize: 10)),
                        Text(
                          formatPHP(nw.total),
                          style: t.headlineMedium?.copyWith(fontWeight: FontWeight.w900, color: AppColors.accent),
                        ),
                      ]),
                      PhosphorIcon(PhosphorIcons.chartPieSlice(PhosphorIconsStyle.bold), size: 32, color: AppColors.accent),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _SectionHeader extends StatelessWidget {
  final String label;
  final double total;
  final Color color;
  const _SectionHeader(this.label, this.total, this.color);

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context).textTheme;
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(children: [
          Container(width: 4, height: 14, color: color),
          const SizedBox(width: 8),
          Text(label, style: t.labelLarge?.copyWith(color: color, fontWeight: FontWeight.w900, letterSpacing: 1.5, fontSize: 10)),
        ]),
        Text(formatPHP(total), style: t.bodyMedium?.copyWith(color: color, fontWeight: FontWeight.w900)),
      ],
    );
  }
}

class _BreakdownRow extends StatelessWidget {
  final String label;
  final String? sublabel;
  final double amount;
  final Color color;
  final String? badge;
  final VoidCallback? onTap;
  const _BreakdownRow({required this.label, this.sublabel, required this.amount, required this.color, this.badge, this.onTap});

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context).textTheme;
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
        margin: const EdgeInsets.only(bottom: 6),
        decoration: BoxDecoration(
          border: Border.all(color: Theme.of(context).colorScheme.outline, width: 1),
          color: Theme.of(context).colorScheme.surface,
        ),
        child: Row(
          children: [
            Expanded(
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(label, style: t.bodyMedium?.copyWith(fontWeight: FontWeight.w900)),
                if (sublabel != null)
                  Text(sublabel!, style: t.bodySmall?.copyWith(color: AppColors.muted)),
              ]),
            ),
            Column(crossAxisAlignment: CrossAxisAlignment.end, children: [
              Text(
                formatPHP(amount),
                style: t.bodyMedium?.copyWith(color: color, fontWeight: FontWeight.w900),
              ),
              if (badge != null)
                Text(badge!, style: t.labelSmall?.copyWith(color: AppColors.success, fontSize: 9, letterSpacing: 0.5)),
            ]),
          ],
        ),
      ),
    );
  }
}

class _EmptyRow extends StatelessWidget {
  final String message;
  final Color color;
  const _EmptyRow(this.message, this.color);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Text(message, style: Theme.of(context).textTheme.bodySmall?.copyWith(color: AppColors.muted, fontStyle: FontStyle.italic)),
    );
  }
}
