import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';
import 'package:cashthefuckout/core/database/app_database.dart';
import 'package:cashthefuckout/core/theme/app_colors.dart';
import 'package:cashthefuckout/core/utils/currency_formatter.dart';
import 'package:cashthefuckout/core/widgets/brutalist_card.dart';
import 'package:cashthefuckout/features/accounts/presentation/providers/accounts_provider.dart';
import 'package:cashthefuckout/features/categories/presentation/providers/categories_provider.dart';
import 'package:cashthefuckout/features/expenses/presentation/providers/expenses_provider.dart';
import 'package:cashthefuckout/features/funding_periods/presentation/providers/funding_periods_provider.dart';
import 'package:cashthefuckout/features/onboarding/domain/entities/user_settings.dart';
import 'package:cashthefuckout/features/onboarding/presentation/providers/settings_provider.dart';
import 'package:cashthefuckout/features/roast_engine/domain/entities/roast_context.dart';
import 'package:cashthefuckout/features/roast_engine/presentation/providers/roast_provider.dart';
import 'package:cashthefuckout/features/tags/presentation/providers/tags_provider.dart';
import 'package:cashthefuckout/core/utils/localized_text.dart';

class AddExpenseScreen extends ConsumerStatefulWidget {
  const AddExpenseScreen({super.key});
  @override ConsumerState<AddExpenseScreen> createState() => _State();
}

class _State extends ConsumerState<AddExpenseScreen> {
  final _amountCtrl = TextEditingController();
  final _merchantCtrl = TextEditingController();
  final _notesCtrl = TextEditingController();
  String? _selectedCategoryId;
  String? _selectedAccountId;
  String? _selectedSavingsAccountId;
  DateTime _expenseDate = DateTime.now();
  final Set<String> _selectedTagIds = {};
  ExpenseType _expenseType = ExpenseType.oneTime;
  bool _saving = false;
  bool _wasOverBudget = false;
  final _customCategoryCtrl = TextEditingController();

  @override
  void dispose() {
    _amountCtrl.dispose();
    _merchantCtrl.dispose();
    _notesCtrl.dispose();
    _customCategoryCtrl.dispose();
    super.dispose();
  }

  bool _isSavingsCategory(List<SpendingCategory> categories) {
    if (_selectedCategoryId == null || _selectedCategoryId == '__others__') return false;
    final cat = categories.where((c) => c.id == _selectedCategoryId).firstOrNull;
    return cat?.name.toLowerCase().contains('saving') ?? false;
  }

  String _getCategoryName(List<SpendingCategory> categories) {
    if (_selectedCategoryId == '__others__') return _customCategoryCtrl.text.trim();
    try {
      return categories.firstWhere((c) => c.id == _selectedCategoryId!).name;
    } catch (_) {
      return '';
    }
  }

