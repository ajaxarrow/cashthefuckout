import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:share_plus/share_plus.dart';
import 'package:path_provider/path_provider.dart';
import 'package:cashthefuckout/core/database/app_database.dart';
import 'package:cashthefuckout/core/theme/app_colors.dart';
import 'package:cashthefuckout/core/utils/localized_text.dart';
import 'package:cashthefuckout/core/widgets/brutalist_card.dart';
import 'package:cashthefuckout/features/accounts/presentation/providers/accounts_provider.dart';
import 'package:cashthefuckout/features/categories/presentation/providers/categories_provider.dart';
import 'package:cashthefuckout/features/debts/presentation/providers/debt_provider.dart';
import 'package:cashthefuckout/features/expenses/presentation/providers/expenses_provider.dart';
import 'package:cashthefuckout/features/funding_periods/presentation/providers/funding_periods_provider.dart';
import 'package:cashthefuckout/features/goals/presentation/providers/goal_provider.dart';
import 'package:cashthefuckout/features/investments/presentation/providers/investments_provider.dart';
import 'package:cashthefuckout/features/onboarding/presentation/providers/settings_provider.dart';
import 'package:cashthefuckout/features/profile/presentation/providers/preset_provider.dart';
import 'package:cashthefuckout/features/transfers/presentation/providers/transfers_provider.dart';

class BackupRestoreScreen extends ConsumerStatefulWidget {
  const BackupRestoreScreen({super.key});

  @override
  ConsumerState<BackupRestoreScreen> createState() => _BackupRestoreScreenState();
}

class _BackupRestoreScreenState extends ConsumerState<BackupRestoreScreen> {
  bool _includeConfig = true;
  bool _working = false;
  String? _statusMessage;
  bool _statusIsError = false;

  void _setStatus(String msg, {bool error = false}) {
    setState(() {
      _statusMessage = msg;
      _statusIsError = error;
    });
  }

  // ── Backup ─────────────────────────────────────────────────────────────────

  Future<void> _backup() async {
    setState(() { _working = true; _statusMessage = null; });
    try {
      final db = ref.read(appDatabaseProvider);
      final data = await _exportToMap(db, includeConfig: _includeConfig);
      final jsonStr = const JsonEncoder.withIndent('  ').convert(data);
      final bytes = Uint8List.fromList(utf8.encode(jsonStr));

      final timestamp = DateFormat('yyyyMMdd_HHmmss').format(DateTime.now());
      final filename = 'ctfo_backup_$timestamp.json';

      // saveFile opens a native "Save As" dialog — user picks folder directly
      String? savedPath;
      try {
        savedPath = await FilePicker.platform.saveFile(
          dialogTitle: 'Save backup to…',
          fileName: filename,
          type: FileType.custom,
          allowedExtensions: ['json'],
          bytes: bytes,
        );
      } catch (_) {}

      if (savedPath != null) {
        _setStatus('SAVED: $filename');
      } else {
        // Cancelled or unsupported — fall back to share sheet
        final dir = await getApplicationDocumentsDirectory();
        final file = File('${dir.path}/$filename');
        await file.writeAsBytes(bytes);
        await Share.shareXFiles(
          [XFile(file.path, mimeType: 'application/json')],
          subject: 'CTFO Backup $timestamp',
        );
        _setStatus('BACKUP SHARED — save it somewhere safe.');
      }
    } catch (e) {
      _setStatus('BACKUP FAILED: $e', error: true);
    } finally {
      setState(() => _working = false);
    }
  }

  // ── Restore ────────────────────────────────────────────────────────────────

