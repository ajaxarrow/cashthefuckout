import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';
import 'package:cashthefuckout/core/theme/app_colors.dart';
import 'package:cashthefuckout/core/utils/currency_formatter.dart';
import 'package:cashthefuckout/core/widgets/brutalist_card.dart';
import 'package:cashthefuckout/core/database/app_database.dart';
import 'package:cashthefuckout/features/goals/data/repositories/goal_repository.dart';
import 'package:cashthefuckout/features/goals/presentation/providers/goal_provider.dart';
import 'package:cashthefuckout/core/utils/brutalist_toast.dart';
import 'package:cashthefuckout/core/utils/localized_text.dart';
import 'package:cashthefuckout/core/widgets/brutalist_empty_state.dart';

class GoalsScreen extends ConsumerWidget {
  const GoalsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final goals = ref.watch(goalsProvider);
    final t = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(title: const LocalizedText('OPERATION: NOT BROKE')),
      body: goals.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => Center(child: Text('$e')),
        data: (list) {
          final active = list.where((g) => !g.isCompleted).toList();
          final completed = list.where((g) => g.isCompleted).toList();
          return RefreshIndicator(
            color: AppColors.primary,
            backgroundColor: AppColors.dark,
            strokeWidth: 2.5,
            onRefresh: () async {
              ref.invalidate(goalsProvider);
              await Future.delayed(const Duration(milliseconds: 300));
              if (context.mounted) showBrutalistToast(context, 'REFRESHED.');
            },
            child: list.isEmpty
                ? CustomScrollView(
                    physics: const AlwaysScrollableScrollPhysics(),
                    slivers: [
                      SliverFillRemaining(
                        hasScrollBody: false,
                        child: BrutalistEmptyState(
                          icon: PhosphorIcons.target(PhosphorIconsStyle.bold),
                          title: 'NO GOALS YET.',
                          subtitle: 'TAP + TO START AN OPERATION.',
                        ),
                      ),
                    ],
                  )
                : ListView(
                    padding: const EdgeInsets.all(16),
                    children: [
                      if (active.isNotEmpty) ...[
                        LocalizedText('ACTIVE OPERATIONS', style: t.headlineMedium),
                        const SizedBox(height: 12),
                        ...active.map((g) => Padding(
                          padding: const EdgeInsets.only(bottom: 12),
                          child: _GoalCard(goal: g),
                        )),
                      ],
                      if (completed.isNotEmpty) ...[
                        const SizedBox(height: 8),
                        LocalizedText('COMPLETED', style: t.headlineMedium?.copyWith(color: AppColors.success)),
                        const SizedBox(height: 12),
                        ...completed.map((g) => Padding(
                          padding: const EdgeInsets.only(bottom: 12),
                          child: _GoalCard(goal: g),
                        )),
                      ],
                    ],
                  ),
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
      builder: (ctx) => _AddGoalSheet(
        onAdd: (title, target, targetDate, notes) async {
          await ref.read(goalRepositoryProvider).create(
                title: title,
                targetAmount: target,
                targetDate: targetDate,
                notes: notes,
              );
          if (ctx.mounted) Navigator.pop(ctx);
        },
      ),
    );
  }
}

