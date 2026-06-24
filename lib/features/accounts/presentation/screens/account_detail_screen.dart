import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:cashthefuckout/core/theme/app_colors.dart';
import 'package:cashthefuckout/core/utils/currency_formatter.dart';
import 'package:cashthefuckout/features/accounts/presentation/providers/accounts_provider.dart';
import 'package:cashthefuckout/features/expenses/presentation/screens/spending_history_screen.dart'
    show DailyCrimesContent;

class AccountDetailScreen extends ConsumerWidget {
  final String accountId;
  const AccountDetailScreen({super.key, required this.accountId});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final accounts = ref.watch(accountsProvider);
    final effectiveBal = ref.watch(effectiveBalanceProvider(accountId));
    final t = Theme.of(context).textTheme;

    final account = accounts.valueOrNull?.where((a) => a.id == accountId).firstOrNull;

    return Scaffold(
      appBar: AppBar(
        title: Text(account?.name.toUpperCase() ?? 'ACCOUNT'),
      ),
      body: Column(
        children: [
          // ── Balance header ───────────────────────────────────────────────
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
            color: AppColors.dark,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text('BALANCE', style: t.labelSmall?.copyWith(color: AppColors.muted, letterSpacing: 1.5, fontSize: 9)),
                  Text(
                    formatPHP(account?.currentBalance ?? 0),
                    style: t.headlineSmall?.copyWith(fontWeight: FontWeight.w900),
                  ),
                ]),
                Column(crossAxisAlignment: CrossAxisAlignment.end, children: [
                  Text('EFFECTIVE', style: t.labelSmall?.copyWith(color: AppColors.muted, letterSpacing: 1.5, fontSize: 9)),
                  effectiveBal.when(
                    data: (b) => Text(
                      formatPHP(b),
                      style: t.headlineSmall?.copyWith(
                        fontWeight: FontWeight.w900,
                        color: b >= 0 ? AppColors.success : AppColors.danger,
                      ),
                    ),
                    loading: () => Text(
                      formatPHP(account?.currentBalance ?? 0),
                      style: t.headlineSmall?.copyWith(fontWeight: FontWeight.w900, color: AppColors.muted),
                    ),
                    error: (_, __) => const SizedBox.shrink(),
                  ),
                ]),
              ],
            ),
          ),

          // ── Daily crimes — date-navigable, filtered by this account ──────
          Expanded(child: DailyCrimesContent(accountId: accountId)),
        ],
      ),
    );
  }
}
