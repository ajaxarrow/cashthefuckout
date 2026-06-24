import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';
import 'package:cashthefuckout/core/theme/app_colors.dart';
import 'package:cashthefuckout/core/utils/currency_formatter.dart';
import 'package:cashthefuckout/core/widgets/brutalist_card.dart';
import 'package:cashthefuckout/features/accounts/presentation/providers/accounts_provider.dart';
import 'package:cashthefuckout/features/analytics/presentation/providers/analytics_provider.dart';
import 'package:cashthefuckout/features/funding_periods/data/repositories/funding_period_repository.dart';
import 'package:cashthefuckout/features/funding_periods/presentation/providers/funding_periods_provider.dart';
import 'package:cashthefuckout/features/transfers/data/repositories/transfer_repository.dart';
import 'package:cashthefuckout/core/utils/localized_text.dart';

enum _MoneyStatus { arriving, alreadyThere }

class CreateFundingPeriodScreen extends ConsumerStatefulWidget {
  const CreateFundingPeriodScreen({super.key});
  @override
  ConsumerState<CreateFundingPeriodScreen> createState() => _State();
}

class _State extends ConsumerState<CreateFundingPeriodScreen> {
  final _titleCtrl = TextEditingController();
  final _budgetCtrl = TextEditingController();
  DateTime? _startDate;
  DateTime? _endDate;
  bool _saving = false;
  String? _sourceAccountId;
  _MoneyStatus? _moneyStatus;
  String? _balanceError;