  Future<void> _submit() async {
    final amount = double.tryParse(_amountCtrl.text.replaceAll(',', ''));
    if (amount == null || amount <= 0) return;
    if (_selectedCategoryId == null || _selectedAccountId == null) return;
    if (_selectedCategoryId == '__others__' && _customCategoryCtrl.text.trim().isEmpty) return;

    final categories = ref.read(categoriesProvider).valueOrNull ?? [];
    final categoryName = _getCategoryName(categories);
    final settings = ref.read(settingsProvider).valueOrNull;

    // Auto-assign active funding period silently
    final activePeriod = await ref.read(activeFundingPeriodProvider.future);
    final activePeriodId = activePeriod?.id;

    // Insufficient balance warning
    if (mounted) {
      final effBalance = await ref.read(effectiveBalanceProvider(_selectedAccountId!).future);
      if (amount > effBalance && mounted) {
        final proceed = await _showInsufficientFundsDialog(context, effBalance, amount);
        if (!mounted || proceed != true) return;
      }
    }

    // Validate against spending plan if active period exists
    final validation = await ref.read(expenseRepositoryProvider).validateExpense(
      amount: amount,
      categoryId: _selectedCategoryId!,
      fundingPeriodId: activePeriodId,
    );

    if (validation.exceedsBudget && mounted) {
      final overspendCtx = RoastContext(
        userName: settings?.userName,
        language: settings?.roastLanguage ?? RoastLanguage.english,
        intensity: settings?.roastIntensity ?? RoastIntensity.judgmental,
        amount: amount,
        categoryName: categoryName,
      );
      final pleaRoast = ref.read(roastGeneratorProvider).forOverspend(overspendCtx);
      final proceed = await _showPleaDeal(context, validation.message, pleaRoast);
      if (!mounted || proceed != true) return;
      _wasOverBudget = true;
    }

    if (!mounted) return;
    setState(() => _saving = true);

    try {
      if (_selectedCategoryId == '__others__') {
        _selectedCategoryId = await ref.read(categoryRepositoryProvider).create(
          name: _customCategoryCtrl.text.trim(),
          isCustom: true,
        );
      }

      final merchant = _merchantCtrl.text.trim().isEmpty ? null : _merchantCtrl.text.trim();
      final isSavings = _isSavingsCategory(categories);

      await ref.read(expenseRepositoryProvider).record(
        amount: amount,
        categoryId: _selectedCategoryId!,
        accountId: _selectedAccountId!,
        fundingPeriodId: activePeriodId,
        expenseDate: _expenseDate,
        merchant: merchant,
        notes: _notesCtrl.text.trim().isEmpty ? null : _notesCtrl.text.trim(),
        expenseType: _expenseType,
        tagIds: _selectedTagIds.toList(),
        savingsTargetAccountId: isSavings ? _selectedSavingsAccountId : null,
      );

      if (!mounted) return;

      final generator = ref.read(roastGeneratorProvider);
      int merchantRepeatCount = 0;
      if (merchant != null) {
        merchantRepeatCount = await ref.read(expenseRepositoryProvider)
            .countMerchantInPeriod(merchant, activePeriodId);
      }

      final roastCtx = RoastContext(
        userName: settings?.userName,
        language: settings?.roastLanguage ?? RoastLanguage.english,
        intensity: settings?.roastIntensity ?? RoastIntensity.judgmental,
        amount: amount,
        categoryName: categoryName,
        merchant: merchant,
        repeatCount: merchantRepeatCount,
      );

      final largePurchaseThreshold = settings?.largePurchaseThreshold ?? 1500.0;
      final showRoasts = settings?.showRoasts ?? true;
      final guiltTripMode = settings?.guiltTripMode ?? false;

      final String roastMessage;
      if (merchant != null && merchantRepeatCount >= 2) {
        roastMessage = generator.forMerchantRepeat(roastCtx);
      } else if (_wasOverBudget) {
        roastMessage = generator.forOverspend(roastCtx);
      } else if (amount >= largePurchaseThreshold) {
        roastMessage = generator.forLargePurchase(roastCtx);
      } else {
        roastMessage = generator.forExpense(roastCtx);
      }

      if (guiltTripMode && mounted) {
        final guiltText = generator.forGuiltTrip(roastCtx);
        await _showGuiltTripOverlay(context, guiltText, amount);
      }

      if (mounted) {
        if (showRoasts) {
          await _showRoastOverlay(context, roastMessage, amount);
        } else {
          context.go('/expenses/history');
        }
      }
    } catch (e) {
      if (mounted) {
        setState(() { _saving = false; _wasOverBudget = false; });
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Error: $e')));
      }
    }
  }

