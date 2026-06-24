import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';
import 'package:cashthefuckout/core/database/app_database.dart';
import 'package:cashthefuckout/core/theme/app_colors.dart';
import 'package:cashthefuckout/core/utils/currency_formatter.dart';
import 'package:cashthefuckout/core/utils/brutalist_toast.dart';
import 'package:cashthefuckout/core/utils/localized_text.dart';
import 'package:cashthefuckout/core/widgets/brutalist_card.dart';
import 'package:cashthefuckout/core/widgets/brutalist_empty_state.dart';
import 'package:cashthefuckout/features/investments/data/repositories/investment_repository.dart';
import 'package:cashthefuckout/features/investments/presentation/providers/investments_provider.dart';

class InvestmentsScreen extends ConsumerWidget {
  const InvestmentsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final investments = ref.watch(investmentsProvider);
    final t = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(title: const LocalizedText('INVESTMENTS')),
      body: investments.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => Center(child: Text('Error: $e')),
        data: (list) {
          Widget investBody;
          if (list.isEmpty) {
            investBody = CustomScrollView(
              physics: const AlwaysScrollableScrollPhysics(),
              slivers: [SliverFillRemaining(hasScrollBody: false, child: BrutalistEmptyState(
                icon: PhosphorIcons.trendUp(PhosphorIconsStyle.bold),
                title: 'NO INVESTMENTS YET.',
                subtitle: 'TAP + TO ADD ONE.',
              ))],
            );
          } else {
          final totalInvested = list.fold<double>(0, (s, i) => s + i.amountInvested);
          final totalProfit = list.fold<double>(0, (s, i) => s + i.profitEarned);
          final totalValue = totalInvested + totalProfit;

          investBody = Column(
            children: [
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(16),
                color: AppColors.dark,
                child: Row(children: [
                  Expanded(
                    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                      Text('TOTAL INVESTED',
                          style: t.labelSmall?.copyWith(
                              color: AppColors.muted, letterSpacing: 1.5, fontSize: 9)),
                      Text(formatPHP(totalInvested),
                          style: t.headlineMedium?.copyWith(fontWeight: FontWeight.w900)),
                    ]),
                  ),
                  Column(crossAxisAlignment: CrossAxisAlignment.end, children: [
                    Text('TOTAL VALUE',
                        style: t.labelSmall?.copyWith(
                            color: AppColors.muted, letterSpacing: 1.5, fontSize: 9)),
                    Text(
                      formatPHP(totalValue),
                      style: t.headlineMedium?.copyWith(
                        fontWeight: FontWeight.w900,
                        color: totalProfit >= 0 ? AppColors.secondary : AppColors.danger,
                      ),
                    ),
                    Text(
                      '${totalProfit >= 0 ? '+' : ''}${formatPHP(totalProfit)} profit',
                      style: t.bodySmall?.copyWith(
                        color: totalProfit >= 0 ? AppColors.secondary : AppColors.danger,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ]),
                ]),
              ),
              Expanded(
                child: ListView.separated(
                  padding: const EdgeInsets.all(16),
                  itemCount: list.length,
                  separatorBuilder: (_, __) => const SizedBox(height: 12),
                  itemBuilder: (context, i) {
                    final inv = list[i];
                    final value = inv.amountInvested + inv.profitEarned;
                    final isProfit = inv.profitEarned >= 0;
                    return BrutalistCard(
                      accentColor: isProfit ? AppColors.secondary : AppColors.danger,
                      padding: const EdgeInsets.all(0),
                      child: Column(children: [
                        Padding(
                          padding: const EdgeInsets.all(14),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Expanded(
                                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                                  Text(inv.name.toUpperCase(),
                                      style: t.titleLarge?.copyWith(fontWeight: FontWeight.w900)),
                                  if (inv.platform != null && inv.platform!.isNotEmpty)
                                    Text(inv.platform!,
                                        style: t.bodySmall?.copyWith(color: AppColors.muted)),
                                  if (inv.notes != null && inv.notes!.isNotEmpty)
                                    Text(inv.notes!,
                                        style: t.bodySmall?.copyWith(color: AppColors.muted)),
                                  Text('STARTED: ${formatDate(inv.startDate)}',
                                      style: t.bodySmall?.copyWith(
                                          color: AppColors.muted, letterSpacing: 0.5)),
                                ]),
                              ),
                              Column(crossAxisAlignment: CrossAxisAlignment.end, children: [
                                Text(formatPHP(value),
                                    style: t.headlineSmall?.copyWith(
                                      fontWeight: FontWeight.w900,
                                      color: isProfit ? AppColors.secondary : AppColors.danger,
                                    )),
                                Text('invested: ${formatPHP(inv.amountInvested)}',
                                    style: t.bodySmall?.copyWith(color: AppColors.muted)),
                                Text(
                                  '${inv.profitEarned >= 0 ? '+' : ''}${formatPHP(inv.profitEarned)}',
                                  style: t.bodySmall?.copyWith(
                                    color: isProfit ? AppColors.secondary : AppColors.danger,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                              ]),
                            ],
                          ),
                        ),
                        Container(
                          decoration: BoxDecoration(
                            border: Border(top: BorderSide(color: AppColors.border, width: 2)),
                          ),
                          child: Row(children: [
                            Expanded(
                              child: TextButton.icon(
                                onPressed: () => _showEditSheet(context, ref, inv),
                                icon: PhosphorIcon(PhosphorIcons.pencilSimple(PhosphorIconsStyle.bold), size: 16),
                                label: const LocalizedText('EDIT'),
                                style: TextButton.styleFrom(
                                  shape: const RoundedRectangleBorder(borderRadius: BorderRadius.zero),
                                ),
                              ),
                            ),
                            Container(width: 2, height: 40, color: AppColors.border),
                            Expanded(
                              child: TextButton.icon(
                                onPressed: () => _confirmDelete(context, ref, inv.id),
                                icon: PhosphorIcon(PhosphorIcons.trash(PhosphorIconsStyle.bold), size: 16),
                                label: const LocalizedText('DELETE'),
                                style: TextButton.styleFrom(
                                  foregroundColor: AppColors.danger,
                                  shape: const RoundedRectangleBorder(borderRadius: BorderRadius.zero),
                                ),
                              ),
                            ),
                          ]),
                        ),
                      ]),
                    );
                  },
                ),
              ),
            ],
          );
          }
          return RefreshIndicator(
            color: AppColors.primary,
            backgroundColor: AppColors.dark,
            strokeWidth: 2.5,
            onRefresh: () async {
              ref.invalidate(investmentsProvider);
              await Future.delayed(const Duration(milliseconds: 300));
              if (context.mounted) showBrutalistToast(context, 'REFRESHED.');
            },
            child: investBody,
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _showAddSheet(context, ref),
        child: PhosphorIcon(PhosphorIcons.plus(PhosphorIconsStyle.bold)),
      ),
    );
  }

  void _showAddSheet(BuildContext context, WidgetRef ref) {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      builder: (ctx) => _InvestmentSheet(
        onSave: (name, platform, amount, profit, notes, startDate) async {
          await ref.read(investmentRepositoryProvider).create(
                name: name,
                platform: platform,
                amountInvested: amount,
                notes: notes,
                startDate: startDate,
              );
          if (ctx.mounted) Navigator.pop(ctx);
        },
      ),
    );
  }

  void _showEditSheet(BuildContext context, WidgetRef ref, Investment inv) {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      builder: (ctx) => _InvestmentSheet(
        initial: inv,
        onSave: (name, platform, amount, profit, notes, startDate) async {
          await ref.read(investmentRepositoryProvider).update(
                id: inv.id,
                name: name,
                platform: platform,
                amountInvested: amount,
                profitEarned: profit,
                notes: notes,
              );
          if (ctx.mounted) Navigator.pop(ctx);
        },
      ),
    );
  }

  Future<void> _confirmDelete(BuildContext context, WidgetRef ref, String id) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (_) => AlertDialog(
        title: const LocalizedText('DELETE INVESTMENT?'),
        content: const LocalizedText('This cannot be undone.'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context, false), child: const LocalizedText('CANCEL')),
          ElevatedButton(
            onPressed: () => Navigator.pop(context, true),
            style: ElevatedButton.styleFrom(backgroundColor: AppColors.danger),
            child: const LocalizedText('DELETE'),
          ),
        ],
      ),
    );
    if (confirmed == true) {
      await ref.read(investmentRepositoryProvider).delete(id);
    }
  }
}

