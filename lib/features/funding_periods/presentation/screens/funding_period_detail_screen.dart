import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';
import 'package:cashthefuckout/core/database/app_database.dart';
import 'package:cashthefuckout/core/theme/app_colors.dart';
import 'package:cashthefuckout/core/utils/currency_formatter.dart';
import 'package:cashthefuckout/features/accounts/presentation/providers/accounts_provider.dart';
import 'package:cashthefuckout/features/analytics/presentation/providers/analytics_provider.dart';
import 'package:cashthefuckout/features/categories/presentation/providers/categories_provider.dart';
import 'package:cashthefuckout/features/funding_periods/data/repositories/allocation_repository.dart';
import 'package:cashthefuckout/features/funding_periods/data/repositories/spending_plan_repository.dart';
import 'package:cashthefuckout/core/utils/localized_text.dart';
import 'package:cashthefuckout/features/funding_periods/presentation/providers/funding_periods_provider.dart';

class FundingPeriodDetailScreen extends ConsumerWidget {
  final String periodId;
  const FundingPeriodDetailScreen({super.key, required this.periodId});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final allocations = ref.watch(periodAllocationsProvider(periodId));
    final plans = ref.watch(periodSpendingPlansProvider(periodId));
    final accounts = ref.watch(accountsProvider);
    final categories = ref.watch(categoriesProvider);
    final period = ref.watch(fundingPeriodByIdProvider(periodId));
    final summary = ref.watch(periodSummaryProvider(periodId));
    final t = Theme.of(context).textTheme;

    final totalBudget = period.valueOrNull?.totalBudget ?? 0.0;
    final totalAllocated = allocations.valueOrNull?.fold(0.0, (s, a) => s + a.amount) ?? 0.0;
    final totalPlanned = plans.valueOrNull?.fold(0.0, (s, p) => s + p.plannedAmount) ?? 0.0;
    final unallocated = totalBudget - totalAllocated;
    final unplanned = totalBudget - totalPlanned;

