import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';
import 'package:cashthefuckout/core/database/app_database.dart';
import 'package:cashthefuckout/core/theme/app_colors.dart';
import 'package:cashthefuckout/core/utils/currency_formatter.dart';
import 'package:cashthefuckout/core/utils/brutalist_toast.dart';
import 'package:cashthefuckout/core/utils/localized_text.dart';
import 'package:cashthefuckout/core/widgets/brutalist_card.dart';
import 'package:cashthefuckout/core/widgets/brutalist_empty_state.dart';
import 'package:cashthefuckout/features/accounts/presentation/providers/accounts_provider.dart';
import 'package:cashthefuckout/features/transfers/data/repositories/transfer_repository.dart';

enum _SortMode { manual, name, balance }

class AccountsScreen extends ConsumerStatefulWidget {
  const AccountsScreen({super.key});
  @override
  ConsumerState<AccountsScreen> createState() => _AccountsScreenState();
}

class _AccountsScreenState extends ConsumerState<AccountsScreen> {
  _SortMode _sortMode = _SortMode.manual;

  List<BankAccount> _sorted(List<BankAccount> list) {
    final copy = [...list];
    switch (_sortMode) {
      case _SortMode.name:
        copy.sort((a, b) => a.name.toLowerCase().compareTo(b.name.toLowerCase()));
      case _SortMode.balance:
        copy.sort((a, b) => b.currentBalance.compareTo(a.currentBalance));
      case _SortMode.manual:
        break;
    }
    return copy;
  }