void _showMilestoneOverlay(BuildContext context, int milestone, String goalTitle) {
  const msgs = {
    25: "A promising start. Don't blow it.",
    50: 'HALFWAY. THE SECOND HALF IS WHERE PEOPLE GIVE UP.',
    75: "SO CLOSE. HISTORICALLY THIS IS WHERE IT FALLS APART.",
    100: "MISSION ACCOMPLISHED. WE'RE AS SHOCKED AS YOU ARE.",
  };

  showDialog<void>(
    context: context,
    barrierDismissible: false,
    builder: (ctx) {
      final t = Theme.of(ctx).textTheme;
      return Dialog.fullscreen(
        child: Container(
          color: AppColors.dark,
          padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 48),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(height: 4, color: AppColors.secondary),
              const SizedBox(height: 10),
              LocalizedText(
                'BREAKING NEWS',
                style: t.displaySmall?.copyWith(
                  color: AppColors.secondary,
                  fontWeight: FontWeight.w900,
                  letterSpacing: 6,
                ),
              ),
              const SizedBox(height: 10),
              Container(height: 4, color: AppColors.secondary),
              const SizedBox(height: 40),
              Text(
                'OPERATION ${goalTitle.toUpperCase()}',
                textAlign: TextAlign.center,
                style: t.headlineMedium?.copyWith(
                  color: Colors.white,
                  fontWeight: FontWeight.w900,
                  letterSpacing: 1,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                '$milestone% COMPLETE',
                textAlign: TextAlign.center,
                style: t.displayMedium?.copyWith(
                  color: AppColors.secondary,
                  fontWeight: FontWeight.w900,
                ),
              ),
              const SizedBox(height: 32),
              Text(
                msgs[milestone] ?? '',
                textAlign: TextAlign.center,
                style: t.bodyLarge?.copyWith(
                  color: Colors.white70,
                  letterSpacing: 0.5,
                  height: 1.5,
                ),
              ),
              const SizedBox(height: 56),
              GestureDetector(
                onTap: () => Navigator.pop(ctx),
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 16),
                  color: AppColors.secondary,
                  child: LocalizedText(
                    'CLOSE',
                    style: t.titleLarge?.copyWith(
                      color: AppColors.dark,
                      fontWeight: FontWeight.w900,
                      letterSpacing: 3,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      );
    },
  );
}

class _GoalCard extends ConsumerWidget {
  final SavingsGoal goal;
  const _GoalCard({required this.goal});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final t = Theme.of(context).textTheme;
    final pct = goal.targetAmount > 0
        ? (goal.currentAmount / goal.targetAmount).clamp(0.0, 1.0)
        : 0.0;
    final remaining = goal.targetAmount - goal.currentAmount;

    return BrutalistCard(
      accentColor: goal.isCompleted ? AppColors.success : AppColors.secondary,
      padding: const EdgeInsets.all(0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.all(14),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Text(
                        goal.title.toUpperCase(),
                        style: t.titleLarge?.copyWith(fontWeight: FontWeight.w900),
                      ),
                    ),
                    if (goal.isCompleted)
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                        color: AppColors.success,
                        child: LocalizedText('COMPLETE', style: t.labelLarge?.copyWith(color: Colors.white, fontSize: 10)),
                      ),
                  ],
                ),
                const SizedBox(height: 8),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      formatPHP(goal.currentAmount),
                      style: t.headlineMedium?.copyWith(fontWeight: FontWeight.w900, color: AppColors.secondary),
                    ),
                    Text(
                      '/ ${formatPHP(goal.targetAmount)}',
                      style: t.bodyLarge?.copyWith(color: AppColors.muted),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                Container(
                  height: 16,
                  decoration: BoxDecoration(
                    color: AppColors.dark,
                    border: Border.all(color: AppColors.border, width: 2),
                  ),
                  child: FractionallySizedBox(
                    widthFactor: pct,
                    alignment: Alignment.centerLeft,
                    child: Container(color: goal.isCompleted ? AppColors.success : AppColors.secondary),
                  ),
                ),
                const SizedBox(height: 6),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      '${(pct * 100).toStringAsFixed(1)}% THERE',
                      style: t.bodyMedium?.copyWith(fontWeight: FontWeight.w700, letterSpacing: 0.5),
                    ),
                    if (!goal.isCompleted)
                      Text(
                        '${formatPHP(remaining)} TO GO',
                        style: t.bodyMedium?.copyWith(color: AppColors.muted),
                      ),
                  ],
                ),
                if (goal.targetDate != null) ...[
                  const SizedBox(height: 4),
                  Text(
                    'TARGET: ${goal.targetDate!.substring(0, 10)}',
                    style: t.bodyMedium?.copyWith(color: AppColors.primary, fontWeight: FontWeight.w700),
                  ),
                ],
              ],
            ),
          ),
          if (!goal.isCompleted) ...[
            Container(
              decoration: BoxDecoration(
                border: Border(top: BorderSide(color: AppColors.border, width: 2)),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: TextButton.icon(
                      onPressed: () => _showAddFundsSheet(context, ref),
                      icon: PhosphorIcon(PhosphorIcons.plus(PhosphorIconsStyle.bold), size: 14),
                      label: const LocalizedText('ADD FUNDS'),
                      style: TextButton.styleFrom(
                        foregroundColor: AppColors.success,
                        shape: const RoundedRectangleBorder(borderRadius: BorderRadius.zero),
                      ),
                    ),
                  ),
                  Container(width: 2, height: 40, color: AppColors.border),
                  Expanded(
                    child: TextButton.icon(
                      onPressed: () => ref.read(goalRepositoryProvider).delete(goal.id),
                      icon: PhosphorIcon(PhosphorIcons.trash(PhosphorIconsStyle.bold), size: 14),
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
        ],
      ),
    );
  }

  void _showAddFundsSheet(BuildContext context, WidgetRef ref) {
    final ctrl = TextEditingController();
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      builder: (ctx) => Padding(
        padding: EdgeInsets.only(
          left: 16, right: 16, top: 16,
          bottom: MediaQuery.of(ctx).viewInsets.bottom + 16,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('ADD TO ${goal.title.toUpperCase()}',
                style: Theme.of(ctx).textTheme.headlineMedium),
            const SizedBox(height: 12),
            TextField(
              controller: ctrl,
              keyboardType: const TextInputType.numberWithOptions(decimal: true),
              autofocus: true,
              decoration: const InputDecoration(labelText: 'AMOUNT (₱)'),
            ),
            const SizedBox(height: 16),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () async {
                  final add = double.tryParse(ctrl.text) ?? 0;
                  if (add <= 0) return;
                  if (goal.targetAmount <= 0) return;

                  final oldPct = (goal.currentAmount / goal.targetAmount) * 100;
                  final newAmount = goal.currentAmount + add;
                  final newPct = (newAmount / goal.targetAmount) * 100;

                  await ref.read(goalRepositoryProvider).updateCurrentAmount(
                    goal.id, newAmount,
                  );
                  if (ctx.mounted) Navigator.pop(ctx);

                  const milestones = [25, 50, 75, 100];
                  final crossed = milestones.where((m) => oldPct < m && newPct >= m).toList();
                  if (crossed.isNotEmpty && context.mounted) {
                    _showMilestoneOverlay(context, crossed.last, goal.title);
                  }
                },
                child: const LocalizedText('DEPOSIT'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _AddGoalSheet extends StatefulWidget {
  final Future<void> Function(String title, double target, String? targetDate, String? notes) onAdd;
  const _AddGoalSheet({required this.onAdd});
  @override
  State<_AddGoalSheet> createState() => _AddGoalSheetState();
}

class _AddGoalSheetState extends State<_AddGoalSheet> {
  final _titleCtrl = TextEditingController();
  final _targetCtrl = TextEditingController();
  final _notesCtrl = TextEditingController();
  String? _targetDate;
  bool _saving = false;

  @override
  void dispose() {
    _titleCtrl.dispose(); _targetCtrl.dispose(); _notesCtrl.dispose();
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
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          LocalizedText('NEW OPERATION', style: t.headlineMedium),
          const SizedBox(height: 16),
          TextField(controller: _titleCtrl, decoration: const InputDecoration(labelText: 'OPERATION NAME')),
          const SizedBox(height: 8),
          TextField(
            controller: _targetCtrl,
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
            decoration: const InputDecoration(labelText: 'TARGET AMOUNT (₱)'),
          ),
          const SizedBox(height: 8),
          TextField(controller: _notesCtrl, decoration: const InputDecoration(labelText: 'NOTES (optional)')),
          const SizedBox(height: 8),
          OutlinedButton.icon(
            onPressed: () async {
              final picked = await showDatePicker(
                context: context,
                initialDate: DateTime.now().add(const Duration(days: 30)),
                firstDate: DateTime.now(),
                lastDate: DateTime.now().add(const Duration(days: 3650)),
              );
              if (picked != null) setState(() => _targetDate = picked.toIso8601String());
            },
            icon: PhosphorIcon(PhosphorIcons.calendarBlank(PhosphorIconsStyle.bold), size: 16),
            label: Text(_targetDate != null ? 'TARGET: ${_targetDate!.substring(0, 10)}' : 'SET TARGET DATE'),
          ),
          const SizedBox(height: 16),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: _saving ? null : () async {
                final title = _titleCtrl.text.trim();
                if (title.isEmpty) return;
                final target = double.tryParse(_targetCtrl.text) ?? 0;
                if (target <= 0) return;
                setState(() => _saving = true);
                await widget.onAdd(
                  title, target, _targetDate,
                  _notesCtrl.text.trim().isEmpty ? null : _notesCtrl.text.trim(),
                );
              },
              child: LocalizedText(_saving ? 'CREATING...' : 'LAUNCH OPERATION'),
            ),
          ),
        ],
      ),
    );
  }
}