    return Scaffold(
      appBar: AppBar(
        title: period.when(
          loading: () => const LocalizedText('Loading...'),
          error: (_, __) => const LocalizedText('Period Details'),
          data: (p) => Text(p?.title ?? 'Period Details'),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ── Allocations ──────────────────────────────────────────────────
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                LocalizedText('Allocations', style: t.headlineMedium),
                _SummaryChip(
                  label: 'UNALLOCATED',
                  amount: unallocated,
                  positive: unallocated > 0,
                ),
              ],
            ),
            const SizedBox(height: 8),

            // Source money card
            if (period.valueOrNull?.sourceAccountId != null) ...[
              _SourceMoneyCard(
                accountName: accounts.valueOrNull
                    ?.where((a) => a.id == period.valueOrNull!.sourceAccountId)
                    .firstOrNull
                    ?.name ?? 'Source Account',
                totalBudget: totalBudget,
                allocated: totalAllocated,
              ),
              const SizedBox(height: 12),
            ],

            // Info banner
            Container(
              margin: const EdgeInsets.only(bottom: 12),
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: AppColors.dark,
                border: Border.all(color: AppColors.secondary, width: 1.5),
              ),
              child: Row(children: [
                PhosphorIcon(PhosphorIcons.info(PhosphorIconsStyle.bold), color: AppColors.secondary, size: 16),
                const SizedBox(width: 10),
                Expanded(child: Text(
                  "ALLOCATING IS PLANNING. Money doesn't move until you hit TRANSFER NOW.",
                  style: t.bodySmall?.copyWith(color: AppColors.secondary, letterSpacing: 0.3),
                )),
              ]),
            ),
            allocations.when(
              loading: () => const CircularProgressIndicator(),
              error: (e, _) => Text('Error: $e'),
              data: (list) => Column(
                children: [
                  ...list.map((a) {
                    final account = accounts.valueOrNull
                        ?.where((acc) => acc.id == a.accountId)
                        .firstOrNull;
                    final accountName = account?.name ?? a.accountId;

                    if (a.isTransferred) {
                      // TRANSFERRED — locked state
                      final scheme = Theme.of(context).colorScheme;
                      final isDark = Theme.of(context).brightness == Brightness.dark;
                      return Container(
                        margin: const EdgeInsets.only(bottom: 8),
                        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                        decoration: BoxDecoration(
                          border: Border.all(color: scheme.outline, width: 1),
                          color: isDark ? const Color(0xFF1A1A1A) : AppColors.surface,
                        ),
                        child: Row(
                          children: [
                            PhosphorIcon(PhosphorIcons.lock(PhosphorIconsStyle.bold), size: 14, color: AppColors.muted),
                            const SizedBox(width: 10),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(accountName.toUpperCase(), style: t.bodyMedium?.copyWith(fontWeight: FontWeight.w900)),
                                  Text(formatPHP(a.amount), style: t.bodySmall?.copyWith(color: AppColors.muted)),
                                ],
                              ),
                            ),
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                              color: AppColors.success,
                              child: Text('TRANSFERRED', style: t.labelSmall?.copyWith(color: AppColors.dark, fontWeight: FontWeight.w900, fontSize: 9, letterSpacing: 1)),
                            ),
                          ],
                        ),
                      );
                    }

                    // PENDING — editable state
                    final isDarkPending = Theme.of(context).brightness == Brightness.dark;
                    return Container(
                      margin: const EdgeInsets.only(bottom: 8),
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                      decoration: BoxDecoration(
                        border: Border.all(color: AppColors.secondary, width: 1.5),
                        color: isDarkPending ? const Color(0xFF1A1A1A) : AppColors.surface,
                      ),
                      child: Row(
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(accountName.toUpperCase(), style: t.bodyMedium?.copyWith(fontWeight: FontWeight.w900)),
                                Text(formatPHP(a.amount), style: t.bodySmall?.copyWith(color: AppColors.secondaryDark, fontWeight: FontWeight.w700)),
                                Container(
                                  margin: const EdgeInsets.only(top: 3),
                                  padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                                  color: AppColors.dark,
                                  child: Text('ALLOCATED — PENDING', style: t.labelSmall?.copyWith(color: AppColors.secondary, fontWeight: FontWeight.w900, fontSize: 8, letterSpacing: 1)),
                                ),
                              ],
                            ),
                          ),
                          Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              IconButton(
                                icon: const Icon(Icons.edit, size: 16),
                                tooltip: 'Edit',
                                onPressed: () => _showEditAllocationSheet(context, ref, a.id, a.amount, unallocated),
                              ),
                              IconButton(
                                icon: const Icon(Icons.delete_outline, size: 16, color: AppColors.danger),
                                tooltip: 'Delete',
                                onPressed: () => _confirmDeleteAllocation(context, ref, a.id),
                              ),
                              const SizedBox(width: 4),
                              GestureDetector(
                                onTap: () => _executeTransfer(context, ref, a, period.valueOrNull),
                                child: Container(
                                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                                  color: AppColors.accent,
                                  child: Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Text('TRANSFER NOW', style: t.labelSmall?.copyWith(color: AppColors.dark, fontWeight: FontWeight.w900, fontSize: 9, letterSpacing: 1)),
                                      const SizedBox(width: 4),
                                      PhosphorIcon(PhosphorIcons.arrowRight(PhosphorIconsStyle.bold), size: 12, color: AppColors.dark),
                                    ],
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    );
                  }),
                  TextButton.icon(
                    icon: const Icon(Icons.add),
                    label: const LocalizedText('Add Allocation'),
                    onPressed: () => _showAddAllocationSheet(
                      context, ref,
                      (accounts.valueOrNull ?? [])
                          .where((a) => a.id != period.valueOrNull?.sourceAccountId)
                          .toList(),
                      unallocated,
                    ),
                  ),
                  _CashInSection(
                    allAccounts: accounts.valueOrNull ?? [],
                    sourceAccountId: period.valueOrNull?.sourceAccountId,
                    allocatedAccountIds: list.where((a) => !a.isTransferred).map((a) => a.accountId).toSet(),
                  ),
                ],
              ),
            ),

            const Divider(height: 32),

            // ── Targets ──────────────────────────────────────────────────────
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                LocalizedText('TARGETS', style: t.headlineMedium),
                _SummaryChip(
                  label: 'UNBUDGETED',
                  amount: unplanned,
                  positive: unplanned > 0,
                ),
              ],
            ),
            const SizedBox(height: 8),
            plans.when(
              loading: () => const CircularProgressIndicator(),
              error: (e, _) => Text('Error: $e'),
              data: (list) {
                final spentByCategory = summary.valueOrNull?.spentByCategory ?? {};
                final totalActual = summary.valueOrNull?.totalSpent ?? 0;
                return Column(
                  children: [
                    ...list.map((plan) {
                      final category = categories.valueOrNull
                          ?.where((c) => c.id == plan.categoryId)
                          .firstOrNull;
                      final actual = spentByCategory[plan.categoryId] ?? 0;
                      final isOver = actual > plan.plannedAmount;
                      return ListTile(
                        title: Text(category?.name.toUpperCase() ?? plan.categoryId),
                        subtitle: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('TARGET: ${formatPHP(plan.plannedAmount)}'),
                            Row(children: [
                              const Text(
                                'ACTUAL: ',
                                style: TextStyle(
                                  fontSize: 11,
                                  color: AppColors.muted,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                              Text(
                                formatPHP(actual),
                                style: TextStyle(
                                  fontSize: 11,
                                  fontWeight: FontWeight.w900,
                                  color: isOver ? AppColors.danger : AppColors.secondaryDark,
                                ),
                              ),
                              if (isOver) ...[
                                const SizedBox(width: 6),
                                Text(
                                  '+${formatPHP(actual - plan.plannedAmount)}',
                                  style: const TextStyle(
                                    fontSize: 9,
                                    color: AppColors.danger,
                                    fontWeight: FontWeight.w700,
                                    letterSpacing: 0.5,
                                  ),
                                ),
                              ],
                            ]),
                          ],
                        ),
                        trailing: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            IconButton(
                              icon: const Icon(Icons.edit, size: 18),
                              onPressed: () => _showEditPlanSheet(
                                context, ref, plan.id, plan.plannedAmount, unplanned,
                              ),
                            ),
                            IconButton(
                              icon: const Icon(Icons.delete_outline, size: 18, color: AppColors.danger),
                              onPressed: () => _confirmDeletePlan(context, ref, plan.id),
                            ),
                          ],
                        ),
                      );
                    }),
                    TextButton.icon(
                      icon: const Icon(Icons.add),
                      label: const LocalizedText('ADD TARGET'),
                      onPressed: () => _showAddPlanSheet(
                        context, ref,
                        categories.valueOrNull ?? [],
                        totalBudget,
                        unplanned,
                      ),
                    ),
                    if (list.isNotEmpty)
                      _ActualVsTargetCard(
                        totalPlanned: totalPlanned,
                        totalActual: totalActual,
                      ),
                  ],
                );
              },
            ),

            const SizedBox(height: 24),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () => context.push('/funding-periods/$periodId/report'),
                child: const LocalizedText('View Monthly Report'),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ── Allocation actions ─────────────────────────────────────────────────────

  void _showAddAllocationSheet(
    BuildContext context,
    WidgetRef ref,
    List<BankAccount> accounts,
    double unallocated,
  ) {
    if (accounts.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: const LocalizedText('NO BANK ACCOUNTS FOUND.'),
          action: SnackBarAction(
            label: 'ADD ONE',
            onPressed: () => context.push('/accounts'),
          ),
        ),
      );
      return;
    }
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      builder: (ctx) => _AllocationSheet(
        accounts: accounts,
        initialAccountId: accounts.first.id,
        unallocated: unallocated,
        onAdd: (accountId, amount) async {
          try {
            await ref.read(allocationRepositoryProvider).allocate(
              fundingPeriodId: periodId,
              accountId: accountId,
              amount: amount,
            );
            if (ctx.mounted) Navigator.pop(ctx);
          } on DuplicateAccountAllocationException catch (e) {
            if (!ctx.mounted) return;
            final confirmed = await showDialog<bool>(
              context: ctx,
              builder: (_) => _BrutalistConfirmDialog(
                title: 'ALREADY ALLOCATED.',
                body:
                    '${formatPHP(e.existingAmount)} is already locked into this account.\n\n'
                    'Want to add ANOTHER ${formatPHP(amount)} on top?',
                cancelLabel: 'ABORT',
                confirmLabel: 'STACK IT',
              ),
            );
            if (confirmed == true) {
              try {
                await ref.read(allocationRepositoryProvider).updateAllocation(
                  e.existingId,
                  e.existingAmount + amount,
                );
              } on AllocationExceedsBudgetException catch (e2) {
                if (ctx.mounted) {
                  ScaffoldMessenger.of(ctx).showSnackBar(
                    SnackBar(content: Text(e2.message)),
                  );
                  return;
                }
              }
              if (ctx.mounted) Navigator.pop(ctx);
            }
          } on AllocationExceedsBudgetException catch (e) {
            if (ctx.mounted) {
              ScaffoldMessenger.of(ctx).showSnackBar(
                SnackBar(content: Text(e.message)),
              );
            }
          }
        },
      ),
    );
  }

  void _showEditAllocationSheet(
    BuildContext context,
    WidgetRef ref,
    String id,
    double currentAmount,
    double unallocated,
  ) {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      builder: (ctx) => _EditAmountSheet(
        title: 'EDIT ALLOCATION',
        currentAmount: currentAmount,
        onSave: (newAmount) async {
          try {
            await ref.read(allocationRepositoryProvider).updateAllocation(id, newAmount);
            if (ctx.mounted) Navigator.pop(ctx);
          } on AllocationExceedsBudgetException catch (e) {
            if (ctx.mounted) {
              ScaffoldMessenger.of(ctx).showSnackBar(
                SnackBar(content: Text(e.message)),
              );
            }
          }
        },
      ),
    );
  }

  Future<void> _confirmDeleteAllocation(
    BuildContext context,
    WidgetRef ref,
    String id,
  ) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (_) => const _BrutalistConfirmDialog(
        title: 'REMOVE ALLOCATION?',
        body: 'This will free up the funds. Cannot be undone.',
        cancelLabel: 'ABORT',
        confirmLabel: 'DELETE',
      ),
    );
    if (confirmed == true) {
      await ref.read(allocationRepositoryProvider).deleteAllocation(id);
    }
  }

  void _executeTransfer(
    BuildContext context,
    WidgetRef ref,
    AccountAllocation a,
    FundingPeriod? period,
  ) {
    context.push('/transfers/add', extra: <String, dynamic>{
      'toId': a.accountId,
      'fromId': period?.sourceAccountId,
      'amount': a.amount,
      'allocationId': a.id,
    });
  }

  // ── Plan actions ───────────────────────────────────────────────────────────

  void _showAddPlanSheet(
    BuildContext context,
    WidgetRef ref,
    List<SpendingCategory> categories,
    double totalBudget,
    double unplanned,
  ) {
    if (categories.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: LocalizedText('Add a spending category first.')),
      );
      return;
    }
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      builder: (ctx) => _SpendingPlanSheet(
        categories: categories,
        totalBudget: totalBudget,
        unplanned: unplanned,
        onAdd: (categoryId, amount) async {
          try {
            await ref.read(spendingPlanRepositoryProvider).createPlan(
              fundingPeriodId: periodId,
              categoryId: categoryId,
              plannedAmount: amount,
            );
            if (ctx.mounted) Navigator.pop(ctx);
          } on DuplicateSpendingPlanException catch (e) {
            if (!ctx.mounted) return;
            final confirmed = await showDialog<bool>(
              context: ctx,
              builder: (_) => _BrutalistConfirmDialog(
                title: 'TARGET ALREADY SET.',
                body:
                    '${formatPHP(e.existingAmount)} is already planned for this category.\n\n'
                    'Pile on ANOTHER ${formatPHP(amount)}?',
                cancelLabel: 'ABORT',
                confirmLabel: 'PILE IT ON',
              ),
            );
            if (confirmed == true) {
              await ref.read(spendingPlanRepositoryProvider).updatePlan(
                e.existingId,
                e.existingAmount + amount,
              );
              if (ctx.mounted) Navigator.pop(ctx);
            }
          } catch (e) {
            if (ctx.mounted) {
              ScaffoldMessenger.of(ctx).showSnackBar(
                SnackBar(content: Text('Error: $e')),
              );
            }
          }
        },
      ),
    );
  }

  void _showEditPlanSheet(
    BuildContext context,
    WidgetRef ref,
    String id,
    double currentAmount,
    double unplanned,
  ) {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      builder: (ctx) => _EditAmountSheet(
        title: 'EDIT TARGET',
        currentAmount: currentAmount,
        onSave: (newAmount) async {
          await ref.read(spendingPlanRepositoryProvider).updatePlan(id, newAmount);
          if (ctx.mounted) Navigator.pop(ctx);
        },
      ),
    );
  }

  Future<void> _confirmDeletePlan(
    BuildContext context,
    WidgetRef ref,
    String id,
  ) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (_) => const _BrutalistConfirmDialog(
        title: 'REMOVE TARGET?',
        body: 'This spending target will be deleted.',
        cancelLabel: 'ABORT',
        confirmLabel: 'DELETE',
      ),
    );
    if (confirmed == true) {
      await ref.read(spendingPlanRepositoryProvider).deletePlan(id);
    }
  }
}