  Widget _sectionHeader(String label) => Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        child: Row(children: [
          Expanded(child: Divider(color: AppColors.border, height: 1)),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10),
            child: Text(label,
                style: const TextStyle(
                    color: AppColors.muted,
                    fontSize: 9,
                    fontWeight: FontWeight.w900,
                    letterSpacing: 1.5)),
          ),
          Expanded(child: Divider(color: AppColors.border, height: 1)),
        ]),
      );

  @override
  Widget build(BuildContext context) {
    final accounts = ref.watch(accountsProvider);
    final t = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(
        title: const LocalizedText('BANK ACCOUNTS'),
        actions: [
          // Sort cycle button
          IconButton(
            icon: PhosphorIcon(
              _sortMode == _SortMode.name
                  ? PhosphorIcons.sortAscending(PhosphorIconsStyle.bold)
                  : _sortMode == _SortMode.balance
                      ? PhosphorIcons.currencyCircleDollar(PhosphorIconsStyle.bold)
                      : PhosphorIcons.arrowsDownUp(PhosphorIconsStyle.bold),
              color: _sortMode != _SortMode.manual ? AppColors.secondary : null,
            ),
            tooltip: _sortMode == _SortMode.manual
                ? 'Sort by name'
                : _sortMode == _SortMode.name
                    ? 'Sort by balance'
                    : 'Back to manual order',
            onPressed: () => setState(() {
              _sortMode = switch (_sortMode) {
                _SortMode.manual => _SortMode.name,
                _SortMode.name => _SortMode.balance,
                _SortMode.balance => _SortMode.manual,
              };
            }),
          ),
          IconButton(
            icon: PhosphorIcon(PhosphorIcons.arrowsLeftRight(PhosphorIconsStyle.bold)),
            tooltip: 'TRANSFER FUNDS',
            onPressed: () => context.push('/transfers/add'),
          ),
        ],
      ),
      body: accounts.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => Center(child: Text('Error: $e')),
        data: (list) {
          final wallet = list.where((a) => a.id == kPhysicalWalletId).firstOrNull;
          final others = list.where((a) => a.id != kPhysicalWalletId).toList();
          final bankAccts = _sorted(others.where((a) => !a.isSavingsAccount).toList());
          final savingsAccts = _sorted(others.where((a) => a.isSavingsAccount).toList());
          final total = list.fold<double>(0, (s, a) => s + a.currentBalance);

          Widget accountCard(BankAccount account) =>
              _AccountCard(
                account: account,
                onTap: () => context.push('/accounts/${account.id}'),
                onLongPress: () => _showOptionsSheet(context, account),
              );

          final accountsBody = Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(16),
                color: AppColors.dark,
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  LocalizedText('TOTAL BALANCE',
                      style: t.labelLarge?.copyWith(
                          color: AppColors.muted, letterSpacing: 1.5, fontSize: 10)),
                  const SizedBox(height: 4),
                  Text(
                    formatPHP(total),
                    style: t.headlineLarge?.copyWith(
                      color: total >= 0 ? AppColors.secondary : AppColors.danger,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                  if (_sortMode != _SortMode.manual)
                    Padding(
                      padding: const EdgeInsets.only(top: 4),
                      child: Text(
                        _sortMode == _SortMode.name ? 'SORTED: A → Z' : 'SORTED: BALANCE ↓',
                        style: t.labelSmall?.copyWith(
                            color: AppColors.secondary, letterSpacing: 1.5, fontSize: 9),
                      ),
                    ),
                ]),
              ),
              if (wallet != null)
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
                  child: _AccountCard(
                    account: wallet,
                    isPhysicalWallet: true,
                    onTap: () => context.push('/accounts/${wallet.id}'),
                    onLongPress: () => _showOptionsSheet(context, wallet),
                  ),
                ),
              Expanded(
                child: others.isEmpty
                    ? CustomScrollView(
                        physics: const AlwaysScrollableScrollPhysics(),
                        slivers: [
                          SliverFillRemaining(
                            hasScrollBody: false,
                            child: wallet != null
                                ? Center(
                                    child: Padding(
                                      padding: const EdgeInsets.all(32),
                                      child: Column(mainAxisSize: MainAxisSize.min, children: [
                                        PhosphorIcon(PhosphorIcons.bank(PhosphorIconsStyle.bold),
                                            size: 36, color: AppColors.muted),
                                        const SizedBox(height: 12),
                                        Text('ADD YOUR BANK ACCOUNTS',
                                            style: t.labelLarge?.copyWith(
                                                color: AppColors.muted,
                                                fontWeight: FontWeight.w900,
                                                letterSpacing: 1.5),
                                            textAlign: TextAlign.center),
                                      ]),
                                    ),
                                  )
                                : BrutalistEmptyState(
                                    icon: PhosphorIcons.bank(PhosphorIconsStyle.bold),
                                    title: 'NO ACCOUNTS YET.',
                                    subtitle: 'TAP + TO ADD ONE.',
                                  ),
                          )
                        ],
                      )
                    : _sortMode == _SortMode.manual
                        ? ReorderableListView(
                            padding: const EdgeInsets.only(
                                top: 8, left: 16, right: 16, bottom: 80),
                            onReorder: (oldIndex, newIndex) {
                              if (newIndex > oldIndex) newIndex--;
                              final updated = [...others];
                              final item = updated.removeAt(oldIndex);
                              updated.insert(newIndex, item);
                              ref
                                  .read(accountRepositoryProvider)
                                  .updateSortOrder(updated.map((a) => a.id).toList());
                            },
                            children: [
                              if (bankAccts.isNotEmpty)
                                KeyedSubtree(
                                    key: const ValueKey('__hdr_bank__'),
                                    child: _sectionHeader('BANK ACCOUNTS')),
                              for (final a in bankAccts)
                                Container(
                                    key: ValueKey(a.id),
                                    margin: const EdgeInsets.only(bottom: 12),
                                    child: accountCard(a)),
                              if (savingsAccts.isNotEmpty)
                                KeyedSubtree(
                                    key: const ValueKey('__hdr_savings__'),
                                    child: _sectionHeader('SAVINGS ACCOUNTS')),
                              for (final a in savingsAccts)
                                Container(
                                    key: ValueKey('s_${a.id}'),
                                    margin: const EdgeInsets.only(bottom: 12),
                                    child: accountCard(a)),
                            ],
                          )
                        : ListView(
                            padding: const EdgeInsets.only(
                                top: 8, left: 16, right: 16, bottom: 80),
                            children: [
                              if (bankAccts.isNotEmpty) _sectionHeader('BANK ACCOUNTS'),
                              for (final a in bankAccts)
                                Padding(
                                    padding: const EdgeInsets.only(bottom: 12),
                                    child: accountCard(a)),
                              if (savingsAccts.isNotEmpty)
                                _sectionHeader('SAVINGS ACCOUNTS'),
                              for (final a in savingsAccts)
                                Padding(
                                    padding: const EdgeInsets.only(bottom: 12),
                                    child: accountCard(a)),
                            ],
                          ),
              ),
            ],
          );

          return RefreshIndicator(
            color: AppColors.primary,
            backgroundColor: AppColors.dark,
            strokeWidth: 2.5,
            onRefresh: () async {
              ref.invalidate(accountsProvider);
              ref.invalidate(effectiveBalanceProvider);
              await Future.delayed(const Duration(milliseconds: 300));
              if (context.mounted) showBrutalistToast(context, 'REFRESHED.');
            },
            child: accountsBody,
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _showAddSheet(context),
        child: PhosphorIcon(PhosphorIcons.plus(PhosphorIconsStyle.bold)),
      ),
    );
  }

  void _showOptionsSheet(BuildContext context, BankAccount account) {
    showModalBottomSheet<void>(
      context: context,
      builder: (ctx) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: PhosphorIcon(PhosphorIcons.pencilSimple(PhosphorIconsStyle.bold)),
              title: const LocalizedText('EDIT'),
              onTap: () {
                Navigator.pop(ctx);
                _showEditSheet(context, account);
              },
            ),
            ListTile(
              leading: PhosphorIcon(PhosphorIcons.plusCircle(PhosphorIconsStyle.bold), color: AppColors.success),
              title: const LocalizedText('DEPOSIT FUNDS', style: TextStyle(color: AppColors.success)),
              onTap: () {
                Navigator.pop(ctx);
                _showDepositSheet(context, account);
              },
            ),
            if (account.id != kPhysicalWalletId)
              ListTile(
                leading: PhosphorIcon(PhosphorIcons.wallet(PhosphorIconsStyle.bold), color: AppColors.accent),
                title: LocalizedText('DEPOSIT TO WALLET', style: TextStyle(color: AppColors.accent)),
                subtitle: const Text('Move cash to Physical Wallet', style: TextStyle(fontSize: 11)),
                onTap: () {
                  Navigator.pop(ctx);
                  _showDepositToWalletSheet(context, account);
                },
              ),
            ListTile(
              leading: PhosphorIcon(PhosphorIcons.archive(PhosphorIconsStyle.bold), color: AppColors.danger),
              title: const LocalizedText('ARCHIVE', style: TextStyle(color: AppColors.danger)),
              onTap: () async {
                Navigator.pop(ctx);
                try { await ref.read(accountRepositoryProvider).archive(account.id); } catch (_) {}
              },
            ),
          ],
        ),
      ),
    );
  }

  void _showDepositSheet(BuildContext context, BankAccount account) {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      builder: (ctx) => _DepositSheet(account: account, ref: ref),
    );
  }

  void _showDepositToWalletSheet(BuildContext context, BankAccount account) {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      builder: (ctx) => _DepositToWalletSheet(account: account, ref: ref),
    );
  }

  void _showEditSheet(BuildContext context, BankAccount account) {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      builder: (ctx) => _EditAccountSheet(
        account: account,
        onSave: (name, notes, isSavings) async {
          await ref.read(accountRepositoryProvider).update(
            id: account.id,
            name: name,
            notes: notes,
            isSavingsAccount: isSavings,
          );
          if (ctx.mounted) Navigator.pop(ctx);
        },
      ),
    );
  }

  void _showAddSheet(BuildContext context) {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      builder: (ctx) => _AddAccountSheet(
        onAdd: (name, balance, notes, isSavings) async {
          await ref.read(accountRepositoryProvider).create(
            name: name,
            currentBalance: balance,
            notes: notes,
            isSavingsAccount: isSavings,
          );
          if (ctx.mounted) Navigator.pop(ctx);
        },
      ),
    );
  }
}