  Future<void> _restore() async {
    // Pick file first
    setState(() { _working = true; _statusMessage = null; });
    String? filePath;
    try {
      final result = await FilePicker.platform.pickFiles(
        type: FileType.custom,
        allowedExtensions: ['json'],
        dialogTitle: 'Select backup file',
      );
      if (result == null || result.files.isEmpty || result.files.first.path == null) {
        setState(() => _working = false);
        return;
      }
      filePath = result.files.first.path!;
    } catch (e) {
      _setStatus('COULD NOT OPEN FILE: $e', error: true);
      setState(() => _working = false);
      return;
    } finally {
      setState(() => _working = false);
    }

    // File picked — now confirm
    if (!mounted) return;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogCtx) => AlertDialog(
        backgroundColor: AppColors.dark,
        shape: const RoundedRectangleBorder(),
        title: const Text('REPLACE ALL DATA?',
            style: TextStyle(color: AppColors.danger, fontWeight: FontWeight.w900)),
        content: const Text(
          'This will DELETE all current data and replace it with the backup file.\n\n'
          'There is NO undo.',
          style: TextStyle(color: Colors.white70),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogCtx, false),
            child: const Text('ABORT'),
          ),
          ElevatedButton(
            onPressed: () => Navigator.pop(dialogCtx, true),
            style: ElevatedButton.styleFrom(backgroundColor: AppColors.danger),
            child: const Text('REPLACE'),
          ),
        ],
      ),
    );
    if (confirmed != true) return;

    setState(() { _working = true; _statusMessage = null; });
    try {
      final content = await File(filePath).readAsString();
      final data = jsonDecode(content) as Map<String, dynamic>;
      final db = ref.read(appDatabaseProvider);
      await _importFromMap(db, data);

      // Force all stream providers to re-subscribe so they pick up restored data
      ref.invalidate(accountsProvider);
      ref.invalidate(allExpensesProvider);
      ref.invalidate(transfersProvider);
      ref.invalidate(fundingPeriodsProvider);
      ref.invalidate(categoriesProvider);
      ref.invalidate(goalsProvider);
      ref.invalidate(investmentsProvider);
      ref.invalidate(allDebtsProvider);
      ref.invalidate(customPresetsProvider);
      if (data['includesConfig'] == true) ref.invalidate(settingsProvider);

      if (mounted) context.go('/dashboard');
    } catch (e) {
      _setStatus('RESTORE FAILED: $e', error: true);
    } finally {
      setState(() => _working = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context).textTheme;
    return Scaffold(
      appBar: AppBar(title: const LocalizedText('BACKUP & RESTORE')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ── Backup section ─────────────────────────────────────────
            LocalizedText('BACKUP', style: t.headlineMedium),
            const SizedBox(height: 4),
            Text('Export all your financial data to a JSON file.',
                style: t.bodySmall?.copyWith(color: AppColors.muted)),
            const SizedBox(height: 16),
            BrutalistCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('WHAT TO INCLUDE',
                      style: t.labelSmall?.copyWith(
                          color: AppColors.muted, fontWeight: FontWeight.w900, letterSpacing: 1.5)),
                  const SizedBox(height: 8),
                  _ModeToggleTile(
                    label: 'CONTENT ONLY',
                    sublabel: 'Accounts, expenses, periods, debts, investments…',
                    selected: !_includeConfig,
                    onTap: () => setState(() => _includeConfig = false),
                  ),
                  const SizedBox(height: 6),
                  _ModeToggleTile(
                    label: 'CONTENT + NAME & CONFIG',
                    sublabel: 'Also includes your name, roast settings, and behavior config.',
                    selected: _includeConfig,
                    onTap: () => setState(() => _includeConfig = true),
                  ),
                  const SizedBox(height: 16),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton.icon(
                      onPressed: _working ? null : _backup,
                      icon: const Icon(Icons.download),
                      label: LocalizedText(_working ? 'BACKING UP...' : 'CREATE BACKUP'),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 32),

            // ── Restore section ────────────────────────────────────────
            LocalizedText('RESTORE', style: t.headlineMedium),
            const SizedBox(height: 4),
            Text('Replace all current data with a backup file.',
                style: t.bodySmall?.copyWith(color: AppColors.muted)),
            const SizedBox(height: 16),
            BrutalistCard(
              borderColor: AppColors.danger,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(children: [
                    const Icon(Icons.warning_amber_rounded, color: AppColors.danger, size: 18),
                    const SizedBox(width: 8),
                    Text('DESTRUCTIVE OPERATION',
                        style: t.labelMedium?.copyWith(
                            color: AppColors.danger, fontWeight: FontWeight.w900, letterSpacing: 1)),
                  ]),
                  const SizedBox(height: 8),
                  Text(
                    'Restoring REPLACES all current data — it does NOT append. '
                    'Your current accounts, expenses, and all records will be deleted and replaced with the file contents.',
                    style: t.bodySmall?.copyWith(color: AppColors.muted, height: 1.5),
                  ),
                  const SizedBox(height: 16),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton.icon(
                      onPressed: _working ? null : _restore,
                      icon: const Icon(Icons.upload),
                      label: LocalizedText(_working ? 'RESTORING...' : 'RESTORE FROM FILE'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.danger,
                        foregroundColor: Colors.white,
                      ),
                    ),
                  ),
                ],
              ),
            ),

            if (_statusMessage != null) ...[
              const SizedBox(height: 24),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(14),
                color: _statusIsError ? AppColors.danger.withValues(alpha: 0.15) : AppColors.secondary.withValues(alpha: 0.1),
                child: Text(
                  _statusMessage!,
                  style: t.bodySmall?.copyWith(
                    color: _statusIsError ? AppColors.danger : AppColors.secondary,
                    fontWeight: FontWeight.w700,
                    height: 1.5,
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _ModeToggleTile extends StatelessWidget {
  final String label;
  final String sublabel;
  final bool selected;
  final VoidCallback onTap;
  const _ModeToggleTile(
      {required this.label, required this.sublabel, required this.selected, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context).textTheme;
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
        decoration: BoxDecoration(
          color: selected ? AppColors.dark : AppColors.surface,
          border: Border.all(
              color: selected ? AppColors.secondary : AppColors.border, width: 2),
        ),
        child: Row(children: [
          Icon(
            selected ? Icons.radio_button_checked : Icons.radio_button_unchecked,
            color: selected ? AppColors.secondary : AppColors.muted,
            size: 18,
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(label,
                  style: t.labelMedium?.copyWith(
                      fontWeight: FontWeight.w900,
                      color: selected ? Colors.white : AppColors.muted,
                      letterSpacing: 0.5)),
              Text(sublabel,
                  style: t.bodySmall?.copyWith(color: AppColors.muted, fontSize: 10)),
            ]),
          ),
        ]),
      ),
    );
  }
}