// ── Reusable Widgets ──────────────────────────────────────────────────────────

class _SummaryChip extends StatelessWidget {
  final String label;
  final double amount;
  final bool positive;
  const _SummaryChip({required this.label, required this.amount, required this.positive});

  @override
  Widget build(BuildContext context) {
    final color = positive ? AppColors.secondaryDark : AppColors.danger;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(border: Border.all(color: color, width: 1.5)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Text(label,
              style: TextStyle(fontSize: 8, fontWeight: FontWeight.w900, color: color, letterSpacing: 1)),
          Text(formatPHP(amount),
              style: TextStyle(fontSize: 13, fontWeight: FontWeight.w900, color: color)),
        ],
      ),
    );
  }
}

class _BrutalistConfirmDialog extends StatelessWidget {
  final String title;
  final String body;
  final String cancelLabel;
  final String confirmLabel;
  const _BrutalistConfirmDialog({
    required this.title,
    required this.body,
    required this.cancelLabel,
    required this.confirmLabel,
  });

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context).textTheme;
    return Dialog(
      backgroundColor: AppColors.dark,
      shape: const RoundedRectangleBorder(),
      child: Container(
        decoration: BoxDecoration(border: Border.all(color: AppColors.primary, width: 2.5)),
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title,
                style: t.titleLarge?.copyWith(
                  color: AppColors.primary,
                  fontWeight: FontWeight.w900,
                  letterSpacing: 1,
                )),
            const SizedBox(height: 12),
            Text(body,
                style: t.bodyMedium?.copyWith(color: Colors.white70, height: 1.5)),
            const SizedBox(height: 24),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: () => Navigator.pop(context, false),
                    style: OutlinedButton.styleFrom(
                      side: const BorderSide(color: Colors.white38),
                      foregroundColor: Colors.white,
                    ),
                    child: Text(cancelLabel),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: ElevatedButton(
                    onPressed: () => Navigator.pop(context, true),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.primary,
                      foregroundColor: Colors.white,
                    ),
                    child: Text(confirmLabel),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _EditAmountSheet extends StatefulWidget {
  final String title;
  final double currentAmount;
  final Future<void> Function(double amount) onSave;
  const _EditAmountSheet({
    required this.title,
    required this.currentAmount,
    required this.onSave,
  });

  @override
  State<_EditAmountSheet> createState() => _EditAmountSheetState();
}

class _EditAmountSheetState extends State<_EditAmountSheet> {
  late final TextEditingController _ctrl;

  @override
  void initState() {
    super.initState();
    _ctrl = TextEditingController(text: toAmountStr(widget.currentAmount));
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(
        left: 24, right: 24, top: 24,
        bottom: MediaQuery.of(context).viewInsets.bottom + 24,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(widget.title, style: Theme.of(context).textTheme.headlineMedium),
          const SizedBox(height: 16),
          TextField(
            controller: _ctrl,
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
            decoration: const InputDecoration(
              labelText: 'AMOUNT (₱)',
              border: OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 16),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () async {
                final amount = double.tryParse(_ctrl.text) ?? 0;
                if (amount <= 0) return;
                await widget.onSave(amount);
              },
              child: const LocalizedText('SAVE'),
            ),
          ),
        ],
      ),
    );
  }
}