// ── Account Card ──────────────────────────────────────────────────────────────

class _AccountCard extends ConsumerWidget {
  final BankAccount account;
  final VoidCallback? onTap;
  final VoidCallback onLongPress;
  final bool isPhysicalWallet;
  const _AccountCard({required this.account, required this.onLongPress, this.onTap, this.isPhysicalWallet = false});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final t = Theme.of(context).textTheme;
    final effectiveBal = ref.watch(effectiveBalanceProvider(account.id));
    final displayBal = effectiveBal.valueOrNull ?? account.currentBalance;

    return BrutalistCard(
      accentColor: isPhysicalWallet
          ? AppColors.warning
          : account.isSavingsAccount
              ? AppColors.accent
              : (displayBal >= 0 ? AppColors.success : AppColors.danger),
      onTap: onTap,
      onLongPress: onLongPress,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Row(children: [
                Flexible(
                  child: Text(
                    account.name.toUpperCase(),
                    style: t.titleLarge?.copyWith(fontWeight: FontWeight.w900),
                  ),
                ),
                if (isPhysicalWallet) ...[
                  const SizedBox(width: 8),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                    color: AppColors.warning,
                    child: Text('CASH', style: t.labelSmall?.copyWith(color: AppColors.dark, fontWeight: FontWeight.w900, fontSize: 9, letterSpacing: 1)),
                  ),
                ] else if (account.isSavingsAccount) ...[
                  const SizedBox(width: 8),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                    color: AppColors.accent,
                    child: Text('SAVINGS', style: t.labelSmall?.copyWith(color: AppColors.dark, fontWeight: FontWeight.w900, fontSize: 9, letterSpacing: 1)),
                  ),
                ],
              ]),
              if (account.notes != null && account.notes!.isNotEmpty)
                Text(account.notes!, style: t.bodyMedium?.copyWith(color: AppColors.muted)),
              LocalizedText('TAP TO VIEW · HOLD FOR OPTIONS', style: t.bodyMedium?.copyWith(color: AppColors.muted, fontSize: 9, letterSpacing: 1)),
            ]),
          ),
          const SizedBox(width: 12),
          Column(crossAxisAlignment: CrossAxisAlignment.end, children: [
            effectiveBal.when(
              data: (b) => Text(
                formatPHP(b),
                style: t.headlineMedium?.copyWith(
                  fontWeight: FontWeight.w900,
                  color: b >= 0 ? AppColors.success : AppColors.danger,
                ),
              ),
              loading: () => Text(formatPHP(account.currentBalance),
                style: t.headlineMedium?.copyWith(fontWeight: FontWeight.w900, color: AppColors.muted)),
              error: (_, __) => Text(formatPHP(account.currentBalance),
                style: t.headlineMedium?.copyWith(fontWeight: FontWeight.w900, color: AppColors.muted)),
            ),
            Text('EFFECTIVE', style: t.labelSmall?.copyWith(color: AppColors.muted, fontSize: 9, letterSpacing: 1)),
          ]),
        ],
      ),
    );
  }
}

