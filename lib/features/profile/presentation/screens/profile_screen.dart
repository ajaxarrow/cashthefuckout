import 'package:drift/drift.dart' show Value;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';
import 'package:cashthefuckout/core/theme/app_colors.dart';
import 'package:cashthefuckout/core/theme/color_preset.dart';
import 'package:cashthefuckout/core/utils/currency_formatter.dart';
import 'package:cashthefuckout/core/widgets/brutalist_card.dart';
import 'package:cashthefuckout/features/accounts/presentation/providers/accounts_provider.dart';
import 'package:cashthefuckout/features/onboarding/domain/entities/user_settings.dart';
import 'package:cashthefuckout/features/onboarding/presentation/providers/settings_provider.dart';
import 'package:cashthefuckout/core/database/app_database.dart'
    hide UserSettings;
import 'package:cashthefuckout/core/utils/localized_text.dart';
import 'package:cashthefuckout/core/widgets/net_worth_card.dart';
import 'package:cashthefuckout/features/profile/presentation/providers/preset_provider.dart';

class ProfileScreen extends ConsumerStatefulWidget {
  const ProfileScreen({super.key});
  @override
  ConsumerState<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends ConsumerState<ProfileScreen> {
  final _nameCtrl = TextEditingController();
  final _limitCtrl = TextEditingController();
  final _thresholdCtrl = TextEditingController();
  final _currencyCtrl = TextEditingController();
  bool _editingName = false;
  bool _saving = false;
  bool _thresholdLoaded = false;
  bool _currencyLoaded = false;

  static double _savedScrollOffset = 0.0;
  late final ScrollController _scrollController;

  @override
  void initState() {
    super.initState();
    _scrollController = ScrollController(initialScrollOffset: _savedScrollOffset);
    _scrollController.addListener(() => _savedScrollOffset = _scrollController.offset);
  }

  @override
  void dispose() {
    _nameCtrl.dispose();
    _limitCtrl.dispose();
    _thresholdCtrl.dispose();
    _currencyCtrl.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  Future<void> _saveName(String name, UserSettings current) async {
    setState(() => _saving = true);
    await ref.read(settingsRepositoryProvider).save(
      current.copyWith(userName: name.isEmpty ? null : name),
    );
    if (mounted) setState(() { _saving = false; _editingName = false; });
  }

  Future<void> _saveSettings(UserSettings updated) async {
    await ref.read(settingsRepositoryProvider).save(updated);
  }

  @override
  Widget build(BuildContext context) {
    final settings = ref.watch(settingsProvider);
    final t = Theme.of(context).textTheme;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final unselText = isDark ? Colors.white : AppColors.dark;

    return settings.when(
      loading: () => const Scaffold(body: Center(child: CircularProgressIndicator())),
      error: (e, _) => Scaffold(body: Center(child: Text('$e'))),
      data: (s) {
        // Populate controllers once
        if (!_editingName && _nameCtrl.text != (s.userName ?? '')) {
          _nameCtrl.text = s.userName ?? '';
        }
        if (!_thresholdLoaded) {
          _thresholdCtrl.text = toAmountStr(s.largePurchaseThreshold);
          _thresholdLoaded = true;
        }
        if (!_currencyLoaded) {
          _currencyCtrl.text = s.currencySymbol;
          _currencyLoaded = true;
        }

        final userName = s.userName ?? 'ANON';
        final initials = userName.length >= 2
            ? userName.substring(0, 2).toUpperCase()
            : userName.toUpperCase();

        Widget langChip(RoastLanguage l) {
          final sel = s.roastLanguage == l;
          return GestureDetector(
            onTap: () => _saveSettings(s.copyWith(roastLanguage: l)),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 10),
              decoration: BoxDecoration(
                color: sel ? AppColors.dark : AppColors.background,
                border: Border.all(color: sel ? AppColors.secondary : AppColors.border, width: 2),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(l.label, style: t.labelLarge?.copyWith(color: sel ? Colors.white : unselText, fontWeight: FontWeight.w900)),
                  Text(l.sublabel, style: t.bodySmall?.copyWith(color: AppColors.muted, fontSize: 10)),
                ],
              ),
            ),
          );
        }

        Widget themeModeChip(ThemeMode mode, String label) {
          final sel = s.themeMode == mode;
          return GestureDetector(
            onTap: () => _saveSettings(s.copyWith(themeMode: mode)),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 10),
              decoration: BoxDecoration(
                color: sel ? AppColors.dark : AppColors.background,
                border: Border.all(color: sel ? AppColors.secondary : AppColors.border, width: 2),
              ),
              child: Text(
                label,
                textAlign: TextAlign.center,
                style: t.labelLarge?.copyWith(color: sel ? AppColors.secondary : unselText, fontWeight: FontWeight.w900, fontSize: 11),
              ),
            ),
          );
        }