class _AllocationSheet extends StatefulWidget {
  final List<BankAccount> accounts;
  final String initialAccountId;
  final double unallocated;
  final Future<void> Function(String accountId, double amount) onAdd;

  const _AllocationSheet({
    required this.accounts,
    required this.initialAccountId,
    required this.unallocated,
    required this.onAdd,
  });

  @override
  State<_AllocationSheet> createState() => _AllocationSheetState();
}

class _AllocationSheetState extends State<_AllocationSheet> {
  late String _selectedAccountId;
  final _amountCtrl = TextEditingController();

  @override
  void initState() {
    super.initState();
    _selectedAccountId = widget.initialAccountId;
  }

  @override
  void dispose() {
    _amountCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context).textTheme;
    final entered = double.tryParse(_amountCtrl.text) ?? 0;
    final excess = entered - widget.unallocated;

    return Padding(
      padding: EdgeInsets.only(
        left: 24, right: 24, top: 24,
        bottom: MediaQuery.of(context).viewInsets.bottom + 24,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          LocalizedText('Add Allocation', style: t.headlineMedium),
          const SizedBox(height: 4),
          Text(
            'REMAINING BUDGET: ${formatPHP(widget.unallocated)}',
            style: t.bodySmall?.copyWith(
              color: widget.unallocated > 0 ? AppColors.secondaryDark : AppColors.danger,
              fontWeight: FontWeight.w700,
              letterSpacing: 0.5,
            ),
          ),
          const SizedBox(height: 12),
          DropdownButtonFormField<String>(
            initialValue: _selectedAccountId,
            items: widget.accounts
                .map((a) => DropdownMenuItem(value: a.id, child: Text(a.name)))
                .toList(),
            onChanged: (v) {
              if (v != null) setState(() => _selectedAccountId = v);
            },
            decoration: const InputDecoration(
              labelText: 'Account',
              border: OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: _amountCtrl,
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
            onChanged: (_) => setState(() {}),
            decoration: const InputDecoration(
              labelText: 'Amount (₱)',
              border: OutlineInputBorder(),
            ),
          ),
          if (excess > 0) ...[
            const SizedBox(height: 4),
            Text(
              'EXCEEDS REMAINING BY ${formatPHP(excess)}',
              style: t.bodySmall?.copyWith(color: AppColors.danger, fontWeight: FontWeight.w700),
            ),
          ],
          const SizedBox(height: 16),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () async {
                final amount = double.tryParse(_amountCtrl.text) ?? 0;
                if (amount <= 0) return;
                await widget.onAdd(_selectedAccountId, amount);
              },
              child: const LocalizedText('Add Allocation'),
            ),
          ),
        ],
      ),
    );
  }
}