// ── Deposit Sheet ─────────────────────────────────────────────────────────────

class _DepositSheet extends StatefulWidget {
  final BankAccount account;
  final WidgetRef ref;
  const _DepositSheet({required this.account, required this.ref});

  @override
  State<_DepositSheet> createState() => _DepositSheetState();
}

class _DepositSheetState extends State<_DepositSheet> {
  final _ctrl = TextEditingController();
  bool _saving = false;

  @override
  void dispose() { _ctrl.dispose(); super.dispose(); }

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context).textTheme;
    return Padding(
      padding: EdgeInsets.only(left: 16, right: 16, top: 24, bottom: MediaQuery.of(context).viewInsets.bottom + 24),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('DEPOSIT FUNDS', style: t.headlineSmall?.copyWith(fontWeight: FontWeight.w900, letterSpacing: 1)),
          const SizedBox(height: 4),
          Text('How much are we putting into ${widget.account.name}?', style: t.bodySmall?.copyWith(color: AppColors.muted)),
          const SizedBox(height: 16),
          TextField(
            controller: _ctrl,
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
            autofocus: true,
            decoration: const InputDecoration(labelText: 'AMOUNT (₱)', prefixText: '₱ '),
          ),
          const SizedBox(height: 20),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: _saving ? null : () async {
                final amount = double.tryParse(_ctrl.text.trim().replaceAll(',', ''));
                if (amount == null || amount <= 0) return;
                setState(() => _saving = true);
                final newBal = widget.account.currentBalance + amount;
                await widget.ref.read(accountRepositoryProvider).updateBalance(widget.account.id, newBal);
                await widget.ref.read(transferRepositoryProvider).logDeposit(
                  toId: widget.account.id,
                  toName: widget.account.name,
                  amount: amount,
                );
                if (context.mounted) Navigator.pop(context);
              },
              child: Text(_saving ? 'DEPOSITING...' : 'DEPOSIT'),
            ),
          ),
        ],
      ),
    );
  }
}

