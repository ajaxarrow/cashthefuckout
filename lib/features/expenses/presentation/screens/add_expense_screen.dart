import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:cashthefuckout/core/database/app_database.dart';
import 'package:cashthefuckout/core/utils/currency_formatter.dart';
import 'package:cashthefuckout/features/accounts/presentation/providers/accounts_provider.dart';
import 'package:cashthefuckout/features/categories/presentation/providers/categories_provider.dart';
import 'package:cashthefuckout/features/expenses/data/repositories/expense_repository.dart';
import 'package:cashthefuckout/features/expenses/presentation/providers/expenses_provider.dart';
import 'package:cashthefuckout/features/funding_periods/presentation/providers/funding_periods_provider.dart';
import 'package:cashthefuckout/features/tags/presentation/providers/tags_provider.dart';

class AddExpenseScreen extends ConsumerStatefulWidget {
  const AddExpenseScreen({super.key});
  @override ConsumerState<AddExpenseScreen> createState() => _State();
}

class _State extends ConsumerState<AddExpenseScreen> {
  final _amountCtrl = TextEditingController();
  final _notesCtrl = TextEditingController();
  String? _selectedCategoryId;
  String? _selectedAccountId;
  String? _selectedPeriodId;
  DateTime _expenseDate = DateTime.now();
  final Set<String> _selectedTagIds = {};
  ExpenseType _expenseType = ExpenseType.oneTime;
  bool _saving = false;

  @override
  void dispose() {
    _amountCtrl.dispose();
    _notesCtrl.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    final amount = double.tryParse(_amountCtrl.text.replaceAll(',', ''));
    if (amount == null || amount <= 0) return;
    if (_selectedCategoryId == null || _selectedAccountId == null || _selectedPeriodId == null) return;

    // Smart validation — warn but don't block
    final validation = await ref.read(expenseRepositoryProvider).validateExpense(
      amount: amount,
      categoryId: _selectedCategoryId!,
      fundingPeriodId: _selectedPeriodId!,
    );

    if (validation.exceedsBudget && mounted) {
      final proceed = await showDialog<bool>(
        context: context,
        builder: (_) => AlertDialog(
          title: const Text('Budget Warning'),
          content: Text(validation.message),
          actions: [
            TextButton(onPressed: () => Navigator.pop(context, false), child: const Text('Reconsider')),
            TextButton(
              onPressed: () => Navigator.pop(context, true),
              child: const Text('Ignore and continue your villain arc'),
            ),
          ],
        ),
      );
      if (proceed != true) return;
    }

    if (!mounted) return;
    setState(() => _saving = true);

    try {
      await ref.read(expenseRepositoryProvider).record(
        amount: amount,
        categoryId: _selectedCategoryId!,
        accountId: _selectedAccountId!,
        fundingPeriodId: _selectedPeriodId!,
        expenseDate: _expenseDate,
        notes: _notesCtrl.text.trim().isEmpty ? null : _notesCtrl.text.trim(),
        expenseType: _expenseType,
        tagIds: _selectedTagIds.toList(),
      );
      if (mounted) context.pop();
    } catch (e) {
      if (mounted) {
        setState(() => _saving = false);
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Error: $e')));
      }
    }
  }

  Future<void> _pickDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _expenseDate,
      firstDate: DateTime(2020),
      lastDate: DateTime.now().add(const Duration(days: 1)),
    );
    if (picked != null && mounted) setState(() => _expenseDate = picked);
  }

  @override
  Widget build(BuildContext context) {
    final accounts = ref.watch(accountsProvider);
    final categories = ref.watch(categoriesProvider);
    final periods = ref.watch(fundingPeriodsProvider);
    final tags = ref.watch(tagsProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Add Expense')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          // Amount — prominent
          TextField(
            controller: _amountCtrl,
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
            style: Theme.of(context).textTheme.displayMedium,
            decoration: const InputDecoration(
              prefixText: '₱ ',
              hintText: '0',
              border: OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 16),

          // Category
          categories.when(
            loading: () => const CircularProgressIndicator(),
            error: (e, _) => Text('$e'),
            data: (list) => DropdownButtonFormField<String>(
              value: _selectedCategoryId,
              hint: const Text('Category'),
              decoration: const InputDecoration(border: OutlineInputBorder()),
              items: list.map((c) => DropdownMenuItem(value: c.id, child: Text(c.name))).toList(),
              onChanged: (v) => setState(() => _selectedCategoryId = v),
            ),
          ),
          const SizedBox(height: 12),

          // Account
          accounts.when(
            loading: () => const CircularProgressIndicator(),
            error: (e, _) => Text('$e'),
            data: (list) => DropdownButtonFormField<String>(
              value: _selectedAccountId,
              hint: const Text('Account'),
              decoration: const InputDecoration(border: OutlineInputBorder()),
              items: list.map((a) => DropdownMenuItem(value: a.id, child: Text('${a.name} — ${formatPHP(a.currentBalance)}')))
                  .toList(),
              onChanged: (v) => setState(() => _selectedAccountId = v),
            ),
          ),
          const SizedBox(height: 12),

          // Funding Period
          periods.when(
            loading: () => const CircularProgressIndicator(),
            error: (e, _) => Text('$e'),
            data: (list) => DropdownButtonFormField<String>(
              value: _selectedPeriodId,
              hint: const Text('Funding Period'),
              decoration: const InputDecoration(border: OutlineInputBorder()),
              items: list.map((p) => DropdownMenuItem(value: p.id, child: Text(p.title))).toList(),
              onChanged: (v) => setState(() => _selectedPeriodId = v),
            ),
          ),
          const SizedBox(height: 12),

          // Date
          OutlinedButton.icon(
            icon: const Icon(Icons.calendar_today),
            label: Text(_expenseDate.toIso8601String().substring(0, 10)),
            onPressed: _pickDate,
          ),
          const SizedBox(height: 16),

          // Tags
          tags.when(
            loading: () => const SizedBox.shrink(),
            error: (_, __) => const SizedBox.shrink(),
            data: (list) => list.isEmpty ? const SizedBox.shrink() : Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Tags', style: Theme.of(context).textTheme.titleLarge),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 8,
                  children: list.map((tag) => FilterChip(
                    label: Text(tag.name),
                    selected: _selectedTagIds.contains(tag.id),
                    onSelected: (selected) => setState(() {
                      if (selected) _selectedTagIds.add(tag.id);
                      else _selectedTagIds.remove(tag.id);
                    }),
                  )).toList(),
                ),
                const SizedBox(height: 16),
              ],
            ),
          ),

          // Expense type
          Text('Type', style: Theme.of(context).textTheme.titleLarge),
          const SizedBox(height: 8),
          SegmentedButton<ExpenseType>(
            segments: const [
              ButtonSegment(value: ExpenseType.oneTime, label: Text('One-time')),
              ButtonSegment(value: ExpenseType.recurring, label: Text('Recurring')),
              ButtonSegment(value: ExpenseType.installment, label: Text('Installment')),
            ],
            selected: {_expenseType},
            onSelectionChanged: (s) => setState(() => _expenseType = s.first),
          ),
          const SizedBox(height: 16),

          // Notes
          TextField(
            controller: _notesCtrl,
            maxLines: 3,
            decoration: const InputDecoration(
              labelText: 'Notes (optional)',
              border: OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 24),

          // Submit
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: _saving ? null : _submit,
              child: Text(_saving ? 'Saving...' : 'Add Expense'),
            ),
          ),
        ]),
      ),
    );
  }
}
