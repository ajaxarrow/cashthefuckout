import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:cashthefuckout/core/database/app_database.dart';
import 'package:cashthefuckout/core/utils/currency_formatter.dart';
import 'package:cashthefuckout/features/accounts/presentation/providers/accounts_provider.dart';
import 'package:cashthefuckout/features/categories/presentation/providers/categories_provider.dart';
import 'package:cashthefuckout/features/funding_periods/data/repositories/allocation_repository.dart';
import 'package:cashthefuckout/features/funding_periods/data/repositories/spending_plan_repository.dart';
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

    return Scaffold(
      appBar: AppBar(
        title: period.when(
          loading: () => const Text('Loading...'),
          error: (_, __) => const Text('Period Details'),
          data: (p) => Text(p?.title ?? 'Period Details'),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Allocations', style: Theme.of(context).textTheme.headlineMedium),
            const SizedBox(height: 8),
            allocations.when(
              loading: () => const CircularProgressIndicator(),
              error: (e, _) => Text('Error: $e'),
              data: (list) => Column(
                children: [
                  ...list.map((a) {
                    final account = accounts.valueOrNull
                        ?.where((acc) => acc.id == a.accountId)
                        .firstOrNull;
                    return ListTile(
                      title: Text(account?.name ?? a.accountId),
                      trailing: Text(formatPHP(a.amount)),
                    );
                  }),
                  TextButton.icon(
                    icon: const Icon(Icons.add),
                    label: const Text('Add Allocation'),
                    onPressed: () => _showAddAllocationSheet(
                      context,
                      ref,
                      accounts.valueOrNull ?? [],
                    ),
                  ),
                ],
              ),
            ),
            const Divider(height: 32),
            Text('Spending Plans', style: Theme.of(context).textTheme.headlineMedium),
            const SizedBox(height: 8),
            plans.when(
              loading: () => const CircularProgressIndicator(),
              error: (e, _) => Text('Error: $e'),
              data: (list) => Column(
                children: [
                  ...list.map((plan) {
                    final category = categories.valueOrNull
                        ?.where((c) => c.id == plan.categoryId)
                        .firstOrNull;
                    return ListTile(
                      title: Text(category?.name ?? plan.categoryId),
                      trailing: Text(formatPHP(plan.plannedAmount)),
                    );
                  }),
                  TextButton.icon(
                    icon: const Icon(Icons.add),
                    label: const Text('Add Spending Plan'),
                    onPressed: () => _showAddPlanSheet(
                      context,
                      ref,
                      categories.valueOrNull ?? [],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () => context.go('/funding-periods/$periodId/report'),
                child: const Text('View Monthly Report'),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showAddAllocationSheet(
    BuildContext context,
    WidgetRef ref,
    List<BankAccount> accounts,
  ) {
    if (accounts.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Add a bank account first.')),
      );
      return;
    }
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      builder: (ctx) => _AllocationSheet(
        accounts: accounts,
        initialAccountId: accounts.first.id,
        onAdd: (accountId, amount) async {
          try {
            await ref.read(allocationRepositoryProvider).allocate(
              fundingPeriodId: periodId,
              accountId: accountId,
              amount: amount,
            );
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

  void _showAddPlanSheet(
    BuildContext context,
    WidgetRef ref,
    List<SpendingCategory> categories,
  ) {
    if (categories.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Add a spending category first.')),
      );
      return;
    }
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      builder: (ctx) => _SpendingPlanSheet(
        categories: categories,
        onAdd: (categoryId, amount) async {
          try {
            await ref.read(spendingPlanRepositoryProvider).createPlan(
              fundingPeriodId: periodId,
              categoryId: categoryId,
              plannedAmount: amount,
            );
            if (ctx.mounted) Navigator.pop(ctx);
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
}

class _AllocationSheet extends StatefulWidget {
  final List<BankAccount> accounts;
  final String initialAccountId;
  final Future<void> Function(String accountId, double amount) onAdd;

  const _AllocationSheet({
    required this.accounts,
    required this.initialAccountId,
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
  Widget build(BuildContext context) => Padding(
        padding: EdgeInsets.only(
          left: 24,
          right: 24,
          top: 24,
          bottom: MediaQuery.of(context).viewInsets.bottom + 24,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Add Allocation', style: Theme.of(context).textTheme.headlineMedium),
            const SizedBox(height: 16),
            DropdownButtonFormField<String>(
              value: _selectedAccountId,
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
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'Amount (₱)',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () async {
                  final amount = double.tryParse(_amountCtrl.text) ?? 0;
                  if (amount <= 0) return;
                  await widget.onAdd(_selectedAccountId, amount);
                },
                child: const Text('Add Allocation'),
              ),
            ),
          ],
        ),
      );
}

class _SpendingPlanSheet extends StatefulWidget {
  final List<SpendingCategory> categories;
  final Future<void> Function(String categoryId, double amount) onAdd;

  const _SpendingPlanSheet({
    required this.categories,
    required this.onAdd,
  });

  @override
  State<_SpendingPlanSheet> createState() => _SpendingPlanSheetState();
}

class _SpendingPlanSheetState extends State<_SpendingPlanSheet> {
  late String _selectedCategoryId;
  final _amountCtrl = TextEditingController();

  @override
  void initState() {
    super.initState();
    _selectedCategoryId = widget.categories.first.id;
  }

  @override
  void dispose() {
    _amountCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => Padding(
        padding: EdgeInsets.only(
          left: 24,
          right: 24,
          top: 24,
          bottom: MediaQuery.of(context).viewInsets.bottom + 24,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Add Spending Plan', style: Theme.of(context).textTheme.headlineMedium),
            const SizedBox(height: 16),
            DropdownButtonFormField<String>(
              value: _selectedCategoryId,
              items: widget.categories
                  .map((c) => DropdownMenuItem(value: c.id, child: Text(c.name)))
                  .toList(),
              onChanged: (v) {
                if (v != null) setState(() => _selectedCategoryId = v);
              },
              decoration: const InputDecoration(
                labelText: 'Category',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _amountCtrl,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'Planned amount (₱)',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () async {
                  final amount = double.tryParse(_amountCtrl.text) ?? 0;
                  if (amount <= 0) return;
                  await widget.onAdd(_selectedCategoryId, amount);
                },
                child: const Text('Add Plan'),
              ),
            ),
          ],
        ),
      );
}