        Widget intensityChip(RoastIntensity i) {
          final sel = s.roastIntensity == i;
          return GestureDetector(
            onTap: () => _saveSettings(s.copyWith(roastIntensity: i)),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 8),
              decoration: BoxDecoration(
                color: sel ? AppColors.primary : AppColors.background,
                border: Border.all(color: sel ? AppColors.primary : AppColors.border, width: 2),
              ),
              child: Text(
                i.name.toUpperCase(),
                textAlign: TextAlign.center,
                style: t.labelLarge?.copyWith(color: sel ? Colors.white : unselText, fontWeight: FontWeight.w900, fontSize: 11),
              ),
            ),
          );
        }

        return Scaffold(
          appBar: AppBar(title: const LocalizedText('PROFILE')),
          body: SingleChildScrollView(
            controller: _scrollController,
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // ── Identity block ─────────────────────────────────────────
                BrutalistCard(
                  accentColor: AppColors.secondary,
                  child: Row(
                    children: [
                      // Avatar
                      _AvatarBlock(initials: initials),
                      const SizedBox(width: 16),
                      Expanded(
                        child: _editingName
                            ? Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                                TextField(
                                  controller: _nameCtrl,
                                  autofocus: true,
                                  style: t.titleLarge?.copyWith(fontWeight: FontWeight.w900),
                                  decoration: const InputDecoration(labelText: 'YOUR NAME'),
                                ),
                                const SizedBox(height: 8),
                                Row(children: [
                                  ElevatedButton(
                                    onPressed: _saving ? null : () => _saveName(_nameCtrl.text.trim(), s),
                                    child: const LocalizedText('SAVE'),
                                  ),
                                  const SizedBox(width: 8),
                                  OutlinedButton(
                                    onPressed: () => setState(() => _editingName = false),
                                    child: const LocalizedText('CANCEL'),
                                  ),
                                ]),
                              ])
                            : Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                                Text(userName.toUpperCase(), style: t.headlineMedium?.copyWith(fontWeight: FontWeight.w900)),
                                const SizedBox(height: 4),
                                GestureDetector(
                                  onTap: () => setState(() => _editingName = true),
                                  child: Row(children: [
                                    PhosphorIcon(PhosphorIcons.pencilSimple(PhosphorIconsStyle.bold), size: 14, color: AppColors.muted),
                                    const SizedBox(width: 4),
                                    Text('EDIT NAME', style: t.bodyMedium?.copyWith(color: AppColors.muted, letterSpacing: 1)),
                                  ]),
                                ),
                              ]),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 16),

                // ── Roast Config ───────────────────────────────────────────
                LocalizedText('ROAST CONFIG', style: t.headlineMedium),
                const SizedBox(height: 12),
                BrutalistCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      LocalizedText('LANGUAGE', style: t.labelLarge?.copyWith(color: AppColors.muted, letterSpacing: 1.5)),
                      const SizedBox(height: 8),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Row(children: [
                            Expanded(child: langChip(RoastLanguage.english)),
                            const SizedBox(width: 8),
                            Expanded(child: langChip(RoastLanguage.taglish)),
                          ]),
                          const SizedBox(height: 8),
                          langChip(RoastLanguage.bisaglish),
                        ],
                      ),
                      const SizedBox(height: 16),
                      LocalizedText('INTENSITY', style: t.labelLarge?.copyWith(color: AppColors.muted, letterSpacing: 1.5)),
                      const SizedBox(height: 8),
                      Column(
                        children: [
                          Row(children: [
                            Expanded(child: intensityChip(RoastIntensity.gentle)),
                            const SizedBox(width: 6),
                            Expanded(child: intensityChip(RoastIntensity.judgmental)),
                          ]),
                          const SizedBox(height: 6),
                          Row(children: [
                            Expanded(child: intensityChip(RoastIntensity.unhinged)),
                            const SizedBox(width: 6),
                            Expanded(child: intensityChip(RoastIntensity.nuclear)),
                          ]),
                        ],
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 16),

                // ── Appearance ─────────────────────────────────────────────
                LocalizedText('APPEARANCE', style: t.headlineMedium),
                const SizedBox(height: 12),
                BrutalistCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      LocalizedText('THEME MODE', style: t.labelLarge?.copyWith(color: AppColors.muted, letterSpacing: 1.5)),
                      const SizedBox(height: 8),
                      Row(children: [
                        Expanded(child: themeModeChip(ThemeMode.light, 'LIGHT')),
                        const SizedBox(width: 8),
                        Expanded(child: themeModeChip(ThemeMode.dark, 'DARK')),
                        const SizedBox(width: 8),
                        Expanded(child: themeModeChip(ThemeMode.system, 'SYSTEM')),
                      ]),
                      const Divider(height: 24),
                      _PresetSection(currentSettings: s),
                    ],
                  ),
                ),
                const SizedBox(height: 16),

                // ── Behavior Config ────────────────────────────────────────
                LocalizedText('BEHAVIOR CONFIG', style: t.headlineMedium),
                const SizedBox(height: 12),
                BrutalistCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(children: [
                        Expanded(child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            LocalizedText('LARGE PURCHASE ALERT', style: t.labelLarge?.copyWith(fontWeight: FontWeight.w900, letterSpacing: 1)),
                            const SizedBox(height: 2),
                            LocalizedText('Flag expenses above this amount', style: t.bodySmall?.copyWith(color: AppColors.muted)),
                          ],
                        )),
                        const SizedBox(width: 12),
                        SizedBox(
                          width: 90,
                          child: TextField(
                            controller: _thresholdCtrl,
                            keyboardType: const TextInputType.numberWithOptions(decimal: true),
                            textAlign: TextAlign.right,
                            decoration: const InputDecoration(prefixText: '₱', isDense: true),
                            onSubmitted: (val) {
                              final d = double.tryParse(val) ?? s.largePurchaseThreshold;
                              _saveSettings(s.copyWith(largePurchaseThreshold: d));
                            },
                          ),
                        ),
                      ]),
                      const Divider(height: 24),
                      Row(children: [
                        Expanded(child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            LocalizedText('ENABLE ROASTS', style: t.labelLarge?.copyWith(fontWeight: FontWeight.w900, letterSpacing: 1)),
                            const SizedBox(height: 2),
                            LocalizedText('Get called out after each expense', style: t.bodySmall?.copyWith(color: AppColors.muted)),
                          ],
                        )),
                        Switch(
                          value: s.showRoasts,
                          onChanged: (v) => _saveSettings(s.copyWith(showRoasts: v)),
                          activeThumbColor: AppColors.primary,
                        ),
                      ]),
                      const Divider(height: 24),
                      Row(children: [
                        Expanded(child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            LocalizedText('GUILT TRIP MODE', style: t.labelLarge?.copyWith(fontWeight: FontWeight.w900, letterSpacing: 1)),
                            const SizedBox(height: 2),
                            LocalizedText('Extra shame overlay before every roast', style: t.bodySmall?.copyWith(color: AppColors.muted)),
                          ],
                        )),
                        Switch(
                          value: s.guiltTripMode,
                          onChanged: (v) => _saveSettings(s.copyWith(guiltTripMode: v)),
                          activeThumbColor: AppColors.primary,
                        ),
                      ]),
                      const Divider(height: 24),
                      Row(children: [
                        Expanded(child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            LocalizedText('ALLOW EXPENSE EDIT', style: t.labelLarge?.copyWith(fontWeight: FontWeight.w900, letterSpacing: 1)),
                            const SizedBox(height: 2),
                            LocalizedText('Long-press any expense to exclude it from budget', style: t.bodySmall?.copyWith(color: AppColors.muted)),
                          ],
                        )),
                        Switch(
                          value: s.allowEditExpense,
                          onChanged: (v) => _saveSettings(s.copyWith(allowEditExpense: v)),
                          activeThumbColor: AppColors.primary,
                        ),
                      ]),
                      const Divider(height: 24),
                      Row(children: [
                        Expanded(child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            LocalizedText('CURRENCY SYMBOL', style: t.labelLarge?.copyWith(fontWeight: FontWeight.w900, letterSpacing: 1)),
                            const SizedBox(height: 2),
                            LocalizedText('Symbol shown on all amounts', style: t.bodySmall?.copyWith(color: AppColors.muted)),
                          ],
                        )),
                        const SizedBox(width: 12),
                        SizedBox(
                          width: 60,
                          child: TextField(
                            controller: _currencyCtrl,
                            textAlign: TextAlign.center,
                            maxLength: 3,
                            decoration: const InputDecoration(counterText: '', isDense: true),
                            onSubmitted: (val) {
                              if (val.isNotEmpty) _saveSettings(s.copyWith(currencySymbol: val));
                            },
                          ),
                        ),
                      ]),
                    ],
                  ),
                ),
                const SizedBox(height: 16),

                // ── Daily Budget Cage ──────────────────────────────────────
                LocalizedText('DAILY BUDGET CAGE', style: t.headlineMedium),
                const SizedBox(height: 12),
                BrutalistCard(
                  accentColor: AppColors.warning,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      LocalizedText(
                        'SET YOUR DAILY SPENDING LIMIT. EXCEED IT AND THE APP WILL KNOW.',
                        style: t.bodyMedium?.copyWith(color: AppColors.muted),
                      ),
                      const SizedBox(height: 12),
                      _DailyBudgetField(),
                    ],
                  ),
                ),
                const SizedBox(height: 16),

                // ── Financial Overview ─────────────────────────────────────
                LocalizedText('FINANCIAL ARSENAL', style: t.headlineMedium),
                const SizedBox(height: 12),
                _NavTile(
                  icon: PhosphorIcons.bank(PhosphorIconsStyle.bold),
                  label: 'BANK ACCOUNTS',
                  subtitle: 'Manage your money piles',
                  onTap: () => context.push('/accounts'),
                ),
                const SizedBox(height: 8),
                _NavTile(
                  icon: PhosphorIcons.target(PhosphorIconsStyle.bold),
                  label: 'OPERATION: NOT BROKE',
                  subtitle: 'Savings goals and operations',
                  onTap: () => context.push('/goals'),
                ),
                const SizedBox(height: 8),
                _NavTile(
                  icon: PhosphorIcons.handshake(PhosphorIconsStyle.bold),
                  label: 'UTANG TRACKER',
                  subtitle: 'Who owes who, tracked brutally',
                  onTap: () => context.push('/debts'),
                ),
                const SizedBox(height: 8),
                _NavTile(
                  icon: PhosphorIcons.arrowsLeftRight(PhosphorIconsStyle.bold),
                  label: 'TRANSFER FUNDS',
                  subtitle: 'Move money between accounts or budgets',
                  onTap: () => context.push('/transfers/add'),
                ),
                const SizedBox(height: 8),
                _NavTile(
                  icon: PhosphorIcons.trendUp(PhosphorIconsStyle.bold),
                  label: 'INVESTMENTS',
                  subtitle: 'Track money put into investments + profits',
                  onTap: () => context.push('/investments'),
                ),
                const SizedBox(height: 24),

                // ── Net Worth ──────────────────────────────────────────────
                LocalizedText('TOTAL ASSETS', style: t.headlineMedium),
                const SizedBox(height: 12),
                const NetWorthCard(),
                const SizedBox(height: 24),

                // ── Savings Vault ──────────────────────────────────────────
                LocalizedText('SAVINGS VAULT', style: t.headlineMedium),
                const SizedBox(height: 12),
                const _SavingsVaultSection(),
                const SizedBox(height: 24),

                // ── Manage Data ────────────────────────────────────────────
                LocalizedText('MANAGE DATA', style: t.headlineMedium),
                const SizedBox(height: 12),
                _NavTile(
                  icon: PhosphorIcons.bank(PhosphorIconsStyle.bold),
                  label: 'BANK ACCOUNTS',
                  subtitle: 'Add and edit your accounts',
                  onTap: () => context.push('/accounts'),
                ),
                const SizedBox(height: 8),
                _NavTile(
                  icon: PhosphorIcons.wallet(PhosphorIconsStyle.bold),
                  label: 'INCOME SOURCES',
                  subtitle: 'Manage where your money comes from',
                  onTap: () => context.push('/funding-source-types'),
                ),
                const SizedBox(height: 8),
                _NavTile(
                  icon: PhosphorIcons.tag(PhosphorIconsStyle.bold),
                  label: 'CATEGORIES',
                  subtitle: 'Add and manage spending categories',
                  onTap: () => context.push('/settings/categories'),
                ),
                const SizedBox(height: 8),
                _NavTile(
                  icon: PhosphorIcons.hash(PhosphorIconsStyle.bold),
                  label: 'TAGS',
                  subtitle: 'Create and organize expense tags',
                  onTap: () => context.push('/settings/tags'),
                ),
                const SizedBox(height: 8),
                _NavTile(
                  icon: PhosphorIcons.cloudArrowUp(PhosphorIconsStyle.bold),
                  label: 'BACKUP & RESTORE',
                  subtitle: 'Export or import all your financial data',
                  onTap: () => context.push('/backup-restore'),
                ),
                const SizedBox(height: 24),

                // ── About ─────────────────────────────────────────────────
                LocalizedText('WHAT IS THIS THING', style: t.headlineMedium),
                const SizedBox(height: 12),
                BrutalistCard(
                  accentColor: AppColors.warning,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(children: [
                        PhosphorIcon(PhosphorIcons.info(PhosphorIconsStyle.bold), color: AppColors.warning, size: 18),
                        const SizedBox(width: 8),
                        LocalizedText('CASHTHEFUCKOUT', style: t.labelLarge?.copyWith(fontWeight: FontWeight.w900, letterSpacing: 1.5)),
                      ]),
                      const SizedBox(height: 10),
                      LocalizedText(
                        'This is not a gentle budgeting app. There are no calming green charts or encouraging pop-ups. '
                        'This app looks at what you spent money on and tells you, in no uncertain terms, '
                        'what kind of financial disaster you are.\n\n'
                        'If your spending habits are embarrassing, this app will embarrass you. '
                        'That\'s the point.',
                        style: t.bodyMedium?.copyWith(height: 1.5),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 12),
                GestureDetector(
                  onTap: () => context.push('/criminal-record'),
                  child: BrutalistCard(
                    accentColor: AppColors.primary,
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                    child: Row(children: [
                      PhosphorIcon(PhosphorIcons.skull(PhosphorIconsStyle.bold), color: AppColors.primary, size: 20),
                      const SizedBox(width: 12),
                      Expanded(child: Text('CRIMINAL RECORD', style: t.titleMedium?.copyWith(fontWeight: FontWeight.w900, letterSpacing: 1))),
                      PhosphorIcon(PhosphorIcons.arrowRight(PhosphorIconsStyle.bold), size: 14, color: AppColors.muted),
                    ]),
                  ),
                ),
                const SizedBox(height: 8),
                GestureDetector(
                  onTap: () => context.push('/rap-sheet'),
                  child: BrutalistCard(
                    accentColor: AppColors.accent,
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                    child: Row(children: [
                      PhosphorIcon(PhosphorIcons.fingerprint(PhosphorIconsStyle.bold), color: AppColors.accent, size: 20),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                          Text('RAP SHEET', style: t.titleMedium?.copyWith(fontWeight: FontWeight.w900, letterSpacing: 1)),
                          const SizedBox(height: 2),
                          Text('Your disgrace, documented.', style: t.bodySmall?.copyWith(color: AppColors.muted)),
                        ]),
                      ),
                      PhosphorIcon(PhosphorIcons.arrowRight(PhosphorIconsStyle.bold), size: 14, color: AppColors.muted),
                    ]),
                  ),
                ),
                const SizedBox(height: 16),

                // ── Tour Again ────────────────────────────────────────────
                GestureDetector(
                  onTap: () async {
                    await ref.read(settingsRepositoryProvider).save(s.copyWith(hasSeenTour: false));
                    if (context.mounted) context.go('/walkthrough');
                  },
                  child: BrutalistCard(
                    accentColor: AppColors.secondary,
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                    child: Row(children: [
                      PhosphorIcon(PhosphorIcons.mapTrifold(PhosphorIconsStyle.bold), color: AppColors.secondary, size: 20),
                      const SizedBox(width: 12),
                      Expanded(child: Text('TAKE THE TOUR AGAIN', style: t.titleMedium?.copyWith(fontWeight: FontWeight.w900, letterSpacing: 1))),
                      PhosphorIcon(PhosphorIcons.arrowRight(PhosphorIconsStyle.bold), size: 14, color: AppColors.muted),
                    ]),
                  ),
                ),
                const SizedBox(height: 16),

                // ── Danger Zone ────────────────────────────────────────────
                BrutalistCard(
                  borderColor: AppColors.danger,
                  accentColor: AppColors.danger,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(children: [
                        PhosphorIcon(PhosphorIcons.warning(PhosphorIconsStyle.bold), color: AppColors.danger, size: 20),
                        const SizedBox(width: 8),
                        LocalizedText('DANGER ZONE', style: t.titleLarge?.copyWith(color: AppColors.danger, fontWeight: FontWeight.w900)),
                      ]),
                      const SizedBox(height: 8),
                      LocalizedText(
                        'NUCLEAR RESET wipes all your financial crimes. Accounts, expenses, periods — gone. No undo.',
                        style: t.bodyMedium?.copyWith(color: AppColors.muted),
                      ),
                      const SizedBox(height: 12),
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton.icon(
                          onPressed: () => _showNuclearDialog(context),
                          icon: PhosphorIcon(PhosphorIcons.radioactive(PhosphorIconsStyle.bold)),
                          label: const LocalizedText('NUCLEAR RESET'),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppColors.danger,
                            foregroundColor: Colors.white,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 32),
              ],
            ),
          ),
        );
      },
    );
  }

  void _showNuclearDialog(BuildContext context) {
    showDialog<void>(
      context: context,
      builder: (dialogCtx) => AlertDialog(
        title: const LocalizedText('NUCLEAR RESET', style: TextStyle(fontWeight: FontWeight.w900, color: AppColors.danger)),
        content: const LocalizedText(
          'This will delete ALL your financial data:\n\n• All bank accounts\n• All expenses\n• All funding periods\n• All transfers\n• All debts\n• All goals\n• All investments\n\nYour profile settings will be kept.\n\nThere is no undo.',
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(dialogCtx), child: const LocalizedText('ABORT')),
          ElevatedButton(
            onPressed: () async {
              final db = ref.read(appDatabaseProvider);
              await db.transaction(() async {
                await db.delete(db.expenseTags).go();
                await db.delete(db.installments).go();
                await db.delete(db.categoryFundingSources).go();
                await db.delete(db.accountAllocations).go();
                await db.delete(db.expenses).go();
                await db.delete(db.spendingPlans).go();
                await db.delete(db.fundingPeriods).go();
                await db.delete(db.bankAccounts).go();
                await db.delete(db.transfers).go();
                await db.delete(db.debts).go();
                await db.delete(db.savingsGoals).go();
                await db.delete(db.investments).go();
              });
              if (dialogCtx.mounted) {
                Navigator.pop(dialogCtx);
              }
              if (context.mounted) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: LocalizedText('FINANCIAL CRIMES ERASED. FRESH START.')),
                );
              }
            },
            style: ElevatedButton.styleFrom(backgroundColor: AppColors.danger),
            child: const LocalizedText('EXECUTE'),
          ),
        ],
      ),
    );
  }
}

