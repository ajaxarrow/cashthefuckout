import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';
import 'package:cashthefuckout/core/database/app_database.dart';
import 'package:cashthefuckout/core/theme/app_colors.dart';
import 'package:cashthefuckout/core/utils/currency_formatter.dart';
import 'package:cashthefuckout/core/utils/localized_text.dart';
import 'package:cashthefuckout/core/widgets/brutalist_empty_state.dart';
import 'package:cashthefuckout/features/categories/presentation/providers/categories_provider.dart';
import 'package:cashthefuckout/features/expenses/presentation/providers/expenses_provider.dart';
import 'package:cashthefuckout/features/onboarding/domain/entities/user_settings.dart';
import 'package:cashthefuckout/features/onboarding/presentation/providers/settings_provider.dart';
import 'package:cashthefuckout/features/roast_engine/domain/entities/roast_context.dart';
import 'package:cashthefuckout/features/roast_engine/domain/usecases/roast_generator.dart';
import 'package:cashthefuckout/features/transfers/presentation/providers/transfers_provider.dart';

// ── Screen ────────────────────────────────────────────────────────────────────

class SpendingHistoryScreen extends StatelessWidget {
  const SpendingHistoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const LocalizedText('FINANCIAL CRIMES'),
        actions: [
          IconButton(
            icon: PhosphorIcon(PhosphorIcons.chartBar(PhosphorIconsStyle.bold), size: 22),
            tooltip: 'Analytics',
            onPressed: () => context.push('/analytics'),
          ),
        ],
      ),
      body: const DailyCrimesContent(),
    );
  }
}

// ── Reusable daily crimes content — embedded in screen AND account detail ─────

class DailyCrimesContent extends ConsumerStatefulWidget {
  final String? accountId;
  const DailyCrimesContent({super.key, this.accountId});

  @override
  ConsumerState<DailyCrimesContent> createState() => _DailyCrimesContentState();
}

class _DailyCrimesContentState extends ConsumerState<DailyCrimesContent> {
  static const _gen = RoastGenerator();
  late DateTime _selectedDate;

  @override
  void initState() {
    super.initState();
    final now = DateTime.now();
    _selectedDate = DateTime(now.year, now.month, now.day);
  }

  bool get _isToday {
    final now = DateTime.now();
    return _selectedDate.year == now.year &&
        _selectedDate.month == now.month &&
        _selectedDate.day == now.day;
  }

  String get _datePrefix => _selectedDate.toIso8601String().substring(0, 10);

  void _prev() => setState(() => _selectedDate = _selectedDate.subtract(const Duration(days: 1)));
  void _next() => setState(() => _selectedDate = _selectedDate.add(const Duration(days: 1)));

