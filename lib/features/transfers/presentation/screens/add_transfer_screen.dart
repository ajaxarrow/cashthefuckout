import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';
import 'package:cashthefuckout/core/theme/app_colors.dart';
import 'package:cashthefuckout/core/widgets/brutalist_card.dart';
import 'package:cashthefuckout/core/utils/currency_formatter.dart';
import 'package:cashthefuckout/core/database/app_database.dart';
import 'package:cashthefuckout/core/utils/localized_text.dart';
import 'package:cashthefuckout/features/accounts/presentation/providers/accounts_provider.dart';
import 'package:cashthefuckout/features/expenses/presentation/providers/expenses_provider.dart';
import 'package:cashthefuckout/features/funding_periods/data/repositories/allocation_repository.dart';
import 'package:cashthefuckout/features/funding_periods/presentation/providers/funding_periods_provider.dart';
import 'package:cashthefuckout/features/transfers/data/repositories/transfer_repository.dart';

class AddTransferScreen extends ConsumerStatefulWidget {
  final String? prefilledFromId;
  final String? prefilledToId;
  final double? prefilledAmount;
  final String? prefilledAllocationId;

  const AddTransferScreen({
    super.key,
    this.prefilledFromId,
    this.prefilledToId,
    this.prefilledAmount,
    this.prefilledAllocationId,
  });

  @override
  ConsumerState<AddTransferScreen> createState() => _AddTransferScreenState();
}

class _AddTransferScreenState extends ConsumerState<AddTransferScreen> {
  bool _isAccountTransfer = true;
  String? _fromId;
  String? _toId;
  final _amountCtrl = TextEditingController();
  final _notesCtrl = TextEditingController();
  final _feeCtrl = TextEditingController();
  String _transferDate = DateTime.now().toIso8601String().substring(0, 10);
  bool _saving = false;

  @override
  void initState() {
    super.initState();
    if (widget.prefilledFromId != null) _fromId = widget.prefilledFromId;
    if (widget.prefilledToId != null) _toId = widget.prefilledToId;
    if (widget.prefilledAmount != null) {
      _amountCtrl.text = toAmountStr(widget.prefilledAmount!);
    }
  }

  @override
  void dispose() {
    _amountCtrl.dispose();
    _notesCtrl.dispose();
    _feeCtrl.dispose();
    super.dispose();
  }