const _kOthersSentinel = '__others__';

class _SpendingPlanSheet extends ConsumerStatefulWidget {
  final List<SpendingCategory> categories;
  final double totalBudget;
  final double unplanned;
  final Future<void> Function(String categoryId, double amount) onAdd;

  const _SpendingPlanSheet({
    required this.categories,
    required this.totalBudget,
    required this.unplanned,
    required this.onAdd,
  });

  @override
  ConsumerState<_SpendingPlanSheet> createState() => _SpendingPlanSheetState();
}

class _SpendingPlanSheetState extends ConsumerState<_SpendingPlanSheet> {
  late String _selectedCategoryId;
  final _amountCtrl = TextEditingController();
  final _customNameCtrl = TextEditingController();
  bool _isPctMode = false;
  bool _saving = false;

  bool get _isOthers => _selectedCategoryId == _kOthersSentinel;

  @override
  void initState() {
    super.initState();
    _selectedCategoryId = widget.categories.isNotEmpty ? widget.categories.first.id : _kOthersSentinel;
  }

  @override
  void dispose() {
    _amountCtrl.dispose();
    _customNameCtrl.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    final input = double.tryParse(_amountCtrl.text) ?? 0;
    if (input <= 0) return;
    final amount = _isPctMode ? (input / 100) * widget.totalBudget : input;

    String categoryId = _selectedCategoryId;
    if (_isOthers) {
      final customName = _customNameCtrl.text.trim();
      if (customName.isEmpty) return;
      final existing = ref.read(categoriesProvider).valueOrNull ?? [];
      final match = existing
          .where((c) => c.name.toLowerCase() == customName.toLowerCase())
          .firstOrNull;
      if (match != null) {
        categoryId = match.id;
      } else {
        categoryId = await ref
            .read(categoryRepositoryProvider)
            .create(name: customName, isCustom: true);
      }
    }

    setState(() => _saving = true);
    try {
      await widget.onAdd(categoryId, amount);
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context).textTheme;
    final inputVal = double.tryParse(_amountCtrl.text) ?? 0;
    final pctPreview = _isPctMode && widget.totalBudget > 0 && inputVal > 0
        ? (inputVal / 100) * widget.totalBudget
        : null;
    final resolvedAmount = _isPctMode && widget.totalBudget > 0
        ? (inputVal / 100) * widget.totalBudget
        : inputVal;
    final excess = resolvedAmount - widget.unplanned;

    return Padding(
      padding: EdgeInsets.only(
        left: 24, right: 24, top: 24,
        bottom: MediaQuery.of(context).viewInsets.bottom + 24,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          LocalizedText('ADD TARGET', style: t.headlineMedium),
          const SizedBox(height: 4),
          Text(
            'UNBUDGETED: ${formatPHP(widget.unplanned)}',
            style: t.bodySmall?.copyWith(
              color: widget.unplanned > 0 ? AppColors.secondaryDark : AppColors.danger,
              fontWeight: FontWeight.w700,
              letterSpacing: 0.5,
            ),
          ),
          const SizedBox(height: 12),
          Row(children: [
            _ModeToggle(
              label: '₱ FIXED',
              active: !_isPctMode,
              onTap: () => setState(() {
                _isPctMode = false;
                _amountCtrl.clear();
              }),
            ),
            const SizedBox(width: 8),
            _ModeToggle(
              label: '% OF BUDGET',
              active: _isPctMode,
              onTap: () => setState(() {
                _isPctMode = true;
                _amountCtrl.clear();
              }),
            ),
          ]),
          const SizedBox(height: 12),
          DropdownButtonFormField<String>(
            initialValue: _selectedCategoryId,
            items: [
              ...widget.categories.map(
                (c) => DropdownMenuItem(value: c.id, child: Text(c.name)),
              ),
              const DropdownMenuItem(
                value: _kOthersSentinel,
                child: Text('OTHERS / CUSTOM'),
              ),
            ],
            onChanged: (v) {
              if (v != null) setState(() => _selectedCategoryId = v);
            },
            decoration: const InputDecoration(
              labelText: 'CATEGORY',
              border: OutlineInputBorder(),
            ),
          ),
          if (_isOthers) ...[
            const SizedBox(height: 12),
            TextField(
              controller: _customNameCtrl,
              textCapitalization: TextCapitalization.words,
              decoration: const InputDecoration(
                labelText: 'NAME YOUR CATEGORY',
                border: OutlineInputBorder(),
              ),
            ),
          ],
          const SizedBox(height: 12),
          TextField(
            controller: _amountCtrl,
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
            onChanged: (_) => setState(() {}),
            decoration: InputDecoration(
              labelText: _isPctMode ? 'PERCENTAGE (0–100)' : 'AMOUNT (₱)',
              hintText: _isPctMode ? 'e.g. 30 for 30%' : null,
              border: const OutlineInputBorder(),
            ),
          ),
          if (pctPreview != null) ...[
            const SizedBox(height: 4),
            Text(
              '= ${formatPHP(pctPreview)}',
              style: t.bodySmall?.copyWith(color: AppColors.muted),
            ),
          ],
          if (excess > 0 && inputVal > 0) ...[
            const SizedBox(height: 4),
            Text(
              'EXCEEDS UNBUDGETED BY ${formatPHP(excess)}',
              style: t.bodySmall?.copyWith(color: AppColors.danger, fontWeight: FontWeight.w700),
            ),
          ],
          const SizedBox(height: 16),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: _saving ? null : _submit,
              child: LocalizedText(_saving ? 'ADDING...' : 'ADD TARGET'),
            ),
          ),
        ],
      ),
    );
  }
}