// ── Deposit to Wallet Sheet ───────────────────────────────────────────────────

class _DepositToWalletSheet extends StatefulWidget {
  final BankAccount account;
  final WidgetRef ref;
  const _DepositToWalletSheet({required this.account, required this.ref});

  @override
  State<_DepositToWalletSheet> createState() => _DepositToWalletSheetState();
}

class _DepositToWalletSheetState extends State<_DepositToWalletSheet> {
  final _ctrl = TextEditingController();
  bool _saving = false;

  @override
  void dispose() { _ctrl.dispose(); super.dispose(); }

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context).textTheme;
    return Padding(
      padding: EdgeInsets.only(left: 16, right: 16, top: 24, bottom: MediaQuery.of(context).viewInsets.bottom + 24),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('DEPOSIT TO WALLET', style: t.headlineSmall?.copyWith(fontWeight: FontWeight.w900, letterSpacing: 1)),
          const SizedBox(height: 4),
          Text(
            'Move cash from ${widget.account.name} to Physical Wallet.',
            style: t.bodySmall?.copyWith(color: AppColors.muted),
          ),
          const SizedBox(height: 16),
          TextField(
            controller: _ctrl,
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
            autofocus: true,
            decoration: const InputDecoration(labelText: 'AMOUNT (₱)', prefixText: '₱ '),
          ),
          const SizedBox(height: 20),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: _saving ? null : () async {
                final amount = double.tryParse(_ctrl.text.trim().replaceAll(',', ''));
                if (amount == null || amount <= 0) return;
                setState(() => _saving = true);
                try {
                  await widget.ref.read(transferRepositoryProvider).createAccountTransfer(
                    fromId: widget.account.id,
                    toId: kPhysicalWalletId,
                    fromName: widget.account.name,
                    toName: 'Physical Wallet',
                    amount: amount,
                    notes: 'Cash withdrawal to wallet',
                    transferDate: DateTime.now().toIso8601String().substring(0, 10),
                  );
                  if (context.mounted) Navigator.pop(context);
                } catch (e) {
                  setState(() => _saving = false);
                  if (context.mounted) {
                    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Failed: $e')));
                  }
                }
              },
              style: ElevatedButton.styleFrom(backgroundColor: AppColors.accent),
              child: Text(_saving ? 'MOVING...' : 'MOVE TO WALLET'),
            ),
          ),
        ],
      ),
    );
  }
}

// ── Add Account Sheet ─────────────────────────────────────────────────────────

class _AddAccountSheet extends StatefulWidget {
  final Future<void> Function(String name, double balance, String? notes, bool isSavings) onAdd;
  const _AddAccountSheet({required this.onAdd});

  @override
  State<_AddAccountSheet> createState() => _AddAccountSheetState();
}

class _AddAccountSheetState extends State<_AddAccountSheet> {
  final _nameCtrl = TextEditingController();
  final _balanceCtrl = TextEditingController();
  final _notesCtrl = TextEditingController();
  bool _isSavings = false;