// ── Backup / Restore logic ─────────────────────────────────────────────────────

// Tables in delete order (child → parent) for restore
const _kDeleteOrder = [
  'expense_tags',
  'installments',
  'category_funding_sources',
  'account_allocations',
  'spending_plans',
  'expenses',
  'transfers',
  'debts',
  'savings_goals',
  'investments',
  'funding_periods',
  'spending_categories',
  'spending_tags',
  'funding_source_types',
  'bank_accounts',
  'custom_color_presets',
];

// Tables in insert order (parent → child) for restore
const _kInsertOrder = [
  'custom_color_presets',
  'bank_accounts',
  'funding_source_types',
  'spending_categories',
  'spending_tags',
  'funding_periods',
  'account_allocations',
  'spending_plans',
  'category_funding_sources',
  'expenses',
  'expense_tags',
  'installments',
  'transfers',
  'debts',
  'savings_goals',
  'investments',
];

Future<Map<String, dynamic>> _exportToMap(
    AppDatabase db, {required bool includeConfig}) async {
  final result = <String, dynamic>{
    'version': 1,
    'exportedAt': DateTime.now().toUtc().toIso8601String(),
    'includesConfig': includeConfig,
  };

  for (final table in _kInsertOrder) {
    final rows = await db.customSelect('SELECT * FROM $table').get();
    result[table] = rows.map((r) => r.data).toList();
  }

  if (includeConfig) {
    final rows = await db.customSelect('SELECT * FROM user_settings').get();
    result['user_settings'] = rows.map((r) => r.data).toList();
  }

  return result;
}

Future<void> _importFromMap(AppDatabase db, Map<String, dynamic> data) async {
  final includesConfig = data['includesConfig'] == true;

  await db.customStatement('PRAGMA foreign_keys = OFF');
  try {
    await db.transaction(() async {
      // Delete existing data in child→parent order
      for (final table in _kDeleteOrder) {
        await db.customStatement('DELETE FROM $table');
      }
      if (includesConfig) {
        await db.customStatement('DELETE FROM user_settings');
      }

      // Insert in parent→child order
      for (final table in _kInsertOrder) {
        final rows = data[table] as List<dynamic>? ?? [];
        for (final row in rows) {
          final map = row as Map<String, dynamic>;
          final cols = map.keys.join(', ');
          final placeholders = List.filled(map.length, '?').join(', ');
          await db.customStatement(
            'INSERT OR REPLACE INTO $table ($cols) VALUES ($placeholders)',
            map.values.toList(),
          );
        }
      }

      if (includesConfig && data.containsKey('user_settings')) {
        final rows = data['user_settings'] as List<dynamic>? ?? [];
        for (final row in rows) {
          final map = row as Map<String, dynamic>;
          final cols = map.keys.join(', ');
          final placeholders = List.filled(map.length, '?').join(', ');
          await db.customStatement(
            'INSERT OR REPLACE INTO user_settings ($cols) VALUES ($placeholders)',
            map.values.toList(),
          );
        }
      }
    });
  } finally {
    await db.customStatement('PRAGMA foreign_keys = ON');
  }
}