// ── Actual vs Target Summary Card ─────────────────────────────────────────────

class _ActualVsTargetCard extends StatelessWidget {
  final double totalPlanned;
  final double totalActual;
  const _ActualVsTargetCard({required this.totalPlanned, required this.totalActual});

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context).textTheme;
    final diff = totalPlanned - totalActual;
    final isUnder = diff >= 0;
    final diffColor = isUnder ? AppColors.secondaryDark : AppColors.danger;
    final diffLabel = isUnder ? 'UNDER' : 'OVER';

    return Container(
      margin: const EdgeInsets.only(top: 12),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        border: Border.all(color: AppColors.dark, width: 2),
      ),
      child: Column(
        children: [
          Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
            Text('TOTAL TARGETED',
                style: t.bodySmall?.copyWith(color: AppColors.muted, fontWeight: FontWeight.w700, letterSpacing: 0.5)),
            Text(formatPHP(totalPlanned),
                style: t.bodyMedium?.copyWith(fontWeight: FontWeight.w900)),
          ]),
          const SizedBox(height: 4),
          Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
            Text('TOTAL ACTUAL',
                style: t.bodySmall?.copyWith(color: AppColors.muted, fontWeight: FontWeight.w700, letterSpacing: 0.5)),
            Text(formatPHP(totalActual),
                style: t.bodyMedium?.copyWith(fontWeight: FontWeight.w900)),
          ]),
          const Divider(height: 16),
          Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
            Text(diffLabel,
                style: t.bodySmall?.copyWith(color: diffColor, fontWeight: FontWeight.w900, letterSpacing: 1)),
            Text(
              formatPHP(diff.abs()),
              style: t.titleMedium?.copyWith(color: diffColor, fontWeight: FontWeight.w900),
            ),
          ]),
        ],
      ),
    );
  }
}