class _AvatarBlock extends StatelessWidget {
  final String initials;
  const _AvatarBlock({required this.initials});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 64,
      height: 64,
      color: AppColors.dark,
      child: Center(
        child: Text(
          initials,
          style: TextStyle(
            color: AppColors.secondary,
            fontSize: 24,
            fontWeight: FontWeight.w900,
            fontFamily: 'Arial Black',
          ),
        ),
      ),
    );
  }
}

class _DailyBudgetField extends ConsumerStatefulWidget {
  @override
  ConsumerState<_DailyBudgetField> createState() => _DailyBudgetFieldState();
}

class _DailyBudgetFieldState extends ConsumerState<_DailyBudgetField> {
  final _ctrl = TextEditingController();
  bool _loaded = false;

  @override
  void dispose() { _ctrl.dispose(); super.dispose(); }

  @override
  Widget build(BuildContext context) {
    final db = ref.watch(appDatabaseProvider);

    return FutureBuilder(
      future: _loaded ? null : (db.select(db.userSettings)
            ..where((t) => t.key.equals('daily_budget_limit')))
          .getSingleOrNull(),
      builder: (context, snap) {
        if (!_loaded && snap.hasData && snap.data != null) {
          _ctrl.text = snap.data!.value;
          _loaded = true;
        }
        return Row(children: [
          Expanded(
            child: TextField(
              controller: _ctrl,
              keyboardType: const TextInputType.numberWithOptions(decimal: true),
              decoration: const InputDecoration(
                labelText: 'DAILY LIMIT (₱)',
                prefixText: '₱ ',
              ),
            ),
          ),
          const SizedBox(width: 8),
          ElevatedButton(
            onPressed: () async {
              final val = _ctrl.text.trim();
              await db.into(db.userSettings).insertOnConflictUpdate(
                UserSettingsCompanion(
                  key: const Value('daily_budget_limit'),
                  value: Value(val),
                ),
              );
              if (context.mounted) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: LocalizedText('CAGE SET.')),
                );
              }
            },
            child: const LocalizedText('SET'),
          ),
        ]);
      },
    );
  }
}