  Future<void> _showExpenseEditDialog(BuildContext ctx, Expense expense, String categoryName) async {
    final repo = ref.read(expenseRepositoryProvider);
    await showDialog<void>(
      context: ctx,
      builder: (dialogCtx) {
        final t = Theme.of(dialogCtx).textTheme;
        return Dialog(
          shape: const RoundedRectangleBorder(borderRadius: BorderRadius.zero),
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('EDIT EXPENSE', style: t.headlineMedium?.copyWith(fontWeight: FontWeight.w900, letterSpacing: 2)),
                const SizedBox(height: 4),
                Container(height: 2, color: AppColors.primary),
                const SizedBox(height: 16),
                Text(categoryName.toUpperCase(), style: t.titleMedium?.copyWith(fontWeight: FontWeight.w900, letterSpacing: 1)),
                const SizedBox(height: 4),
                Text(formatPHP(expense.amount), style: t.titleLarge?.copyWith(color: AppColors.primary, fontWeight: FontWeight.w900)),
                if (expense.merchant != null && expense.merchant!.isNotEmpty) ...[
                  const SizedBox(height: 4),
                  Text(expense.merchant!, style: t.bodyMedium?.copyWith(color: AppColors.muted)),
                ],
                const SizedBox(height: 20),
                Container(height: 1, color: AppColors.border),
                const SizedBox(height: 16),
                StatefulBuilder(
                  builder: (sbCtx, setSbState) {
                    final excluded = expense.excludeFromBudget;
                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('BUDGET EXCLUSION', style: t.labelLarge?.copyWith(color: AppColors.muted, letterSpacing: 1.5)),
                        const SizedBox(height: 8),
                        GestureDetector(
                          onTap: () async {
                            await repo.updateExcludeFromBudget(expense.id, !excluded);
                            if (dialogCtx.mounted) Navigator.pop(dialogCtx);
                          },
                          child: Container(
                            padding: const EdgeInsets.all(12),
                            decoration: BoxDecoration(
                              color: excluded ? AppColors.warning.withValues(alpha: 0.12) : Colors.transparent,
                              border: Border.all(
                                color: excluded ? AppColors.warning : AppColors.border,
                                width: 2,
                              ),
                            ),
                            child: Row(
                              children: [
                                PhosphorIcon(
                                  excluded
                                      ? PhosphorIcons.prohibit(PhosphorIconsStyle.bold)
                                      : PhosphorIcons.checkCircle(PhosphorIconsStyle.bold),
                                  size: 18,
                                  color: excluded ? AppColors.warning : AppColors.muted,
                                ),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        excluded ? 'EXCLUDED FROM BUDGET' : 'INCLUDE IN BUDGET',
                                        style: t.labelLarge?.copyWith(
                                          fontWeight: FontWeight.w900,
                                          letterSpacing: 1,
                                          color: excluded ? AppColors.warning : null,
                                        ),
                                      ),
                                      const SizedBox(height: 2),
                                      Text(
                                        excluded
                                            ? 'Tap to count this toward your budget again'
                                            : 'Tap to exclude this from budget calculations',
                                        style: t.bodySmall?.copyWith(color: AppColors.muted),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    );
                  },
                ),
                const SizedBox(height: 20),
                SizedBox(
                  width: double.infinity,
                  child: OutlinedButton(
                    onPressed: () => Navigator.pop(dialogCtx),
                    child: const Text('CLOSE'),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final params = (date: _datePrefix, accountId: widget.accountId);
    final expenses = ref.watch(dailyExpensesByDateProvider(params));
    final allTransfers = ref.watch(transfersProvider);
    final categories = ref.watch(categoriesProvider);
    final settings = ref.watch(settingsProvider);
    final t = Theme.of(context).textTheme;

    final language = settings.valueOrNull?.roastLanguage ?? RoastLanguage.taglish;
    final intensity = settings.valueOrNull?.roastIntensity ?? RoastIntensity.judgmental;
    final userName = settings.valueOrNull?.userName;
    final allowEditExpense = settings.valueOrNull?.allowEditExpense ?? false;

    // Transfers for the selected day, optionally filtered by account
    final transferList = (allTransfers.valueOrNull ?? <Transfer>[])
        .where((tr) =>
            tr.transferType != 'budget' &&
            tr.transferDate.startsWith(_datePrefix) &&
            (widget.accountId == null ||
                tr.fromId == widget.accountId ||
                tr.toId == widget.accountId))
        .toList()
      ..sort((a, b) => b.createdAt.compareTo(a.createdAt));

    final expenseList = expenses.valueOrNull ?? <Expense>[];
    final dayTotal = expenseList.fold<double>(0, (s, e) => s + e.amount);
    final isEmpty = expenseList.isEmpty && transferList.isEmpty;

    return Column(
      children: [
        // ── Date navigator ─────────────────────────────────────────────────
        Container(
          color: AppColors.dark,
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
          child: Row(
            children: [
              IconButton(
                icon: PhosphorIcon(PhosphorIcons.caretLeft(PhosphorIconsStyle.bold), color: Colors.white),
                onPressed: _prev,
              ),
              Expanded(
                child: Column(
                  children: [
                    Text(
                      formatDate(_selectedDate.toIso8601String()).toUpperCase(),
                      style: t.titleMedium?.copyWith(
                        color: Colors.white,
                        fontWeight: FontWeight.w900,
                        letterSpacing: 1,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    if (_isToday)
                      Text(
                        'TODAY',
                        style: t.labelSmall?.copyWith(
                          color: AppColors.accent,
                          fontWeight: FontWeight.w900,
                          letterSpacing: 2,
                        ),
                      ),
                  ],
                ),
              ),
              IconButton(
                icon: PhosphorIcon(
                  PhosphorIcons.caretRight(PhosphorIconsStyle.bold),
                  color: _isToday ? AppColors.muted : Colors.white,
                ),
                onPressed: _isToday ? null : _next,
              ),
            ],
          ),
        ),

        // ── Daily total bar ────────────────────────────────────────────────
        if (!isEmpty)
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
            color: AppColors.background,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  '${expenseList.length} CRIME${expenseList.length == 1 ? '' : 'S'}',
                  style: t.labelMedium?.copyWith(color: AppColors.muted, letterSpacing: 1),
                ),
                Text(
                  formatPHP(dayTotal),
                  style: t.titleMedium?.copyWith(color: AppColors.primary, fontWeight: FontWeight.w900),
                ),
              ],
            ),
          ),

        // ── List ──────────────────────────────────────────────────────────
        Expanded(
          child: expenses.isLoading
              ? const Center(child: CircularProgressIndicator())
              : isEmpty
                  ? CustomScrollView(
                      physics: const AlwaysScrollableScrollPhysics(),
                      slivers: [
                        SliverFillRemaining(
                          hasScrollBody: false,
                          child: BrutalistEmptyState(
                            icon: PhosphorIcons.smiley(PhosphorIconsStyle.bold),
                            title: _isToday ? 'CLEAN DAY SO FAR.' : 'NOTHING ON THIS DAY.',
                            subtitle: _isToday
                                ? 'No crimes committed today. Stay strong.'
                                : 'No expenses or transfers recorded.',
                          ),
                        ),
                      ],
                    )
                  : ListView(
                      padding: const EdgeInsets.only(bottom: 32),
                      children: [
                        // Transfers first (deposits/withdrawals) then expenses
                        ...transferList.map((tr) => _TransferItem(transfer: tr)),
                        ...expenseList.map((expense) {
                          final catName = categories.valueOrNull
                                  ?.where((c) => c.id == expense.categoryId)
                                  .firstOrNull
                                  ?.name ??
                              'Unknown';
                          final roast = _gen.forExpenseStable(
                            RoastContext(
                              userName: userName,
                              language: language,
                              intensity: intensity,
                              amount: expense.amount,
                              categoryName: catName,
                            ),
                            expense.id,
                          );
                          return _ExpenseItem(
                            expense: expense,
                            categoryName: catName,
                            roast: roast,
                            allowEditExpense: allowEditExpense,
                            onLongPress: allowEditExpense
                                ? () => _showExpenseEditDialog(context, expense, catName)
                                : null,
                          );
                        }),
                      ],
                    ),
        ),
      ],
    );
  }
}

// ── Item widgets ──────────────────────────────────────────────────────────────

class _ExpenseItem extends StatelessWidget {
  final Expense expense;
  final String categoryName;
  final String roast;
  final bool allowEditExpense;
  final VoidCallback? onLongPress;

  const _ExpenseItem({
    required this.expense,
    required this.categoryName,
    required this.roast,
    required this.allowEditExpense,
    this.onLongPress,
  });

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context).textTheme;
    final excluded = expense.excludeFromBudget;
    return GestureDetector(
      onLongPress: onLongPress,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        decoration: BoxDecoration(
          color: excluded ? AppColors.warning.withValues(alpha: 0.06) : null,
          border: Border(bottom: BorderSide(color: AppColors.border, width: 1)),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.only(top: 5, right: 12),
              child: Container(
                width: 8, height: 8,
                decoration: BoxDecoration(
                  color: excluded ? AppColors.warning : AppColors.primary,
                  shape: BoxShape.circle,
                ),
              ),
            ),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Row(
                          children: [
                            Flexible(
                              child: Text(
                                categoryName.toUpperCase(),
                                style: t.bodyLarge?.copyWith(fontWeight: FontWeight.w900, letterSpacing: 0.5),
                              ),
                            ),
                            if (excluded) ...[
                              const SizedBox(width: 6),
                              Container(
                                padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 2),
                                color: AppColors.warning,
                                child: Text(
                                  'EXCL',
                                  style: t.labelSmall?.copyWith(
                                    color: AppColors.dark,
                                    fontWeight: FontWeight.w900,
                                    fontSize: 8,
                                    letterSpacing: 0.5,
                                  ),
                                ),
                              ),
                            ],
                          ],
                        ),
                      ),
                      Text(
                        formatPHP(expense.amount),
                        style: t.bodyLarge?.copyWith(
                          color: excluded ? AppColors.muted : AppColors.primary,
                          fontWeight: FontWeight.w900,
                          decoration: excluded ? TextDecoration.lineThrough : null,
                        ),
                      ),
                    ],
                  ),
                  if (expense.merchant != null && expense.merchant!.isNotEmpty) ...[
                    const SizedBox(height: 2),
                    Text(expense.merchant!, style: t.bodyMedium?.copyWith(color: AppColors.muted, letterSpacing: 0.3)),
                  ],
                  if (formatTimeOnly(expense.createdAt).isNotEmpty) ...[
                    const SizedBox(height: 2),
                    Text(formatTimeOnly(expense.createdAt), style: t.bodySmall?.copyWith(color: AppColors.muted, letterSpacing: 0.5)),
                  ],
                  const SizedBox(height: 4),
                  Text(roast, style: t.bodySmall?.copyWith(color: AppColors.muted, fontStyle: FontStyle.italic, height: 1.4)),
                  if (allowEditExpense && !excluded) ...[
                    const SizedBox(height: 4),
                    Text('HOLD TO EDIT', style: t.bodySmall?.copyWith(color: AppColors.muted.withValues(alpha: 0.5), fontSize: 9, letterSpacing: 1)),
                  ],
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _TransferItem extends StatelessWidget {
  final Transfer transfer;
  const _TransferItem({required this.transfer});

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context).textTheme;
    final isDeposit = transfer.transferType == 'deposit';
    final color = isDeposit ? AppColors.success : AppColors.accent;
    final label = switch (transfer.transferType) {
      'deposit' => 'DEPOSIT',
      'withdrawal' => 'WITHDRAWAL',
      _ => 'TRANSFER',
    };

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        border: Border(bottom: BorderSide(color: AppColors.border, width: 1)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.only(top: 2, right: 12),
            child: PhosphorIcon(
              isDeposit
                  ? PhosphorIcons.arrowDown(PhosphorIconsStyle.bold)
                  : PhosphorIcons.arrowsLeftRight(PhosphorIconsStyle.bold),
              size: 14,
              color: color,
            ),
          ),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(label, style: t.bodyLarge?.copyWith(fontWeight: FontWeight.w900, color: color, letterSpacing: 0.5)),
                    Text(formatPHP(transfer.amount), style: t.bodyLarge?.copyWith(color: color, fontWeight: FontWeight.w900)),
                  ],
                ),
                if (!isDeposit)
                  Text('${transfer.fromName} → ${transfer.toName}', style: t.bodySmall?.copyWith(color: AppColors.muted))
                else
                  Text('→ ${transfer.toName}', style: t.bodySmall?.copyWith(color: AppColors.muted)),
                Text(formatTimeOnly(transfer.createdAt), style: t.bodySmall?.copyWith(color: AppColors.muted, letterSpacing: 0.5)),
                if (transfer.notes != null && transfer.notes!.isNotEmpty && transfer.notes != 'Deposit')
                  Text(transfer.notes!, style: t.bodySmall?.copyWith(color: AppColors.muted, fontStyle: FontStyle.italic)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
