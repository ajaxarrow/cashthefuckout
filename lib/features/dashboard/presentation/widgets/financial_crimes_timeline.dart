import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:cashthefuckout/core/theme/app_colors.dart';
import 'package:cashthefuckout/core/utils/currency_formatter.dart';
import 'package:cashthefuckout/features/categories/presentation/providers/categories_provider.dart';
import 'package:cashthefuckout/features/expenses/presentation/providers/expenses_provider.dart';
import 'package:cashthefuckout/features/onboarding/presentation/providers/settings_provider.dart';
import 'package:cashthefuckout/features/roast_engine/domain/entities/roast_context.dart';
import 'package:cashthefuckout/features/roast_engine/domain/usecases/roast_generator.dart';
import 'package:cashthefuckout/features/onboarding/domain/entities/user_settings.dart';

class FinancialCrimesTimeline extends ConsumerWidget {
  final String periodId;
  const FinancialCrimesTimeline({super.key, required this.periodId});

  static const _gen = RoastGenerator();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final expenses = ref.watch(periodExpensesProvider(periodId));
    final settings = ref.watch(settingsProvider);
    final categories = ref.watch(categoriesProvider);
    final t = Theme.of(context).textTheme;

    final userName = settings.valueOrNull?.userName;
    final language = settings.valueOrNull?.roastLanguage ?? RoastLanguage.taglish;
    final intensity = settings.valueOrNull?.roastIntensity ?? RoastIntensity.judgmental;

    return expenses.when(
      loading: () => const SizedBox.shrink(),
      error: (_, __) => const SizedBox.shrink(),
      data: (list) {
        if (list.isEmpty) return const SizedBox.shrink();

        final recent = list.take(20).toList();

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Financial Crimes Timeline', style: t.headlineMedium),
            const SizedBox(height: 8),
            ...recent.map((expense) {
              final catName = categories.valueOrNull
                  ?.where((c) => c.id == expense.categoryId)
                  .firstOrNull
                  ?.name ?? 'Unknown';

              final roast = _gen.forExpense(RoastContext(
                userName: userName,
                language: language,
                intensity: intensity,
                amount: expense.amount,
                categoryName: catName,
              ));

              return _TimelineItem(
                date: expense.expenseDate.substring(0, 10),
                categoryName: catName,
                amount: expense.amount,
                roast: roast,
              );
            }),
          ],
        );
      },
    );
  }
}

class _TimelineItem extends StatelessWidget {
  final String date;
  final String categoryName;
  final double amount;
  final String roast;

  const _TimelineItem({
    required this.date,
    required this.categoryName,
    required this.amount,
    required this.roast,
  });

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context).textTheme;
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Timeline dot
          Column(children: [
            Container(
              width: 10, height: 10,
              decoration: const BoxDecoration(color: AppColors.primary, shape: BoxShape.circle),
            ),
            Container(width: 2, height: 60, color: AppColors.muted.withAlpha(77)),
          ]),
          const SizedBox(width: 12),
          Expanded(
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                Text(categoryName, style: t.bodyLarge?.copyWith(fontWeight: FontWeight.w600)),
                Text(formatPHP(amount), style: t.bodyLarge?.copyWith(color: AppColors.primary, fontWeight: FontWeight.w600)),
              ]),
              Text(date, style: t.bodyMedium?.copyWith(color: AppColors.muted)),
              const SizedBox(height: 4),
              Text(roast, style: t.bodyMedium?.copyWith(color: AppColors.muted, fontStyle: FontStyle.italic)),
            ]),
          ),
        ],
      ),
    );
  }
}