  Future<bool?> _showInsufficientFundsDialog(BuildContext ctx, double balance, double amount) {
    return showDialog<bool>(
      context: ctx,
      builder: (dialogCtx) {
        final t = Theme.of(dialogCtx).textTheme;
        return Dialog(
          shape: const RoundedRectangleBorder(borderRadius: BorderRadius.zero),
          backgroundColor: AppColors.dark,
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('BROKE ALERT.', style: t.headlineMedium?.copyWith(color: AppColors.danger, fontWeight: FontWeight.w900, letterSpacing: 2)),
                const SizedBox(height: 8),
                Container(height: 2, color: AppColors.danger),
                const SizedBox(height: 16),
                Text(
                  'Your effective balance is ${formatPHP(balance)} but you\'re spending ${formatPHP(amount)}.',
                  style: t.bodyMedium?.copyWith(color: Colors.white70),
                ),
                const SizedBox(height: 8),
                Text('Going negative. You sure about this?',
                  style: t.bodyLarge?.copyWith(color: Colors.white, fontWeight: FontWeight.w700)),
                const SizedBox(height: 24),
                Row(children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () => Navigator.pop(dialogCtx, false),
                      style: OutlinedButton.styleFrom(
                        foregroundColor: Colors.white,
                        side: const BorderSide(color: Colors.white38, width: 2),
                        shape: const RoundedRectangleBorder(borderRadius: BorderRadius.zero),
                      ),
                      child: const Text('NEVERMIND'),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: ElevatedButton(
                      onPressed: () => Navigator.pop(dialogCtx, true),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.danger,
                        foregroundColor: Colors.white,
                        shape: const RoundedRectangleBorder(borderRadius: BorderRadius.zero),
                      ),
                      child: const Text('YOLO'),
                    ),
                  ),
                ]),
              ],
            ),
          ),
        );
      },
    );
  }

  Future<bool?> _showPleaDeal(BuildContext ctx, String message, String roastText) {
    return showDialog<bool>(
      context: ctx,
      builder: (dialogCtx) {
        final t = Theme.of(dialogCtx).textTheme;
        return Dialog(
          shape: const RoundedRectangleBorder(borderRadius: BorderRadius.zero),
          backgroundColor: AppColors.dark,
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                LocalizedText(
                  'PLEA REJECTED.',
                  style: t.headlineMedium?.copyWith(
                    color: AppColors.primary,
                    fontWeight: FontWeight.w900,
                    letterSpacing: 2,
                  ),
                ),
                const SizedBox(height: 4),
                Container(height: 2, color: AppColors.primary),
                const SizedBox(height: 16),
                Text(message, style: t.bodyMedium?.copyWith(color: Colors.white54)),
                const SizedBox(height: 16),
                Text(roastText, style: t.bodyLarge?.copyWith(color: Colors.white, fontWeight: FontWeight.w700, height: 1.5)),
                const SizedBox(height: 24),
                Row(children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () => Navigator.pop(dialogCtx, false),
                      style: OutlinedButton.styleFrom(
                        foregroundColor: Colors.white,
                        side: const BorderSide(color: Colors.white38, width: 2),
                        shape: const RoundedRectangleBorder(borderRadius: BorderRadius.zero),
                      ),
                      child: const LocalizedText('BAIL OUT'),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: ElevatedButton(
                      onPressed: () => Navigator.pop(dialogCtx, true),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.danger,
                        foregroundColor: Colors.white,
                        shape: const RoundedRectangleBorder(borderRadius: BorderRadius.zero),
                      ),
                      child: const LocalizedText('VILLAIN ARC'),
                    ),
                  ),
                ]),
              ],
            ),
          ),
        );
      },
    );
  }

  Future<void> _showGuiltTripOverlay(BuildContext ctx, String message, double amount) async {
    await showDialog<void>(
      context: ctx,
      barrierDismissible: false,
      builder: (dialogCtx) {
        final t = Theme.of(dialogCtx).textTheme;
        return Dialog.fullscreen(
          child: Container(
            color: AppColors.dark,
            padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 48),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                LocalizedText('YOUR CONSCIENCE IS TALKING.', textAlign: TextAlign.center,
                  style: t.displaySmall?.copyWith(color: AppColors.secondary, fontWeight: FontWeight.w900, letterSpacing: 3)),
                const SizedBox(height: 8),
                Text(formatPHP(amount), style: t.displayLarge?.copyWith(color: AppColors.primary, fontWeight: FontWeight.w900)),
                const SizedBox(height: 32),
                Container(height: 2, color: AppColors.secondary),
                const SizedBox(height: 24),
                Text(message, textAlign: TextAlign.center,
                  style: t.bodyLarge?.copyWith(color: Colors.white, height: 1.6, letterSpacing: 0.5)),
                const SizedBox(height: 56),
                GestureDetector(
                  onTap: () => Navigator.pop(dialogCtx),
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 48, vertical: 16),
                    color: AppColors.secondary,
                    child: LocalizedText('I KNOW.',
                      style: t.titleLarge?.copyWith(color: AppColors.dark, fontWeight: FontWeight.w900, letterSpacing: 4)),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Future<void> _showRoastOverlay(BuildContext ctx, String roast, double amount) async {
    await showDialog<void>(
      context: ctx,
      barrierDismissible: false,
      builder: (dialogCtx) {
        final t = Theme.of(dialogCtx).textTheme;
        return Dialog.fullscreen(
          child: Container(
            color: AppColors.dark,
            padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 48),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                LocalizedText('CRIME RECORDED.',
                  style: t.displaySmall?.copyWith(color: AppColors.primary, fontWeight: FontWeight.w900, letterSpacing: 4)),
                const SizedBox(height: 8),
                Text(formatPHP(amount), style: t.displayLarge?.copyWith(color: AppColors.secondary, fontWeight: FontWeight.w900)),
                const SizedBox(height: 32),
                Container(height: 2, color: AppColors.primary),
                const SizedBox(height: 24),
                Text(roast, textAlign: TextAlign.center,
                  style: t.bodyLarge?.copyWith(color: Colors.white, height: 1.6, letterSpacing: 0.5)),
                const SizedBox(height: 56),
                GestureDetector(
                  onTap: () => Navigator.pop(dialogCtx),
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 48, vertical: 16),
                    color: AppColors.secondary,
                    child: LocalizedText('NOTED.',
                      style: t.titleLarge?.copyWith(color: AppColors.dark, fontWeight: FontWeight.w900, letterSpacing: 4)),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
    if (ctx.mounted) ctx.go('/expenses/history');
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
    final tags = ref.watch(tagsProvider);
    final t = Theme.of(context).textTheme;

    final isDark = Theme.of(context).brightness == Brightness.dark;

    final allAccounts = accounts.valueOrNull ?? [];
    final categoryList = categories.valueOrNull ?? [];
    final isSavings = _isSavingsCategory(categoryList);
    final savingsAccounts = allAccounts.where((a) => a.isSavingsAccount && !a.isArchived).toList();
    final spendingAccounts = allAccounts.where((a) => !a.isArchived && !a.isSavingsAccount).toList();
    final activePeriod = ref.watch(activeFundingPeriodProvider);

    return Scaffold(
      appBar: AppBar(title: const LocalizedText('ADD EXPENSE')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [

          // ── Amount ──────────────────────────────────────────────────────────
          BrutalistCard(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            child: Row(crossAxisAlignment: CrossAxisAlignment.center, children: [
              Text('₱', style: t.headlineLarge?.copyWith(color: AppColors.secondary, fontWeight: FontWeight.w900)),
              const SizedBox(width: 8),
              Expanded(
                child: TextField(
                  controller: _amountCtrl,
                  keyboardType: const TextInputType.numberWithOptions(decimal: true),
                  style: TextStyle(color: isDark ? Colors.white : AppColors.dark, fontSize: 40, fontWeight: FontWeight.w900, letterSpacing: -1),
                  decoration: InputDecoration(
                    hintText: '0',
                    hintStyle: TextStyle(color: isDark ? Colors.white24 : Colors.black26, fontSize: 40, fontWeight: FontWeight.w900),
                    border: InputBorder.none,
                    enabledBorder: InputBorder.none,
                    focusedBorder: InputBorder.none,
                    isDense: true,
                    contentPadding: EdgeInsets.zero,
                  ),
                ),
              ),
            ]),
          ),
          const SizedBox(height: 16),

          // ── Merchant ─────────────────────────────────────────────────────────
          LocalizedText('WHERE? (OPTIONAL)', style: t.labelLarge?.copyWith(letterSpacing: 1.5, color: AppColors.muted)),
          const SizedBox(height: 6),
          TextField(
            controller: _merchantCtrl,
            style: t.bodyLarge?.copyWith(color: isDark ? Colors.white : AppColors.dark),
            decoration: const InputDecoration(
              hintText: 'Grab, Shopee, 7-Eleven...',
              border: OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 12),

          // ── Category ─────────────────────────────────────────────────────────
          LocalizedText('CATEGORY', style: t.labelLarge?.copyWith(letterSpacing: 1.5, color: AppColors.muted)),
          const SizedBox(height: 6),
          categories.when(
            loading: () => const CircularProgressIndicator(),
            error: (e, _) => Text('$e'),
            data: (list) => Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                DropdownButtonFormField<String>(
                  value: _selectedCategoryId,
                  hint: const Text('Select category'),
                  decoration: const InputDecoration(border: OutlineInputBorder()),
                  dropdownColor: Colors.white,
                  style: t.bodyLarge?.copyWith(color: isDark ? Colors.white : AppColors.dark),
                  items: [
                    ...list.map((c) => DropdownMenuItem(
                      value: c.id,
                      child: Text(c.name, style: const TextStyle(color: AppColors.dark)),
                    )),
                    const DropdownMenuItem(
                      value: '__others__',
                      child: Text('OTHERS / CUSTOM', style: TextStyle(color: AppColors.dark)),
                    ),
                  ],
                  onChanged: (v) => setState(() {
                    _selectedCategoryId = v;
                    _selectedSavingsAccountId = null;
                  }),
                ),
                if (_selectedCategoryId == '__others__') ...[
                  const SizedBox(height: 8),
                  TextField(
                    controller: _customCategoryCtrl,
                    decoration: const InputDecoration(
                      labelText: 'NAME YOUR CRIME',
                      hintText: 'e.g. Late Night Siomai',
                      border: OutlineInputBorder(),
                    ),
                  ),
                ],
                // ── Savings destination ────────────────────────────────────────
                if (isSavings) ...[
                  const SizedBox(height: 12),
                  Text('WHERE DOES THIS GO?', style: t.labelLarge?.copyWith(letterSpacing: 1.5, color: AppColors.accent)),
                  const SizedBox(height: 6),
                  savingsAccounts.isEmpty
                      ? Container(
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(border: Border.all(color: AppColors.border, width: 1)),
                          child: Text('No savings accounts yet — add one in Bank Accounts.',
                            style: t.bodySmall?.copyWith(color: AppColors.muted)),
                        )
                      : DropdownButtonFormField<String>(
                          value: _selectedSavingsAccountId,
                          hint: const Text('Select savings account'),
                          decoration: const InputDecoration(border: OutlineInputBorder()),
                          dropdownColor: Colors.white,
                          style: t.bodyLarge?.copyWith(color: isDark ? Colors.white : AppColors.dark),
                          items: savingsAccounts.map((a) => DropdownMenuItem(
                            value: a.id,
                            child: Text(a.name, style: const TextStyle(color: AppColors.dark)),
                          )).toList(),
                          onChanged: (v) => setState(() => _selectedSavingsAccountId = v),
                        ),
                ],
              ],
            ),
          ),
          const SizedBox(height: 12),

          // ── Account (from which bank) ─────────────────────────────────────────
          LocalizedText('PAID FROM', style: t.labelLarge?.copyWith(letterSpacing: 1.5, color: AppColors.muted)),
          const SizedBox(height: 6),
          spendingAccounts.isEmpty
              ? Text('No bank accounts found.', style: t.bodyMedium?.copyWith(color: AppColors.muted))
              : DropdownButtonFormField<String>(
                  value: _selectedAccountId,
                  hint: const Text('Select account'),
                  decoration: const InputDecoration(border: OutlineInputBorder()),
                  dropdownColor: Colors.white,
                  style: t.bodyLarge?.copyWith(color: isDark ? Colors.white : AppColors.dark),
                  items: spendingAccounts.map((a) => DropdownMenuItem(
                    value: a.id,
                    child: Text(a.name, style: const TextStyle(color: AppColors.dark)),
                  )).toList(),
                  onChanged: (v) => setState(() => _selectedAccountId = v),
                ),
          const SizedBox(height: 12),

          // ── Date ─────────────────────────────────────────────────────────────
          LocalizedText('DATE', style: t.labelLarge?.copyWith(letterSpacing: 1.5, color: AppColors.muted)),
          const SizedBox(height: 6),
          GestureDetector(
            onTap: _pickDate,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
              decoration: BoxDecoration(border: Border.all(color: AppColors.border, width: 2)),
              child: Row(children: [
                PhosphorIcon(PhosphorIcons.calendarBlank(PhosphorIconsStyle.bold), size: 18, color: AppColors.muted),
                const SizedBox(width: 10),
                Text(formatDate(_expenseDate.toIso8601String()), style: t.bodyLarge?.copyWith(fontWeight: FontWeight.w700)),
              ]),
            ),
          ),
          const SizedBox(height: 16),

          // ── Expense Type ──────────────────────────────────────────────────────
          LocalizedText('EXPENSE TYPE', style: t.labelLarge?.copyWith(letterSpacing: 1.5, color: AppColors.muted)),
          const SizedBox(height: 8),
          _BrutalistTypeToggle(
            selected: _expenseType,
            onChanged: (type) => setState(() => _expenseType = type),
          ),
          const SizedBox(height: 16),

          // ── Tags ──────────────────────────────────────────────────────────────
          tags.when(
            loading: () => const SizedBox.shrink(),
            error: (_, __) => const SizedBox.shrink(),
            data: (list) => list.isEmpty ? const SizedBox.shrink() : Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                LocalizedText('TAGS', style: t.labelLarge?.copyWith(letterSpacing: 1.5, color: AppColors.muted)),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 8, runSpacing: 8,
                  children: list.map((tag) {
                    final selected = _selectedTagIds.contains(tag.id);
                    return GestureDetector(
                      onTap: () => setState(() {
                        if (selected) { _selectedTagIds.remove(tag.id); }
                        else { _selectedTagIds.add(tag.id); }
                      }),
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                        decoration: BoxDecoration(
                          color: selected ? AppColors.primary : Colors.transparent,
                          border: Border.all(color: selected ? AppColors.primary : AppColors.border, width: 2),
                        ),
                        child: Text(tag.name.toUpperCase(),
                          style: t.labelLarge?.copyWith(color: selected ? Colors.white : AppColors.muted, letterSpacing: 1)),
                      ),
                    );
                  }).toList(),
                ),
                const SizedBox(height: 16),
              ],
            ),
          ),

          // ── Notes ─────────────────────────────────────────────────────────────
          LocalizedText('NOTES (OPTIONAL)', style: t.labelLarge?.copyWith(letterSpacing: 1.5, color: AppColors.muted)),
          const SizedBox(height: 6),
          TextField(
            controller: _notesCtrl,
            maxLines: 3,
            decoration: const InputDecoration(
              hintText: 'What did you do this time...',
              border: OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 24),

          // ── No active period notice ───────────────────────────────────────────
          if (activePeriod.valueOrNull == null)
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
              margin: const EdgeInsets.only(bottom: 12),
              color: AppColors.warning.withValues(alpha: 0.12),
              child: Row(children: [
                PhosphorIcon(PhosphorIcons.warning(PhosphorIconsStyle.bold), size: 14, color: AppColors.warning),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    'No active budget period — this expense won\'t count toward a budget.',
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(color: AppColors.warning, height: 1.4),
                  ),
                ),
              ]),
            ),

          // ── Submit ────────────────────────────────────────────────────────────
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: _saving ? null : _submit,
              child: LocalizedText(_saving ? 'RECORDING CRIME...' : 'RECORD EXPENSE'),
            ),
          ),
          const SizedBox(height: 24),
        ]),
      ),
    );
  }
}