// ── Unallocated Accounts Section ──────────────────────────────────────────────

class _CashInSection extends StatelessWidget {
  final List<BankAccount> allAccounts;
  final Set<String> allocatedAccountIds;
  final String? sourceAccountId;
  const _CashInSection({
    required this.allAccounts,
    required this.allocatedAccountIds,
    this.sourceAccountId,
  });

  @override
  Widget build(BuildContext context) {
    final unallocated = allAccounts
        .where((a) => !allocatedAccountIds.contains(a.id) && a.id != sourceAccountId)
        .toList();
    if (unallocated.isEmpty) return const SizedBox.shrink();

    final t = Theme.of(context).textTheme;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Divider(height: 20),
        Text(
          'UNALLOCATED ACCOUNTS',
          style: t.labelSmall?.copyWith(
            color: AppColors.muted,
            fontWeight: FontWeight.w900,
            letterSpacing: 1.5,
            fontSize: 9,
          ),
        ),
        const SizedBox(height: 6),
        ...unallocated.map((account) => Container(
          margin: const EdgeInsets.only(bottom: 6),
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
          decoration: BoxDecoration(
            border: Border.all(color: Theme.of(context).colorScheme.outline, width: 1),
            color: Theme.of(context).colorScheme.surface,
          ),
          child: Row(children: [
            PhosphorIcon(PhosphorIcons.minus(PhosphorIconsStyle.bold), size: 12, color: AppColors.muted),
            const SizedBox(width: 10),
            Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(account.name.toUpperCase(), style: t.bodyMedium?.copyWith(fontWeight: FontWeight.w900)),
              Text('NO ALLOCATION YET', style: t.labelSmall?.copyWith(color: AppColors.muted, letterSpacing: 1, fontSize: 9)),
            ]),
          ]),
        )),
      ],
    );
  }
}