class _InvestmentSheet extends StatefulWidget {
  final Investment? initial;
  final Future<void> Function(
    String name,
    String? platform,
    double amountInvested,
    double profitEarned,
    String? notes,
    DateTime startDate,
  ) onSave;

  const _InvestmentSheet({this.initial, required this.onSave});

  @override
  State<_InvestmentSheet> createState() => _InvestmentSheetState();
}

class _InvestmentSheetState extends State<_InvestmentSheet> {
  late final TextEditingController _nameCtrl;
  late final TextEditingController _platformCtrl;
  late final TextEditingController _amountCtrl;
  late final TextEditingController _profitCtrl;
  late final TextEditingController _notesCtrl;
  late DateTime _startDate;
  bool _saving = false;

  bool get _isEdit => widget.initial != null;

  @override
  void initState() {
    super.initState();
    final inv = widget.initial;
    _nameCtrl = TextEditingController(text: inv?.name ?? '');
    _platformCtrl = TextEditingController(text: inv?.platform ?? '');
    _amountCtrl = TextEditingController(
        text: inv != null ? toAmountStr(inv.amountInvested) : '');
    _profitCtrl = TextEditingController(
        text: inv != null ? toAmountStr(inv.profitEarned) : '0');
    _notesCtrl = TextEditingController(text: inv?.notes ?? '');
    _startDate = inv != null
        ? DateTime.tryParse(inv.startDate) ?? DateTime.now()
        : DateTime.now();
  }