  @override
  void dispose() {
    _titleCtrl.dispose();
    _budgetCtrl.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    final title = _titleCtrl.text.trim();
    final budget = double.tryParse(_budgetCtrl.text) ?? 0;
    if (title.isEmpty || _startDate == null || _endDate == null || budget <= 0) return;

    if (!_endDate!.isAfter(_startDate!)) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: LocalizedText('END DATE MUST BE AFTER START DATE.')),
      );
      return;
    }

    // Source account is required
    if (_sourceAccountId == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('SELECT A SOURCE ACCOUNT — WHERE IS THIS MONEY COMING FROM?')),
      );
      return;
    }

    // If source account is selected, money status is required
    if (_sourceAccountId != null && _moneyStatus == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('PICK A MONEY STATUS FOR YOUR SOURCE ACCOUNT.')),
      );
      return;
    }

    // If "already there" — validate balance covers the budget
    if (_sourceAccountId != null && _moneyStatus == _MoneyStatus.alreadyThere) {
      final effectiveBal = await ref
          .read(accountRepositoryProvider)
          .computeEffectiveBalance(_sourceAccountId!);
      final account = ref.read(accountsProvider).valueOrNull
          ?.where((a) => a.id == _sourceAccountId)
          .firstOrNull;
      if (effectiveBal < budget) {
        setState(() {
          _balanceError =
              '${account?.name.toUpperCase() ?? 'ACCOUNT'} ONLY HAS ${formatPHP(effectiveBal)} '
              'BUT YOUR BUDGET IS ${formatPHP(budget)}. '
              "THE MATH DOESN'T WORK. COME BACK WHEN THE MONEY'S THERE.";
        });
        return;
      }
      setState(() => _balanceError = null);
    }

    setState(() => _saving = true);
    try {
      final periodRepo = ref.read(fundingPeriodRepositoryProvider);

      final overlaps = await periodRepo.hasDateOverlap(_startDate!, _endDate!);
      if (overlaps) {
        if (mounted) {
          setState(() => _saving = false);
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('THIS PERIOD OVERLAPS WITH AN EXISTING ONE.')),
          );
        }
        return;
      }

      final newId = await periodRepo.create(
        title: title,
        startDate: _startDate!,
        endDate: _endDate!,
        totalBudget: budget,
        sourceAccountId: _sourceAccountId,
      );

      // If salary just arrived — deposit it to the source account now
      if (_sourceAccountId != null && _moneyStatus == _MoneyStatus.arriving && mounted) {
        final accountRepo = ref.read(accountRepositoryProvider);
        final account = await accountRepo.getById(_sourceAccountId!);
        if (account != null) {
          await accountRepo.updateBalance(
            _sourceAccountId!,
            account.currentBalance + budget,
          );
          await ref.read(transferRepositoryProvider).logDeposit(
            toId: _sourceAccountId!,
            toName: account.name,
            amount: budget,
          );
        }
      }

      if (mounted) await _checkRollover(context, newId, budget);
      if (mounted) context.pop();
    } on OverlappingPeriodException {
      if (mounted) {
        setState(() => _saving = false);
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('THIS PERIOD OVERLAPS WITH AN EXISTING ONE.')),
        );
      }
    } catch (e) {
      if (mounted) {
        setState(() => _saving = false);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('ERROR: $e')),
        );
      }
    }
  }

  Future<void> _checkRollover(BuildContext ctx, String newId, double budget) async {
    try {
      final periodRepo = ref.read(fundingPeriodRepositoryProvider);
      final analyticsRepo = ref.read(analyticsRepositoryProvider);
      final allPeriods = await periodRepo.getAll();
      final startIso = _startDate!.toUtc().toIso8601String();
      final candidates = allPeriods
          .where((p) => p.id != newId && p.endDate.compareTo(startIso) < 0)
          .toList()
        ..sort((a, b) => b.endDate.compareTo(a.endDate));
      if (candidates.isEmpty) return;
      final prev = candidates.first;
      final summary = await analyticsRepo.summaryForPeriod(prev.id);
      if (summary.remaining <= 0) return;
      if (!ctx.mounted) return;
      final rollover = await showDialog<bool>(
        context: ctx,
        builder: (_) => _RolloverDialog(remaining: summary.remaining, prevTitle: prev.title),
      );
      if (rollover == true) {
        await periodRepo.updateBudget(newId, budget + summary.remaining);
      }
    } catch (_) {}
  }

  Future<void> _pickDate(bool isStart) async {
    final picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2020),
      lastDate: DateTime(2030),
    );
    if (picked != null) {
      setState(() {
        if (isStart) {
          _startDate = picked;
        } else {
          _endDate = picked;
        }
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context).textTheme;
    final accounts = ref.watch(accountsProvider);
    final spendable = accounts.valueOrNull
        ?.where((a) => !a.isArchived && !a.isSavingsAccount)
        .toList() ?? [];
    final budget = double.tryParse(_budgetCtrl.text) ?? 0;

    return Scaffold(
      appBar: AppBar(
        title: const LocalizedText('PLAN THE HEIST'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => context.pop(),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            TextField(
              controller: _titleCtrl,
              decoration: const InputDecoration(labelText: 'MISSION NAME'),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _budgetCtrl,
              keyboardType: const TextInputType.numberWithOptions(decimal: true),
              onChanged: (_) => setState(() => _balanceError = null),
              decoration: const InputDecoration(labelText: 'TOTAL TAKE (₱)'),
            ),
            const SizedBox(height: 20),

            // Source account selector
            if (spendable.isNotEmpty) ...[
              Text('SOURCE ACCOUNT', style: t.labelLarge?.copyWith(color: AppColors.muted, letterSpacing: 1.5)),
              const SizedBox(height: 4),
              Text(
                'Where does this money come from?',
                style: t.bodySmall?.copyWith(color: AppColors.muted),
              ),
              const SizedBox(height: 8),
              DropdownButtonFormField<String>(
                initialValue: _sourceAccountId,
                hint: const Text('SELECT SOURCE ACCOUNT'),
                items: spendable.map((a) => DropdownMenuItem(value: a.id, child: Text(a.name))).toList(),
                onChanged: (v) => setState(() {
                  _sourceAccountId = v;
                  _moneyStatus = null;
                  _balanceError = null;
                }),
              ),
              const SizedBox(height: 16),
            ],

            // Money status selector — only when source account is picked
            if (_sourceAccountId != null) ...[
              Text('MONEY STATUS', style: t.labelLarge?.copyWith(color: AppColors.muted, letterSpacing: 1.5)),
              const SizedBox(height: 8),
              Row(children: [
                Expanded(child: _MoneyStatusCard(
                  icon: PhosphorIcons.arrowDown(PhosphorIconsStyle.bold),
                  label: 'JUST ARRIVED',
                  sublabel: 'Log it as a deposit now',
                  selected: _moneyStatus == _MoneyStatus.arriving,
                  color: AppColors.success,
                  onTap: () => setState(() {
                    _moneyStatus = _MoneyStatus.arriving;
                    _balanceError = null;
                  }),
                )),
                const SizedBox(width: 10),
                Expanded(child: _MoneyStatusCard(
                  icon: PhosphorIcons.checkCircle(PhosphorIconsStyle.bold),
                  label: 'ALREADY THERE',
                  sublabel: "It's in the account now",
                  selected: _moneyStatus == _MoneyStatus.alreadyThere,
                  color: AppColors.accent,
                  onTap: () => setState(() {
                    _moneyStatus = _MoneyStatus.alreadyThere;
                    _balanceError = null;
                  }),
                )),
              ]),

              // Hard block error for insufficient balance
              if (_balanceError != null) ...[
                const SizedBox(height: 12),
                Container(
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: AppColors.dark,
                    border: Border.all(color: AppColors.danger, width: 2),
                  ),
                  child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    PhosphorIcon(PhosphorIcons.warning(PhosphorIconsStyle.bold), color: AppColors.danger, size: 18),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        _balanceError!,
                        style: t.bodySmall?.copyWith(
                          color: AppColors.danger,
                          fontWeight: FontWeight.w700,
                          letterSpacing: 0.3,
                          height: 1.5,
                        ),
                      ),
                    ),
                  ]),
                ),
              ],

              // Info line for "JUST ARRIVED"
              if (_moneyStatus == _MoneyStatus.arriving && budget > 0) ...[
                const SizedBox(height: 10),
                Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    border: Border.all(color: AppColors.success, width: 1),
                    color: AppColors.dark,
                  ),
                  child: Row(children: [
                    PhosphorIcon(PhosphorIcons.info(PhosphorIconsStyle.bold), color: AppColors.success, size: 14),
                    const SizedBox(width: 8),
                    Expanded(child: Text(
                      '${formatPHP(budget)} will be deposited to ${spendable.where((a) => a.id == _sourceAccountId).firstOrNull?.name ?? 'account'} when you lock in the heist.',
                      style: t.bodySmall?.copyWith(color: AppColors.success, letterSpacing: 0.2),
                    )),
                  ]),
                ),
              ],
              const SizedBox(height: 16),
            ],

            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: () => _pickDate(true),
                    child: Text(
                      _startDate == null
                          ? 'OPERATION STARTS'
                          : _startDate!.toIso8601String().substring(0, 10),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: OutlinedButton(
                    onPressed: () => _pickDate(false),
                    child: Text(
                      _endDate == null
                          ? 'OPERATION ENDS'
                          : _endDate!.toIso8601String().substring(0, 10),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 24),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: _saving ? null : _save,
                child: LocalizedText(_saving ? 'LOCKING IT IN...' : 'LOCK IN THE HEIST'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ── Money Status Card ─────────────────────────────────────────────────────────

class _MoneyStatusCard extends StatelessWidget {
  final PhosphorIconData icon;
  final String label;
  final String sublabel;
  final bool selected;
  final Color color;
  final VoidCallback onTap;

  const _MoneyStatusCard({
    required this.icon,
    required this.label,
    required this.sublabel,
    required this.selected,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context).textTheme;
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: selected ? AppColors.dark : AppColors.surface,
          border: Border.all(
            color: selected ? color : AppColors.border,
            width: selected ? 2 : 1,
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            PhosphorIcon(icon, color: selected ? color : AppColors.muted, size: 22),
            const SizedBox(height: 8),
            Text(
              label,
              style: t.labelLarge?.copyWith(
                color: selected ? color : AppColors.muted,
                fontWeight: FontWeight.w900,
                letterSpacing: 1,
              ),
            ),
            const SizedBox(height: 2),
            Text(
              sublabel,
              style: t.bodySmall?.copyWith(color: selected ? color.withValues(alpha: 0.7) : AppColors.muted, fontSize: 10),
            ),
          ],
        ),
      ),
    );
  }
}

// ── Rollover Dialog ───────────────────────────────────────────────────────────

class _RolloverDialog extends StatelessWidget {
  final double remaining;
  final String prevTitle;
  const _RolloverDialog({required this.remaining, required this.prevTitle});

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context).textTheme;
    return Dialog(
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.zero),
      child: BrutalistCard(
        accentColor: AppColors.secondary,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            LocalizedText('UNSPENT FUNDS DETECTED',
                style: t.titleLarge?.copyWith(fontWeight: FontWeight.w900)),
            const SizedBox(height: 12),
            Text(
              '${prevTitle.toUpperCase()} ended with ${formatPHP(remaining)} unspent.\n\n'
              "Roll it over? Won't fix your habits but it might help.",
              style: t.bodyMedium,
            ),
            const SizedBox(height: 20),
            Row(children: [
              Expanded(
                child: OutlinedButton(
                  onPressed: () => Navigator.pop(context, false),
                  child: const LocalizedText('IGNORE IT'),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: ElevatedButton(
                  onPressed: () => Navigator.pop(context, true),
                  child: const LocalizedText('ROLL IT OVER'),
                ),
              ),
            ]),
          ],
        ),
      ),
    );
  }
}
