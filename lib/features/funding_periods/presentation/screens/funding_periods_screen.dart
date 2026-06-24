import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';
import 'package:cashthefuckout/core/theme/app_colors.dart';
import 'package:cashthefuckout/core/utils/currency_formatter.dart';
import 'package:cashthefuckout/core/widgets/brutalist_card.dart';
import 'package:cashthefuckout/core/widgets/brutalist_empty_state.dart';
import 'package:cashthefuckout/features/accounts/presentation/providers/accounts_provider.dart';
import 'package:cashthefuckout/features/funding_periods/data/repositories/funding_period_repository.dart';
import 'package:cashthefuckout/features/funding_periods/presentation/providers/funding_periods_provider.dart';
import 'package:cashthefuckout/features/transfers/data/repositories/transfer_repository.dart';
import 'package:cashthefuckout/core/utils/localized_text.dart';

class FundingPeriodsScreen extends ConsumerWidget {
  const FundingPeriodsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final periods = ref.watch(fundingPeriodsProvider);
    final t = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(title: const LocalizedText('FUNDING PERIODS')),
      body: periods.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => Center(child: Text('Error: $e')),
        data: (list) => list.isEmpty
            ? BrutalistEmptyState(
                icon: PhosphorIcons.calendarBlank(PhosphorIconsStyle.bold),
                title: 'NO FUNDING PERIODS.',
                subtitle: 'CREATE ONE TO START TRACKING YOUR CRIMES.',
              )
            : ListView.builder(
                padding: const EdgeInsets.all(12),
                itemCount: list.length,
                itemBuilder: (context, i) {
                  final period = list[i];
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 8),
                    child: BrutalistCard(
                      accentColor: AppColors.accent,
                      onTap: () => context.push('/funding-periods/${period.id}'),
                      child: Row(children: [
                        Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                          Text(period.title.toUpperCase(), style: t.titleLarge?.copyWith(fontWeight: FontWeight.w900)),
                          const SizedBox(height: 2),
                          Text(
                            '${formatDate(period.startDate)} → ${formatDate(period.endDate)}',
                            style: t.bodyMedium?.copyWith(color: AppColors.muted, letterSpacing: 0.5),
                          ),
                        ])),
                        Text(formatPHP(period.totalBudget), style: t.titleLarge?.copyWith(fontWeight: FontWeight.w900, color: AppColors.success)),
                        const SizedBox(width: 4),
                        IconButton(
                          icon: PhosphorIcon(PhosphorIcons.plusCircle(PhosphorIconsStyle.bold), size: 16, color: AppColors.secondary),
                          onPressed: () => _showAddBudgetSheet(context, ref, period.id, period.totalBudget, period.sourceAccountId),
                          tooltip: 'Add to budget',
                          padding: EdgeInsets.zero,
                          constraints: const BoxConstraints(minWidth: 32, minHeight: 32),
                        ),
                        PhosphorIcon(PhosphorIcons.caretRight(PhosphorIconsStyle.bold), size: 18, color: AppColors.muted),
                      ]),
                    ),
                  );
                },
              ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => context.push('/funding-periods/create'),
        child: PhosphorIcon(PhosphorIcons.plus(PhosphorIconsStyle.bold)),
      ),
    );
  }

  void _showAddBudgetSheet(BuildContext context, WidgetRef ref, String periodId, double currentBudget, String? sourceAccountId) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (_) => _AddBudgetSheet(
        periodId: periodId,
        currentBudget: currentBudget,
        sourceAccountId: sourceAccountId,
        ref: ref,
      ),
    );
  }
}

class _AddBudgetSheet extends StatefulWidget {
  final String periodId;
  final double currentBudget;
  final String? sourceAccountId;
  final WidgetRef ref;
  const _AddBudgetSheet({
    required this.periodId,
    required this.currentBudget,
    required this.sourceAccountId,
    required this.ref,
  });

  @override
  State<_AddBudgetSheet> createState() => _AddBudgetSheetState();
}

