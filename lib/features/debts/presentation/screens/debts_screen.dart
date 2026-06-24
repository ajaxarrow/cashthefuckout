import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';
import 'package:cashthefuckout/core/theme/app_colors.dart';
import 'package:cashthefuckout/core/utils/currency_formatter.dart';
import 'package:cashthefuckout/core/widgets/brutalist_card.dart';
import 'package:cashthefuckout/core/database/app_database.dart';
import 'package:cashthefuckout/features/accounts/presentation/providers/accounts_provider.dart';
import 'package:cashthefuckout/features/debts/data/repositories/debt_repository.dart';
import 'package:cashthefuckout/features/debts/presentation/providers/debt_provider.dart';
import 'package:cashthefuckout/core/utils/localized_text.dart';
import 'package:cashthefuckout/core/utils/brutalist_toast.dart';
import 'package:cashthefuckout/core/widgets/brutalist_empty_state.dart';

class DebtsScreen extends ConsumerStatefulWidget {
  const DebtsScreen({super.key});
  @override
  ConsumerState<DebtsScreen> createState() => _DebtsScreenState();
}

class _DebtsScreenState extends ConsumerState<DebtsScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tab;

  @override
  void initState() {
    super.initState();
    _tab = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    _tab.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final debts = ref.watch(unsettledDebtsProvider);
    final t = Theme.of(context).textTheme;

    final oweThemList = debts.valueOrNull?.where((d) => d.isOwedByMe).toList() ?? [];
    final oweMeList = debts.valueOrNull?.where((d) => !d.isOwedByMe).toList() ?? [];
    final totalOwedByMe = oweThemList.fold<double>(0, (s, d) => s + d.amount);
    final totalOwedToMe = oweMeList.fold<double>(0, (s, d) => s + d.amount);
    final net = totalOwedToMe - totalOwedByMe;

    return Scaffold(
      appBar: AppBar(
        title: const LocalizedText('UTANG TRACKER'),
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(48),
          child: Container(
            color: AppColors.dark,
            child: TabBar(
              controller: _tab,
              indicatorColor: AppColors.secondary,
              indicatorWeight: 3,
              labelColor: AppColors.secondary,
              unselectedLabelColor: Colors.white,
              labelStyle: t.labelLarge?.copyWith(
                fontWeight: FontWeight.w900,
                letterSpacing: 1.5,
                fontSize: 11,
              ),
              tabs: const [
                Tab(text: 'OWE THEM'),
                Tab(text: 'OWE ME'),
              ],
            ),
          ),
        ),
      ),
      body: Column(
        children: [
          // Net summary bar
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            color: net >= 0 ? AppColors.success : AppColors.danger,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                LocalizedText(
                  net >= 0 ? 'THEY OWE YOU MORE' : 'YOU ARE IN THE HOLE',
                  style: t.labelLarge?.copyWith(
                    color: Colors.white,
                    letterSpacing: 1.5,
                    fontWeight: FontWeight.w900,
                  ),
                ),
                Text(
                  'NET: ${formatPHP(net.abs())}',
                  style: t.titleLarge?.copyWith(
                    color: Colors.white,
                    fontWeight: FontWeight.w900,
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: TabBarView(
              controller: _tab,
              children: [
                _DebtList(debts: oweThemList, isOwedByMe: true),
                _DebtList(debts: oweMeList, isOwedByMe: false),
              ],
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _showAddSheet(context),
        child: PhosphorIcon(PhosphorIcons.plus(PhosphorIconsStyle.bold)),
      ),
    );
  }

  void _showAddSheet(BuildContext context) {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      builder: (ctx) => _AddDebtSheet(
        initialIsOwedByMe: _tab.index == 0,
        onAdd: (person, amount, isOwedByMe, dueDate, description, isFromBank, bankAccountId) async {
          await ref.read(debtRepositoryProvider).create(
                personName: person,
                amount: amount,
                isOwedByMe: isOwedByMe,
                dueDate: dueDate,
                description: description,
                isFromBankAccount: isFromBank,
                bankAccountId: bankAccountId,
              );
          if (ctx.mounted) Navigator.pop(ctx);
        },
      ),
    );
  }
}

class _DebtList extends ConsumerWidget {
  final List<Debt> debts;
  final bool isOwedByMe;
  const _DebtList({required this.debts, required this.isOwedByMe});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final t = Theme.of(context).textTheme;
    final accentColor = isOwedByMe ? AppColors.danger : AppColors.success;

    Widget debtBody;
    if (debts.isEmpty) {
      debtBody = CustomScrollView(
        physics: const AlwaysScrollableScrollPhysics(),
        slivers: [SliverFillRemaining(hasScrollBody: false, child: BrutalistEmptyState(
          icon: PhosphorIcons.handshake(PhosphorIconsStyle.bold),
          title: isOwedByMe ? 'NO DEBTS. YOU ARE FREE.' : 'NOBODY OWES YOU.',
          subtitle: isOwedByMe ? 'You owe nobody anything. Rare.' : 'No one has borrowed from you.',
        ))],
      );
    } else {
    debtBody = ListView.separated(
      padding: const EdgeInsets.all(16),
      itemCount: debts.length,
      separatorBuilder: (_, __) => const SizedBox(height: 12),
      itemBuilder: (context, i) {
        final debt = debts[i];
        return BrutalistCard(
          accentColor: accentColor,
          padding: const EdgeInsets.all(0),
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.all(14),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          debt.personName.toUpperCase(),
                          style: t.titleLarge?.copyWith(fontWeight: FontWeight.w900),
                        ),
                        if (debt.description != null && debt.description!.isNotEmpty)
                          Text(debt.description!, style: t.bodyMedium?.copyWith(color: AppColors.muted)),
                        if (debt.dueDate != null)
                          Text(
                            'DUE: ${formatDate(debt.dueDate!)}',
                            style: t.bodyMedium?.copyWith(color: AppColors.primary, fontWeight: FontWeight.w700),
                          ),
                      ],
                    ),
                    Text(
                      formatPHP(debt.amount),
                      style: t.headlineMedium?.copyWith(
                        fontWeight: FontWeight.w900,
                        color: accentColor,
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                decoration: BoxDecoration(
                  border: Border(top: BorderSide(color: AppColors.border, width: 2)),
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: TextButton.icon(
                        onPressed: () => ref.read(debtRepositoryProvider).settle(debt.id),
                        icon: PhosphorIcon(PhosphorIcons.checkCircle(PhosphorIconsStyle.bold), size: 16),
                        label: const LocalizedText('SETTLE'),
                        style: TextButton.styleFrom(
                          foregroundColor: AppColors.success,
                          shape: const RoundedRectangleBorder(borderRadius: BorderRadius.zero),
                        ),
                      ),
                    ),
                    Container(width: 2, height: 40, color: AppColors.border),
                    Expanded(
                      child: TextButton.icon(
                        onPressed: () => ref.read(debtRepositoryProvider).delete(debt.id),
                        icon: PhosphorIcon(PhosphorIcons.trash(PhosphorIconsStyle.bold), size: 16),
                        label: const LocalizedText('DELETE'),
                        style: TextButton.styleFrom(
                          foregroundColor: AppColors.danger,
                          shape: const RoundedRectangleBorder(borderRadius: BorderRadius.zero),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
    }
    return RefreshIndicator(
      color: AppColors.primary,
      backgroundColor: AppColors.dark,
      strokeWidth: 2.5,
      onRefresh: () async {
        ref.invalidate(allDebtsProvider);
        await Future.delayed(const Duration(milliseconds: 300));
        if (context.mounted) showBrutalistToast(context, 'REFRESHED.');
      },
      child: debtBody,
    );
  }
}

class _AddDebtSheet extends ConsumerStatefulWidget {
  final bool initialIsOwedByMe;
  final Future<void> Function(
    String person,
    double amount,
    bool isOwedByMe,
    String? dueDate,
    String? description,
    bool isFromBankAccount,
    String? bankAccountId,
  ) onAdd;
  const _AddDebtSheet({required this.onAdd, this.initialIsOwedByMe = true});

  @override
  ConsumerState<_AddDebtSheet> createState() => _AddDebtSheetState();
}

class _AddDebtSheetState extends ConsumerState<_AddDebtSheet> {
  final _personCtrl = TextEditingController();
  final _amountCtrl = TextEditingController();
  final _descCtrl = TextEditingController();
  late bool _isOwedByMe;
  bool _isNewDebt = false; // false = historical, true = new (from bank)
  String? _dueDate;
  String? _selectedBankId;
  bool _saving = false;

  @override
  void initState() {
    super.initState();
    _isOwedByMe = widget.initialIsOwedByMe;
  }

  @override
  void dispose() {
    _personCtrl.dispose();
    _amountCtrl.dispose();
    _descCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context).textTheme;
    final accounts = ref.watch(accountsProvider).valueOrNull ?? [];

    return Padding(
      padding: EdgeInsets.only(
        left: 16, right: 16, top: 16,
        bottom: MediaQuery.of(context).viewInsets.bottom + 16,
      ),
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            LocalizedText('ADD DEBT', style: t.headlineMedium),
            const SizedBox(height: 12),

            // ── Debt type: Historical vs New ─────────────────────────────
            Text('DEBT TYPE', style: t.labelSmall?.copyWith(color: AppColors.muted, letterSpacing: 1.5, fontWeight: FontWeight.w900)),
            const SizedBox(height: 6),
            Row(children: [
              Expanded(
                child: GestureDetector(
                  onTap: () => setState(() { _isNewDebt = false; _selectedBankId = null; }),
                  child: Container(
                    padding: const EdgeInsets.symmetric(vertical: 10),
                    decoration: BoxDecoration(
                      color: !_isNewDebt ? AppColors.dark : AppColors.surface,
                      border: Border.all(color: AppColors.border, width: 2),
                    ),
                    child: Column(children: [
                      Text('HISTORICAL',
                          textAlign: TextAlign.center,
                          style: t.labelLarge?.copyWith(
                            color: !_isNewDebt ? Colors.white : AppColors.muted,
                            fontWeight: FontWeight.w900,
                          )),
                      Text('just record it',
                          style: t.bodySmall?.copyWith(color: AppColors.muted, fontSize: 9)),
                    ]),
                  ),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: GestureDetector(
                  onTap: () => setState(() => _isNewDebt = true),
                  child: Container(
                    padding: const EdgeInsets.symmetric(vertical: 10),
                    decoration: BoxDecoration(
                      color: _isNewDebt ? AppColors.accent : AppColors.surface,
                      border: Border.all(color: AppColors.border, width: 2),
                    ),
                    child: Column(children: [
                      Text('NEW DEBT',
                          textAlign: TextAlign.center,
                          style: t.labelLarge?.copyWith(
                            color: _isNewDebt ? AppColors.dark : AppColors.muted,
                            fontWeight: FontWeight.w900,
                          )),
                      Text('from my bank',
                          style: t.bodySmall?.copyWith(color: AppColors.muted, fontSize: 9)),
                    ]),
                  ),
                ),
              ),
            ]),
            const SizedBox(height: 12),

            // ── Direction: I owe / They owe ──────────────────────────────
            Text('DIRECTION', style: t.labelSmall?.copyWith(color: AppColors.muted, letterSpacing: 1.5, fontWeight: FontWeight.w900)),
            const SizedBox(height: 6),
            Row(children: [
              Expanded(
                child: GestureDetector(
                  onTap: () => setState(() => _isOwedByMe = true),
                  child: Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: _isOwedByMe ? AppColors.danger : AppColors.surface,
                      border: Border.all(color: AppColors.border, width: 2),
                    ),
                    child: LocalizedText('I OWE THEM',
                        textAlign: TextAlign.center,
                        style: t.labelLarge?.copyWith(
                          color: _isOwedByMe ? Colors.white : AppColors.dark,
                          fontWeight: FontWeight.w900,
                        )),
                  ),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: GestureDetector(
                  onTap: () => setState(() => _isOwedByMe = false),
                  child: Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: !_isOwedByMe ? AppColors.success : AppColors.surface,
                      border: Border.all(color: AppColors.border, width: 2),
                    ),
                    child: LocalizedText('THEY OWE ME',
                        textAlign: TextAlign.center,
                        style: t.labelLarge?.copyWith(
                          color: !_isOwedByMe ? Colors.white : AppColors.dark,
                          fontWeight: FontWeight.w900,
                        )),
                  ),
                ),
              ),
            ]),

            if (_isNewDebt) ...[
              const SizedBox(height: 8),
              Container(
                padding: const EdgeInsets.all(10),
                color: AppColors.surface,
                child: Text(
                  _isOwedByMe
                      ? 'They gave you money → your bank balance goes UP'
                      : 'You lent them money → your bank balance goes DOWN',
                  style: t.bodySmall?.copyWith(color: AppColors.muted, fontStyle: FontStyle.italic),
                ),
              ),
              const SizedBox(height: 8),
              if (accounts.isEmpty)
                Text('No bank accounts found. Add one first.',
                    style: t.bodySmall?.copyWith(color: AppColors.danger))
              else
                DropdownButtonFormField<String>(
                  initialValue: _selectedBankId,
                  hint: const Text('SELECT BANK ACCOUNT'),
                  items: accounts
                      .map((a) => DropdownMenuItem(value: a.id, child: Text(a.name)))
                      .toList(),
                  onChanged: (v) => setState(() => _selectedBankId = v),
                  decoration: const InputDecoration(
                    labelText: 'FROM ACCOUNT',
                    border: OutlineInputBorder(),
                  ),
                ),
            ],

            const SizedBox(height: 12),
            TextField(controller: _personCtrl,
                decoration: const InputDecoration(labelText: 'PERSON NAME')),
            const SizedBox(height: 8),
            TextField(
              controller: _amountCtrl,
              keyboardType: const TextInputType.numberWithOptions(decimal: true),
              decoration: const InputDecoration(labelText: 'AMOUNT (₱)'),
            ),
            const SizedBox(height: 8),
            TextField(controller: _descCtrl,
                decoration: const InputDecoration(labelText: 'DESCRIPTION (optional)')),
            const SizedBox(height: 8),
            OutlinedButton.icon(
              onPressed: () async {
                final picked = await showDatePicker(
                  context: context,
                  initialDate: DateTime.now(),
                  firstDate: DateTime(2020),
                  lastDate: DateTime.now().add(const Duration(days: 3650)),
                );
                if (picked != null) setState(() => _dueDate = picked.toIso8601String());
              },
              icon: PhosphorIcon(PhosphorIcons.calendarBlank(PhosphorIconsStyle.bold), size: 16),
              label: Text(_dueDate != null ? 'DUE: ${formatDate(_dueDate!)}' : 'SET DUE DATE'),
            ),
            const SizedBox(height: 16),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: _saving
                    ? null
                    : () async {
                        final person = _personCtrl.text.trim();
                        if (person.isEmpty) return;
                        final amount = double.tryParse(_amountCtrl.text) ?? 0;
                        if (amount <= 0) return;
                        if (_isNewDebt && _selectedBankId == null) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(content: Text('SELECT A BANK ACCOUNT.')),
                          );
                          return;
                        }
                        setState(() => _saving = true);
                        await widget.onAdd(
                          person,
                          amount,
                          _isOwedByMe,
                          _dueDate,
                          _descCtrl.text.trim().isEmpty ? null : _descCtrl.text.trim(),
                          _isNewDebt,
                          _isNewDebt ? _selectedBankId : null,
                        );
                      },
                child: LocalizedText(_saving ? 'ADDING...' : 'ADD DEBT'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
