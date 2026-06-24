import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';
import 'package:cashthefuckout/core/database/app_database.dart';
import 'package:cashthefuckout/core/theme/app_colors.dart';
import 'package:cashthefuckout/core/utils/currency_formatter.dart';
import 'package:cashthefuckout/core/utils/localized_text.dart';
import 'package:cashthefuckout/core/utils/brutalist_toast.dart';
import 'package:cashthefuckout/core/widgets/brutalist_empty_state.dart';
import 'package:cashthefuckout/features/categories/presentation/providers/categories_provider.dart';
import 'package:cashthefuckout/features/expenses/presentation/providers/expenses_provider.dart';
import 'package:cashthefuckout/features/onboarding/domain/entities/user_settings.dart';
import 'package:cashthefuckout/features/onboarding/presentation/providers/settings_provider.dart';
import 'package:cashthefuckout/features/roast_engine/domain/entities/roast_context.dart';
import 'package:cashthefuckout/features/roast_engine/domain/usecases/roast_generator.dart';

class DailyExpensesScreen extends ConsumerStatefulWidget {
  const DailyExpensesScreen({super.key});

  @override
  ConsumerState<DailyExpensesScreen> createState() => _DailyExpensesScreenState();
}

class _DailyExpensesScreenState extends ConsumerState<DailyExpensesScreen> {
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

  List<Expense> _filterByDate(List<Expense> all) => all.where((e) {
        final local = DateTime.parse(e.expenseDate).toLocal();
        return local.year == _selectedDate.year &&
            local.month == _selectedDate.month &&
            local.day == _selectedDate.day;
      }).toList();

  void _prev() => setState(() => _selectedDate = _selectedDate.subtract(const Duration(days: 1)));
  void _next() => setState(() => _selectedDate = _selectedDate.add(const Duration(days: 1)));

  @override
  Widget build(BuildContext context) {
    final allExpenses = ref.watch(allExpensesProvider);
    final categories = ref.watch(categoriesProvider);
    final settings = ref.watch(settingsProvider);
    final t = Theme.of(context).textTheme;

    final language = settings.valueOrNull?.roastLanguage ?? RoastLanguage.taglish;
    final intensity = settings.valueOrNull?.roastIntensity ?? RoastIntensity.judgmental;
    final userName = settings.valueOrNull?.userName;

    return Scaffold(
      appBar: AppBar(title: const LocalizedText('DAILY CRIMES')),
      body: Column(
        children: [
          // ── Date navigator ───────────────────────────────────────────────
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

          // ── Expense list ─────────────────────────────────────────────────
          Expanded(
            child: RefreshIndicator(
              color: AppColors.primary,
              backgroundColor: AppColors.dark,
              strokeWidth: 2.5,
              onRefresh: () async {
                ref.invalidate(allExpensesProvider);
                await Future.delayed(const Duration(milliseconds: 300));
                if (context.mounted) showBrutalistToast(context, 'REFRESHED.');
              },
              child: allExpenses.when(
                loading: () => const Center(child: CircularProgressIndicator()),
                error: (e, _) => Center(child: Text('Error: $e')),
                data: (all) {
                final dayExpenses = _filterByDate(all);
                final dayTotal = dayExpenses.fold<double>(0, (s, e) => s + e.amount);

                if (dayExpenses.isEmpty) {
                  return CustomScrollView(
                    physics: const AlwaysScrollableScrollPhysics(),
                    slivers: [SliverFillRemaining(hasScrollBody: false, child: BrutalistEmptyState(
                      icon: PhosphorIcons.smiley(PhosphorIconsStyle.bold),
                      title: 'NO CRIMES TODAY.',
                      subtitle: 'Either you behaved or forgot to log.',
                    ))],
                  );
                }

                return Column(
                  children: [
                    // Daily total bar
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                      color: AppColors.background,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            '${dayExpenses.length} CRIME${dayExpenses.length == 1 ? '' : 'S'}',
                            style: t.labelMedium?.copyWith(color: AppColors.muted, letterSpacing: 1),
                          ),
                          Text(
                            formatPHP(dayTotal),
                            style: t.titleMedium?.copyWith(
                              color: AppColors.primary,
                              fontWeight: FontWeight.w900,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Expanded(
                      child: ListView.builder(
                        padding: const EdgeInsets.only(bottom: 32),
                        itemCount: dayExpenses.length,
                        itemBuilder: (ctx, i) {
                          final expense = dayExpenses[i];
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

                          return _DailyExpenseItem(
                            categoryName: catName,
                            amount: expense.amount,
                            merchant: expense.merchant,
                            timeStr: formatTimeOnly(expense.createdAt),
                            roast: roast,
                          );
                        },
                      ),
                    ),
                  ],
                );
              },
            ),
            ),
          ),
        ],
      ),
    );
  }
}

class _DailyExpenseItem extends StatelessWidget {
  final String categoryName;
  final double amount;
  final String? merchant;
  final String timeStr;
  final String roast;

  const _DailyExpenseItem({
    required this.categoryName,
    required this.amount,
    required this.merchant,
    required this.timeStr,
    required this.roast,
  });

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context).textTheme;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        border: Border(bottom: BorderSide(color: AppColors.border, width: 1)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.only(top: 5, right: 12),
            child: Container(
              width: 8,
              height: 8,
              decoration: BoxDecoration(color: AppColors.primary, shape: BoxShape.circle),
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
                      child: Text(
                        categoryName.toUpperCase(),
                        style: t.bodyLarge?.copyWith(fontWeight: FontWeight.w900, letterSpacing: 0.5),
                      ),
                    ),
                    Text(
                      formatPHP(amount),
                      style: t.bodyLarge?.copyWith(color: AppColors.primary, fontWeight: FontWeight.w900),
                    ),
                  ],
                ),
                if (merchant != null && merchant!.isNotEmpty) ...[
                  const SizedBox(height: 2),
                  Text(merchant!, style: t.bodyMedium?.copyWith(color: AppColors.muted, letterSpacing: 0.3)),
                ],
                if (timeStr.isNotEmpty) ...[
                  const SizedBox(height: 2),
                  Text(timeStr, style: t.bodySmall?.copyWith(color: AppColors.muted, letterSpacing: 0.5)),
                ],
                const SizedBox(height: 4),
                Text(
                  roast,
                  style: t.bodySmall?.copyWith(color: AppColors.muted, fontStyle: FontStyle.italic, height: 1.4),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