  bool get _isFromAllocation => widget.prefilledAllocationId != null;

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context).textTheme;
    final accounts = ref.watch(accountsProvider);
    final periods = ref.watch(fundingPeriodsProvider);

    final accountList = accounts.valueOrNull?.where((a) => !a.isArchived).toList() ?? [];
    final effectiveBalances = {
      for (final a in accountList)
        a.id: ref.watch(effectiveBalanceProvider(a.id)).valueOrNull ?? a.currentBalance,
    };

    return Scaffold(
      appBar: AppBar(title: const LocalizedText('EXECUTE TRANSFER')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (_isFromAllocation) ...[
              Container(
                margin: const EdgeInsets.only(bottom: 16),
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: AppColors.dark,
                  border: Border.all(color: AppColors.accent, width: 1.5),
                ),
                child: Row(children: [
                  PhosphorIcon(PhosphorIcons.arrowsLeftRight(PhosphorIconsStyle.bold), color: AppColors.accent, size: 16),
                  const SizedBox(width: 10),
                  Expanded(child: Text(
                    'PRE-FILLED FROM ALLOCATION — Review accounts and amount before executing.',
                    style: t.bodySmall?.copyWith(color: AppColors.accent, letterSpacing: 0.3),
                  )),
                ]),
              ),
            ],
            // Transfer type toggle
            Row(children: [
              Expanded(child: _TypeToggle(
                label: 'ACCOUNT',
                icon: PhosphorIcons.bank(PhosphorIconsStyle.bold),
                selected: _isAccountTransfer,
                onTap: () => setState(() { _isAccountTransfer = true; _fromId = null; _toId = null; }),
              )),
              const SizedBox(width: 8),
              Expanded(child: _TypeToggle(
                label: 'BUDGET',
                icon: PhosphorIcons.calendarBlank(PhosphorIconsStyle.bold),
                selected: !_isAccountTransfer,
                onTap: () => setState(() { _isAccountTransfer = false; _fromId = null; _toId = null; }),
              )),
            ]),
            const SizedBox(height: 24),

            if (_isAccountTransfer) ...[
              _buildAccountSelectors(context, accountList, t, effectiveBalances),
            ] else ...[
              _buildBudgetSelectors(context, periods, t),
            ],

            const SizedBox(height: 20),
            Text('AMOUNT', style: t.labelLarge?.copyWith(letterSpacing: 1.5, color: AppColors.muted)),
            const SizedBox(height: 6),
            TextField(
              controller: _amountCtrl,
              keyboardType: const TextInputType.numberWithOptions(decimal: true),
              style: t.headlineMedium?.copyWith(fontWeight: FontWeight.w900),
              decoration: const InputDecoration(
                prefixText: '₱ ',
                hintText: '0.00',
              ),
            ),
            const SizedBox(height: 16),
            Text('NOTES (OPTIONAL)', style: t.labelLarge?.copyWith(letterSpacing: 1.5, color: AppColors.muted)),
            const SizedBox(height: 6),
            TextField(controller: _notesCtrl, decoration: const InputDecoration(hintText: 'Why are you moving money around?')),
            if (_isAccountTransfer) ...[
              const SizedBox(height: 16),
              Text('TRANSACTION FEE (OPTIONAL)', style: t.labelLarge?.copyWith(letterSpacing: 1.5, color: AppColors.muted)),
              const SizedBox(height: 4),
              Text(
                'Auto-logged as an expense from the source account.',
                style: t.bodySmall?.copyWith(color: AppColors.muted, fontSize: 10),
              ),
              const SizedBox(height: 6),
              TextField(
                controller: _feeCtrl,
                keyboardType: const TextInputType.numberWithOptions(decimal: true),
                decoration: const InputDecoration(prefixText: '₱ ', hintText: '0.00'),
              ),
            ],
            const SizedBox(height: 16),
            OutlinedButton.icon(
              onPressed: () async {
                final picked = await showDatePicker(
                  context: context,
                  initialDate: DateTime.now(),
                  firstDate: DateTime(2020),
                  lastDate: DateTime.now().add(const Duration(days: 30)),
                );
                if (picked != null) setState(() => _transferDate = picked.toIso8601String().substring(0, 10));
              },
              icon: PhosphorIcon(PhosphorIcons.calendarBlank(PhosphorIconsStyle.bold), size: 16),
              label: Text('DATE: $_transferDate'),
            ),
            const SizedBox(height: 32),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: (_saving || _fromId == null || _toId == null) ? null : _execute,
                icon: PhosphorIcon(PhosphorIcons.arrowsLeftRight(PhosphorIconsStyle.bold)),
                label: LocalizedText(_saving ? 'EXECUTING...' : 'EXECUTE TRANSFER'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: _fromId != null && _toId != null ? AppColors.primary : AppColors.muted,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAccountSelectors(BuildContext context, List<BankAccount> accounts, TextTheme t, Map<String, double> effectiveBalances) {
    String balLabel(BankAccount a) => '${a.name} (${formatPHP(effectiveBalances[a.id] ?? a.currentBalance)})';
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('FROM ACCOUNT', style: t.labelLarge?.copyWith(letterSpacing: 1.5, color: AppColors.muted)),
        const SizedBox(height: 6),
        _DropdownSelector<BankAccount>(
          items: accounts.where((a) => a.id != _toId).toList(),
          value: accounts.where((a) => a.id == _fromId).firstOrNull,
          label: balLabel,
          hint: 'SELECT SOURCE ACCOUNT',
          onChanged: (a) => setState(() => _fromId = a?.id),
        ),
        const SizedBox(height: 16),
        Center(child: PhosphorIcon(PhosphorIcons.arrowDown(PhosphorIconsStyle.bold), size: 28, color: AppColors.primary)),
        const SizedBox(height: 16),
        Text('TO ACCOUNT', style: t.labelLarge?.copyWith(letterSpacing: 1.5, color: AppColors.muted)),
        const SizedBox(height: 6),
        _DropdownSelector<BankAccount>(
          items: accounts.where((a) => a.id != _fromId).toList(),
          value: accounts.where((a) => a.id == _toId).firstOrNull,
          label: balLabel,
          hint: 'SELECT DESTINATION ACCOUNT',
          onChanged: (a) => setState(() => _toId = a?.id),
        ),
      ],
    );
  }

  Widget _buildBudgetSelectors(BuildContext context, AsyncValue<List<dynamic>> periods, TextTheme t) {
    // Get spending plans for the latest period
    return periods.when(
      loading: () => const CircularProgressIndicator(),
      error: (e, _) => Text('$e'),
      data: (periodList) {
        if (periodList.isEmpty) {
          return BrutalistCard(
            accentColor: AppColors.warning,
            child: const LocalizedText('NO FUNDING PERIODS YET. CREATE ONE FIRST.'),
          );
        }
        return const _BudgetTransferSelectors();
      },
    );
  }

  Future<void> _execute() async {
    final amount = double.tryParse(_amountCtrl.text) ?? 0;
    if (amount <= 0 || _fromId == null || _toId == null) return;
    setState(() => _saving = true);

    try {
      final repo = ref.read(transferRepositoryProvider);
      final notes = _notesCtrl.text.trim().isEmpty ? null : _notesCtrl.text.trim();

      if (_isAccountTransfer) {
        final accounts = ref.read(accountsProvider).valueOrNull ?? [];
        final from = accounts.firstWhere((a) => a.id == _fromId);
        final to = accounts.firstWhere((a) => a.id == _toId);
        final newTransferId = await repo.createAccountTransfer(
          fromId: _fromId!, toId: _toId!,
          fromName: from.name, toName: to.name,
          amount: amount, notes: notes, transferDate: _transferDate,
        );

        if (widget.prefilledAllocationId != null) {
          await ref.read(allocationRepositoryProvider).markAsTransferred(
            widget.prefilledAllocationId!,
            newTransferId,
          );
        }

        final fee = double.tryParse(_feeCtrl.text.trim()) ?? 0;
        if (fee > 0) {
          final activePeriod = await ref.read(activeFundingPeriodProvider.future);
          await ref.read(expenseRepositoryProvider).record(
            amount: fee,
            categoryId: kTxnFeeCategoryId,
            accountId: _fromId!,
            fundingPeriodId: activePeriod?.id,
            expenseDate: DateTime.parse(_transferDate),
            notes: 'Transfer fee',
            tagIds: const [],
          );
        }
      }

      if (mounted) Navigator.pop(context);
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('TRANSFER FAILED: $e')),
        );
        setState(() => _saving = false);
      }
    }
  }
}