class _AddBudgetSheetState extends State<_AddBudgetSheet> {
  final _ctrl = TextEditingController();
  bool _saving = false;
  String? _sourceAccountName;

  @override
  void initState() {
    super.initState();
    _loadSourceName();
  }

  Future<void> _loadSourceName() async {
    if (widget.sourceAccountId == null) return;
    final account = await widget.ref.read(accountRepositoryProvider).getById(widget.sourceAccountId!);
    if (mounted && account != null) setState(() => _sourceAccountName = account.name);
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    final addAmount = double.tryParse(_ctrl.text.trim());
    if (addAmount == null || addAmount <= 0) return;
    setState(() => _saving = true);
    try {
      final newBudget = widget.currentBudget + addAmount;
      final totalAllocated = await widget.ref.read(allocationRepositoryProvider).getTotalAllocated(widget.periodId);
      await widget.ref.read(fundingPeriodRepositoryProvider).editBudget(widget.periodId, newBudget, totalAllocated);

      // Deposit the added amount to the source account
      if (widget.sourceAccountId != null) {
        final accountRepo = widget.ref.read(accountRepositoryProvider);
        final account = await accountRepo.getById(widget.sourceAccountId!);
        if (account != null) {
          await accountRepo.updateBalance(widget.sourceAccountId!, account.currentBalance + addAmount);
          await widget.ref.read(transferRepositoryProvider).logDeposit(
            toId: widget.sourceAccountId!,
            toName: account.name,
            amount: addAmount,
          );
        }
      }

      if (mounted) Navigator.pop(context);
    } on BudgetBelowAllocationException catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(
          content: Text('BUDGET MATH BROKEN — ${formatPHP(e.totalAllocated)} ALREADY ALLOCATED.'),
          backgroundColor: AppColors.danger,
        ));
      }
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context).textTheme;
    final addAmount = double.tryParse(_ctrl.text.trim()) ?? 0;
    final newTotal = widget.currentBudget + addAmount;

    return Padding(
      padding: EdgeInsets.only(
        left: 16, right: 16, top: 24,
        bottom: MediaQuery.of(context).viewInsets.bottom + 24,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('ADD TO BUDGET', style: t.headlineSmall?.copyWith(fontWeight: FontWeight.w900, letterSpacing: 1)),
          const SizedBox(height: 4),
          Text(
            'CURRENT TOTAL: ${formatPHP(widget.currentBudget)}',
            style: t.bodySmall?.copyWith(color: AppColors.muted, letterSpacing: 0.5),
          ),
          const SizedBox(height: 16),
          TextField(
            controller: _ctrl,
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
            autofocus: true,
            onChanged: (_) => setState(() {}),
            decoration: const InputDecoration(labelText: 'AMOUNT TO ADD (₱)', prefixText: '₱ '),
          ),
          if (addAmount > 0) ...[
            const SizedBox(height: 8),
            Text(
              'NEW TOTAL: ${formatPHP(newTotal)}',
              style: t.bodyMedium?.copyWith(color: AppColors.secondaryDark, fontWeight: FontWeight.w900),
            ),
          ],
          if (widget.sourceAccountId != null) ...[
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: AppColors.dark,
                border: Border.all(color: AppColors.secondary, width: 1),
              ),
              child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                PhosphorIcon(PhosphorIcons.info(PhosphorIconsStyle.bold), size: 13, color: AppColors.secondary),
                const SizedBox(width: 8),
                Expanded(child: Text(
                  addAmount > 0
                      ? '${formatPHP(addAmount)} will be deposited to ${_sourceAccountName ?? 'source account'} when you confirm.'
                      : 'Adding budget also logs a deposit to ${_sourceAccountName ?? 'source account'}.',
                  style: t.bodySmall?.copyWith(color: AppColors.secondary, height: 1.4),
                )),
              ]),
            ),
          ],
          const SizedBox(height: 20),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: _saving ? null : _save,
              child: Text(_saving ? 'ADDING...' : 'ADD TO BUDGET'),
            ),
          ),
        ],
      ),
    );
  }
}