// ── Savings Vault ─────────────────────────────────────────────────────────────

class _SavingsVaultSection extends ConsumerWidget {
  const _SavingsVaultSection();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final accounts = ref.watch(accountsProvider);
    final t = Theme.of(context).textTheme;

    return accounts.when(
      loading: () => const SizedBox.shrink(),
      error: (_, __) => const SizedBox.shrink(),
      data: (list) {
        final savings = list.where((a) => a.isSavingsAccount).toList();
        if (savings.isEmpty) {
          return GestureDetector(
            onTap: () => context.push('/accounts'),
            child: BrutalistCard(
              accentColor: AppColors.accent,
              child: Row(children: [
                PhosphorIcon(PhosphorIcons.piggyBank(PhosphorIconsStyle.bold),
                    color: AppColors.accent, size: 24),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Text('NO SAVINGS ACCOUNTS YET.',
                        style: t.titleMedium?.copyWith(fontWeight: FontWeight.w900)),
                    const SizedBox(height: 2),
                    Text('Set up a savings account in Bank Accounts.',
                        style: t.bodySmall?.copyWith(color: AppColors.muted)),
                  ]),
                ),
                PhosphorIcon(PhosphorIcons.arrowRight(PhosphorIconsStyle.bold),
                    size: 14, color: AppColors.muted),
              ]),
            ),
          );
        }

        return BrutalistCard(
          accentColor: AppColors.accent,
          child: Column(
            children: [
              ...savings.map((a) => _SavingsAccountRow(account: a)),
              if (savings.length > 1) ...[
                const Divider(height: 16),
                _SavingsTotalRow(savingsAccounts: savings),
              ],
            ],
          ),
        );
      },
    );
  }
}