  @override
  void dispose() {
    _nameCtrl.dispose();
    _balanceCtrl.dispose();
    _notesCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context).textTheme;
    return Padding(
      padding: EdgeInsets.only(left: 16, right: 16, top: 16, bottom: MediaQuery.of(context).viewInsets.bottom + 16),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          LocalizedText('ADD ACCOUNT', style: t.headlineMedium),
          const SizedBox(height: 16),
          TextField(controller: _nameCtrl, decoration: const InputDecoration(labelText: 'ACCOUNT NAME')),
          const SizedBox(height: 8),
          TextField(
            controller: _balanceCtrl,
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
            decoration: const InputDecoration(labelText: 'STARTING BALANCE (₱)', prefixText: '₱ '),
          ),
          const SizedBox(height: 8),
          TextField(controller: _notesCtrl, decoration: const InputDecoration(labelText: 'NOTES (optional)')),
          const SizedBox(height: 8),
          SwitchListTile(
            title: const Text('SAVINGS ACCOUNT'),
            subtitle: Text('Marks this as a savings destination.', style: t.bodySmall?.copyWith(color: AppColors.muted)),
            value: _isSavings,
            onChanged: (v) => setState(() => _isSavings = v),
            contentPadding: EdgeInsets.zero,
          ),
          const SizedBox(height: 16),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () async {
                final name = _nameCtrl.text.trim();
                if (name.isEmpty) return;
                final balance = double.tryParse(_balanceCtrl.text.trim().replaceAll(',', '')) ?? 0;
                final notes = _notesCtrl.text.trim().isEmpty ? null : _notesCtrl.text.trim();
                await widget.onAdd(name, balance, notes, _isSavings);
              },
              child: const LocalizedText('ADD ACCOUNT'),
            ),
          ),
        ],
      ),
    );
  }
}

// ── Edit Account Sheet ────────────────────────────────────────────────────────

class _EditAccountSheet extends StatefulWidget {
  final BankAccount account;
  final Future<void> Function(String name, String? notes, bool isSavings) onSave;
  const _EditAccountSheet({required this.account, required this.onSave});

  @override
  State<_EditAccountSheet> createState() => _EditAccountSheetState();
}

class _EditAccountSheetState extends State<_EditAccountSheet> {
  late final TextEditingController _nameCtrl;
  late final TextEditingController _notesCtrl;
  late bool _isSavings;

  @override
  void initState() {
    super.initState();
    _nameCtrl = TextEditingController(text: widget.account.name);
    _notesCtrl = TextEditingController(text: widget.account.notes ?? '');
    _isSavings = widget.account.isSavingsAccount;
  }

  @override
  void dispose() {
    _nameCtrl.dispose();
    _notesCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context).textTheme;
    return Padding(
      padding: EdgeInsets.only(left: 16, right: 16, top: 16, bottom: MediaQuery.of(context).viewInsets.bottom + 16),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          LocalizedText('EDIT ACCOUNT', style: t.headlineMedium),
          const SizedBox(height: 16),
          TextField(controller: _nameCtrl, decoration: const InputDecoration(labelText: 'ACCOUNT NAME')),
          const SizedBox(height: 8),
          TextField(controller: _notesCtrl, decoration: const InputDecoration(labelText: 'NOTES (optional)')),
          const SizedBox(height: 8),
          SwitchListTile(
            title: const Text('SAVINGS ACCOUNT'),
            subtitle: Text('Marks this as a savings destination.', style: t.bodySmall?.copyWith(color: AppColors.muted)),
            value: _isSavings,
            onChanged: (v) => setState(() => _isSavings = v),
            contentPadding: EdgeInsets.zero,
          ),
          const SizedBox(height: 16),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () async {
                final name = _nameCtrl.text.trim();
                if (name.isEmpty) return;
                final notes = _notesCtrl.text.trim().isEmpty ? null : _notesCtrl.text.trim();
                await widget.onSave(name, notes, _isSavings);
              },
              child: const LocalizedText('SAVE CHANGES'),
            ),
          ),
        ],
      ),
    );
  }
}