  @override
  void dispose() {
    _nameCtrl.dispose();
    _platformCtrl.dispose();
    _amountCtrl.dispose();
    _profitCtrl.dispose();
    _notesCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context).textTheme;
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
            LocalizedText(_isEdit ? 'EDIT INVESTMENT' : 'ADD INVESTMENT',
                style: t.headlineMedium),
            const SizedBox(height: 16),
            TextField(controller: _nameCtrl,
                decoration: const InputDecoration(labelText: 'INVESTMENT NAME')),
            const SizedBox(height: 8),
            TextField(controller: _platformCtrl,
                decoration: const InputDecoration(labelText: 'PLATFORM (e.g. GCash, CIMB) — optional')),
            const SizedBox(height: 8),
            TextField(
              controller: _amountCtrl,
              keyboardType: const TextInputType.numberWithOptions(decimal: true),
              decoration: const InputDecoration(labelText: 'AMOUNT INVESTED (₱)', prefixText: '₱ '),
            ),
            const SizedBox(height: 8),
            TextField(
              controller: _profitCtrl,
              keyboardType: const TextInputType.numberWithOptions(decimal: true, signed: true),
              decoration: const InputDecoration(
                labelText: 'PROFIT / LOSS (₱)',
                prefixText: '₱ ',
                helperText: 'Negative for losses',
              ),
            ),
            const SizedBox(height: 8),
            TextField(controller: _notesCtrl,
                decoration: const InputDecoration(labelText: 'NOTES (optional)')),
            const SizedBox(height: 8),
            OutlinedButton.icon(
              onPressed: () async {
                final picked = await showDatePicker(
                  context: context,
                  initialDate: _startDate,
                  firstDate: DateTime(2015),
                  lastDate: DateTime.now(),
                );
                if (picked != null) setState(() => _startDate = picked);
              },
              icon: PhosphorIcon(PhosphorIcons.calendarBlank(PhosphorIconsStyle.bold), size: 16),
              label: Text('START DATE: ${_startDate.toIso8601String().substring(0, 10)}'),
            ),
            const SizedBox(height: 16),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: _saving
                    ? null
                    : () async {
                        final name = _nameCtrl.text.trim();
                        if (name.isEmpty) return;
                        final amount = double.tryParse(_amountCtrl.text) ?? 0;
                        if (amount <= 0) return;
                        final profit = double.tryParse(_profitCtrl.text) ?? 0;
                        setState(() => _saving = true);
                        await widget.onSave(
                          name,
                          _platformCtrl.text.trim().isEmpty ? null : _platformCtrl.text.trim(),
                          amount,
                          profit,
                          _notesCtrl.text.trim().isEmpty ? null : _notesCtrl.text.trim(),
                          _startDate,
                        );
                      },
                child: LocalizedText(_saving ? 'SAVING...' : (_isEdit ? 'SAVE CHANGES' : 'ADD INVESTMENT')),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