class _BudgetTransferSelectors extends ConsumerStatefulWidget {
  const _BudgetTransferSelectors();
  @override
  ConsumerState<_BudgetTransferSelectors> createState() => _BudgetTransferSelectorsState();
}

class _BudgetTransferSelectorsState extends ConsumerState<_BudgetTransferSelectors> {
  @override
  Widget build(BuildContext context) {
    return const BrutalistCard(
      accentColor: AppColors.warning,
      child: LocalizedText('Budget transfers: select a period from the Budget tab to transfer between spending plans.'),
    );
  }
}

class _TypeToggle extends StatelessWidget {
  final String label;
  final PhosphorIconData icon;
  final bool selected;
  final VoidCallback onTap;
  const _TypeToggle({required this.label, required this.icon, required this.selected, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 14),
        decoration: BoxDecoration(
          color: selected ? AppColors.dark : AppColors.surface,
          border: Border.all(color: AppColors.border, width: 2),
        ),
        child: Column(
          children: [
            PhosphorIcon(icon, color: selected ? AppColors.secondary : AppColors.muted, size: 24),
            const SizedBox(height: 4),
            Text(
              label,
              style: Theme.of(context).textTheme.labelLarge?.copyWith(
                color: selected ? AppColors.secondary : AppColors.muted,
                fontWeight: FontWeight.w900,
                letterSpacing: 1.5,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _DropdownSelector<T> extends StatelessWidget {
  final List<T> items;
  final T? value;
  final String Function(T) label;
  final String hint;
  final void Function(T?) onChanged;
  const _DropdownSelector({required this.items, required this.value, required this.label, required this.hint, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        border: Border.all(color: AppColors.border, width: 2),
        color: AppColors.surface,
      ),
      padding: const EdgeInsets.symmetric(horizontal: 12),
      child: DropdownButton<T>(
        value: value,
        hint: Text(hint, style: const TextStyle(color: AppColors.muted)),
        isExpanded: true,
        underline: const SizedBox.shrink(),
        items: items.map((item) => DropdownMenuItem<T>(
          value: item,
          child: Text(label(item)),
        )).toList(),
        onChanged: onChanged,
      ),
    );
  }
}