// ── Source Money Card ─────────────────────────────────────────────────────────

class _SourceMoneyCard extends StatelessWidget {
  final String accountName;
  final double totalBudget;
  final double allocated;
  const _SourceMoneyCard({
    required this.accountName,
    required this.totalBudget,
    required this.allocated,
  });

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context).textTheme;
    final remaining = totalBudget - allocated;

    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.dark,
        border: Border.all(color: AppColors.secondary, width: 2),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(children: [
            PhosphorIcon(PhosphorIcons.bank(PhosphorIconsStyle.bold), size: 13, color: AppColors.secondary),
            const SizedBox(width: 6),
            Text(
              'SOURCE: ${accountName.toUpperCase()}',
              style: t.labelLarge?.copyWith(
                color: AppColors.secondary,
                fontWeight: FontWeight.w900,
                letterSpacing: 1.5,
                fontSize: 10,
              ),
            ),
          ]),
          const SizedBox(height: 10),
          Row(children: [
            Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text('BUDGET', style: t.labelSmall?.copyWith(color: AppColors.muted, fontSize: 9, letterSpacing: 1)),
              Text(
                formatPHP(totalBudget),
                style: t.headlineSmall?.copyWith(fontWeight: FontWeight.w900, color: Colors.white),
              ),
            ])),
            Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.end, children: [
              Text('UNALLOCATED', style: t.labelSmall?.copyWith(color: AppColors.muted, fontSize: 9, letterSpacing: 1)),
              Text(
                formatPHP(remaining),
                style: t.headlineSmall?.copyWith(
                  fontWeight: FontWeight.w900,
                  color: remaining >= 0 ? AppColors.success : AppColors.danger,
                ),
              ),
            ])),
          ]),
          const SizedBox(height: 10),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
            decoration: BoxDecoration(
              border: Border(top: BorderSide(color: Colors.white.withValues(alpha: 0.08))),
            ),
            child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
              PhosphorIcon(PhosphorIcons.info(PhosphorIconsStyle.bold), size: 12, color: AppColors.muted),
              const SizedBox(width: 6),
              Expanded(child: Text(
                'This is the budget allocated for this period — not the actual $accountName bank balance.',
                style: t.bodySmall?.copyWith(color: AppColors.muted, fontSize: 10, height: 1.4),
              )),
            ]),
          ),
        ],
      ),
    );
  }
}

// ── Mode Toggle ───────────────────────────────────────────────────────────────

class _ModeToggle extends StatelessWidget {
  final String label;
  final bool active;
  final VoidCallback onTap;
  const _ModeToggle({required this.label, required this.active, required this.onTap});

  @override
  Widget build(BuildContext context) => GestureDetector(
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
          decoration: BoxDecoration(
            color: active ? AppColors.dark : Colors.transparent,
            border: Border.all(color: AppColors.dark, width: 2),
          ),
          child: Text(
            label,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: active ? Colors.white : AppColors.dark,
                  fontWeight: FontWeight.w900,
                  letterSpacing: 0.5,
                ),
          ),
        ),
      );
}
