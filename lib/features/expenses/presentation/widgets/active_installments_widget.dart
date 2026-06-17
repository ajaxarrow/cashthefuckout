import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:cashthefuckout/core/database/app_database.dart';
import 'package:cashthefuckout/core/theme/app_colors.dart';
import 'package:cashthefuckout/core/utils/currency_formatter.dart';
import 'package:cashthefuckout/features/expenses/presentation/providers/installments_provider.dart';

class ActiveInstallmentsWidget extends ConsumerWidget {
  const ActiveInstallmentsWidget({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final installments = ref.watch(activeInstallmentsProvider);

    return installments.when(
      loading: () => const SizedBox.shrink(),
      error: (_, __) => const SizedBox.shrink(),
      data: (list) {
        if (list.isEmpty) return const SizedBox.shrink();

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Active Financial Mistakes', style: Theme.of(context).textTheme.headlineMedium),
            const SizedBox(height: 8),
            ...list.map((inst) => _InstallmentCard(installment: inst)),
          ],
        );
      },
    );
  }
}

class _InstallmentCard extends StatelessWidget {
  final Installment installment;
  const _InstallmentCard({required this.installment});

  @override
  Widget build(BuildContext context) {
    final paymentsRemaining = installment.totalPayments - installment.paymentsMade;
    final progress = installment.totalPayments > 0
        ? installment.paymentsMade / installment.totalPayments
        : 0.0;

    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
            Expanded(child: Text(installment.productName, style: Theme.of(context).textTheme.titleLarge)),
            Text(formatPHP(installment.totalPrice), style: Theme.of(context).textTheme.bodyMedium),
          ]),
          const SizedBox(height: 8),
          LinearProgressIndicator(
            value: progress.toDouble(),
            color: AppColors.primary,
            backgroundColor: AppColors.muted.withAlpha(51),
          ),
          const SizedBox(height: 8),
          Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
            Text(
              '${installment.paymentsMade}/${installment.totalPayments} payments',
              style: Theme.of(context).textTheme.bodyMedium,
            ),
            Text(
              '${formatPHP(installment.monthlyPayment)}/mo',
              style: Theme.of(context).textTheme.bodyMedium,
            ),
          ]),
          const SizedBox(height: 4),
          Text(
            '$paymentsRemaining more month${paymentsRemaining == 1 ? '' : 's'} of Future You\'s problem.',
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              color: AppColors.muted,
              fontStyle: FontStyle.italic,
            ),
          ),
        ]),
      ),
    );
  }
}
