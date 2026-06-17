import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:cashthefuckout/features/funding_periods/presentation/providers/funding_periods_provider.dart';

class FundingPeriodsScreen extends ConsumerWidget {
  const FundingPeriodsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final periods = ref.watch(fundingPeriodsProvider);
    return Scaffold(
      appBar: AppBar(title: const Text('Funding Periods')),
      body: periods.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => Center(child: Text('Error: $e')),
        data: (list) => list.isEmpty
            ? const Center(
                child: Text(
                  'No funding periods yet.\nTap + to create one.',
                  textAlign: TextAlign.center,
                ),
              )
            : ListView.builder(
                itemCount: list.length,
                itemBuilder: (context, i) {
                  final period = list[i];
                  return ListTile(
                    title: Text(period.title),
                    subtitle: Text('₱${period.totalBudget.toStringAsFixed(0)}'),
                    trailing: const Icon(Icons.chevron_right),
                    onTap: () => context.go('/funding-periods/${period.id}'),
                  );
                },
              ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => context.go('/funding-periods/create'),
        child: const Icon(Icons.add),
      ),
    );
  }
}