class _SavingsAccountRow extends ConsumerWidget {
  final BankAccount account;
  const _SavingsAccountRow({required this.account});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final effective = ref.watch(effectiveBalanceProvider(account.id));
    final t = Theme.of(context).textTheme;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(children: [
            PhosphorIcon(PhosphorIcons.piggyBank(PhosphorIconsStyle.bold),
                size: 16, color: AppColors.accent),
            const SizedBox(width: 8),
            Text(account.name.toUpperCase(),
                style: t.bodyMedium?.copyWith(fontWeight: FontWeight.w700)),
          ]),
          effective.when(
            data: (b) => Text(
              formatPHP(b),
              style: t.bodyMedium?.copyWith(
                fontWeight: FontWeight.w900,
                color: b >= 0 ? AppColors.secondaryDark : AppColors.danger,
              ),
            ),
            loading: () => Text(formatPHP(account.currentBalance),
                style: t.bodyMedium?.copyWith(color: AppColors.muted, fontWeight: FontWeight.w900)),
            error: (_, __) => Text(formatPHP(account.currentBalance),
                style: t.bodyMedium?.copyWith(color: AppColors.muted, fontWeight: FontWeight.w900)),
          ),
        ],
      ),
    );
  }
}

class _SavingsTotalRow extends ConsumerWidget {
  final List<BankAccount> savingsAccounts;
  const _SavingsTotalRow({required this.savingsAccounts});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final t = Theme.of(context).textTheme;
    var total = 0.0;
    var allLoaded = true;
    for (final a in savingsAccounts) {
      final bal = ref.watch(effectiveBalanceProvider(a.id));
      if (bal.valueOrNull != null) {
        total += bal.valueOrNull!;
      } else {
        allLoaded = false;
        total += a.currentBalance;
      }
    }
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text('TOTAL SAVED',
            style: t.labelSmall?.copyWith(
              color: AppColors.muted,
              fontWeight: FontWeight.w900,
              letterSpacing: 1,
              fontSize: 10,
            )),
        Text(
          formatPHP(total),
          style: t.titleMedium?.copyWith(
            fontWeight: FontWeight.w900,
            color: allLoaded ? AppColors.accent : AppColors.muted,
          ),
        ),
      ],
    );
  }
}