class _BrutalistTypeToggle extends StatelessWidget {
  final ExpenseType selected;
  final ValueChanged<ExpenseType> onChanged;
  const _BrutalistTypeToggle({required this.selected, required this.onChanged});

  static const _options = [
    (ExpenseType.oneTime, 'ONE-TIME'),
    (ExpenseType.recurring, 'RECURRING'),
    (ExpenseType.installment, 'INSTALLMENT'),
  ];

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context).textTheme;
    return Row(
      children: _options.map((opt) {
        final (type, label) = opt;
        final isSelected = selected == type;
        final isLast = type == ExpenseType.installment;
        return Expanded(
          child: GestureDetector(
            onTap: () => onChanged(type),
            child: Container(
              padding: const EdgeInsets.symmetric(vertical: 12),
              decoration: BoxDecoration(
                color: isSelected ? AppColors.primary : Colors.transparent,
                border: Border(
                  top: BorderSide(color: isSelected ? AppColors.primary : AppColors.border, width: 2),
                  bottom: BorderSide(color: isSelected ? AppColors.primary : AppColors.border, width: 2),
                  left: BorderSide(color: isSelected ? AppColors.primary : AppColors.border, width: 2),
                  right: isLast ? BorderSide(color: isSelected ? AppColors.primary : AppColors.border, width: 2) : BorderSide.none,
                ),
              ),
              child: Text(label, textAlign: TextAlign.center,
                style: t.labelSmall?.copyWith(
                  color: isSelected ? Colors.white : AppColors.muted,
                  fontWeight: FontWeight.w900, letterSpacing: 1,
                )),
            ),
          ),
        );
      }).toList(),
    );
  }
}