// ── Preset Section ─────────────────────────────────────────────────────────────

class _PresetSection extends ConsumerWidget {
  final UserSettings currentSettings;
  const _PresetSection({required this.currentSettings});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final t = Theme.of(context).textTheme;
    final allPresets = ref.watch(allPresetsProvider);
    final activePreset = ref.watch(activePresetProvider);
    final previewPresets = allPresets.take(5).toList();

    Future<void> selectPreset(ColorPreset p) async {
      await ref.read(settingsRepositoryProvider).save(
            currentSettings.copyWith(selectedPresetId: p.id),
          );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text('PRESET', style: t.labelLarge?.copyWith(color: AppColors.muted, letterSpacing: 1.5)),
            GestureDetector(
              onTap: () => context.push('/preset-manager'),
              child: Row(children: [
                Text('VIEW MORE', style: t.labelSmall?.copyWith(color: AppColors.primary, letterSpacing: 1, fontWeight: FontWeight.w900, fontSize: 10)),
                const SizedBox(width: 4),
                PhosphorIcon(PhosphorIcons.arrowRight(PhosphorIconsStyle.bold), size: 12, color: AppColors.primary),
              ]),
            ),
          ],
        ),
        const SizedBox(height: 4),
        Text(
          activePreset.name,
          style: t.bodySmall?.copyWith(color: AppColors.muted, fontSize: 10),
        ),
        const SizedBox(height: 10),
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: [
              for (final p in previewPresets) ...[
                _PresetChip(
                  preset: p,
                  isSelected: p.id == activePreset.id,
                  onTap: () => selectPreset(p),
                ),
                const SizedBox(width: 8),
              ],
              GestureDetector(
                onTap: () => context.push('/preset-manager'),
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                  decoration: BoxDecoration(
                    border: Border.all(color: AppColors.border, width: 1.5),
                  ),
                  child: Row(children: [
                    PhosphorIcon(PhosphorIcons.plus(PhosphorIconsStyle.bold), size: 14, color: AppColors.muted),
                    const SizedBox(width: 4),
                    Text('MORE', style: t.labelSmall?.copyWith(color: AppColors.muted, fontWeight: FontWeight.w900, letterSpacing: 1, fontSize: 10)),
                  ]),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _PresetChip extends StatelessWidget {
  final ColorPreset preset;
  final bool isSelected;
  final VoidCallback onTap;
  const _PresetChip({required this.preset, required this.isSelected, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final primary = isDark ? preset.darkPrimary : preset.lightPrimary;
    final secondary = isDark ? preset.darkSecondary : preset.lightSecondary;
    final accent = isDark ? preset.darkAccent : preset.lightAccent;

    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(2),
        decoration: BoxDecoration(
          border: Border.all(
            color: isSelected ? primary : AppColors.border,
            width: isSelected ? 2.5 : 1.5,
          ),
        ),
        child: Column(
          children: [
            Container(
              width: 64,
              height: 36,
              color: isDark
                  ? (preset.darkScaffold ?? const Color(0xFF0D0D0D))
                  : (preset.lightScaffold ?? AppColors.background),
              child: Row(children: [
                Expanded(child: Container(color: primary)),
                Expanded(child: Container(color: secondary)),
                Expanded(child: Container(color: accent)),
              ]),
            ),
            const SizedBox(height: 4),
            SizedBox(
              width: 68,
              child: Text(
                preset.name,
                style: Theme.of(context).textTheme.labelSmall?.copyWith(
                      fontSize: 7,
                      fontWeight: FontWeight.w900,
                      letterSpacing: 0.3,
                      color: isSelected ? primary : AppColors.muted,
                    ),
                textAlign: TextAlign.center,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _NavTile extends StatelessWidget {
  final PhosphorIconData icon;
  final String label;
  final String subtitle;
  final VoidCallback onTap;
  const _NavTile({required this.icon, required this.label, required this.subtitle, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context).textTheme;
    final scheme = Theme.of(context).colorScheme;
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: scheme.surface,
          border: Border.all(color: scheme.outline, width: 2),
        ),
        child: Row(children: [
          PhosphorIcon(icon, size: 24, color: scheme.onSurface),
          const SizedBox(width: 16),
          Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(label, style: t.titleLarge?.copyWith(fontWeight: FontWeight.w900, fontSize: 14)),
            Text(subtitle, style: t.bodyMedium?.copyWith(color: AppColors.muted)),
          ])),
          PhosphorIcon(PhosphorIcons.caretRight(PhosphorIconsStyle.bold), size: 18, color: AppColors.muted),
        ]),
      ),
    );
  }
}
