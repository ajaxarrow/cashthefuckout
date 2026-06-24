import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';
import 'package:cashthefuckout/core/theme/app_colors.dart';
import 'package:cashthefuckout/core/theme/color_preset.dart';
import 'package:cashthefuckout/core/widgets/brutalist_card.dart';
import 'package:cashthefuckout/features/onboarding/presentation/providers/settings_provider.dart';
import 'package:cashthefuckout/features/profile/presentation/providers/preset_provider.dart';

class PresetManagerScreen extends ConsumerWidget {
  const PresetManagerScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final t = Theme.of(context).textTheme;
    final scheme = Theme.of(context).colorScheme;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final allPresets = ref.watch(allPresetsProvider);
    final activePreset = ref.watch(activePresetProvider);
    final settings = ref.watch(settingsProvider).valueOrNull;

    final builtIns = allPresets.where((p) => p.isBuiltIn).toList();
    final customs = allPresets.where((p) => !p.isBuiltIn).toList();

    Future<void> selectPreset(ColorPreset p) async {
      if (settings == null) return;
      await ref.read(settingsRepositoryProvider).save(
            settings.copyWith(selectedPresetId: p.id),
          );
    }

    Future<void> deleteCustom(ColorPreset p) async {
      final confirmed = await showDialog<bool>(
        context: context,
        builder: (ctx) => AlertDialog(
          title: Text('DELETE "${p.name}"?', style: const TextStyle(fontWeight: FontWeight.w900)),
          content: const Text('This cannot be undone.'),
          actions: [
            TextButton(onPressed: () => Navigator.pop(ctx, false), child: const Text('CANCEL')),
            ElevatedButton(
              onPressed: () => Navigator.pop(ctx, true),
              style: ElevatedButton.styleFrom(backgroundColor: AppColors.danger),
              child: const Text('DELETE'),
            ),
          ],
        ),
      );
      if (confirmed == true) {
        await ref.read(presetRepositoryProvider).deletePreset(p.id);
        if (settings != null && settings.selectedPresetId == p.id) {
          await ref.read(settingsRepositoryProvider).save(
                settings.copyWith(selectedPresetId: 'default'),
              );
        }
      }
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text('COLOR PRESETS'),
        actions: [
          TextButton.icon(
            onPressed: () => context.push('/preset-manager/create'),
            icon: PhosphorIcon(PhosphorIcons.plus(PhosphorIconsStyle.bold), size: 16),
            label: const Text('NEW', style: TextStyle(fontWeight: FontWeight.w900, letterSpacing: 1)),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // ── Active preset preview ─────────────────────────────────────────
          BrutalistCard(
            accentColor: activePreset.isBuiltIn ? AppColors.secondary : AppColors.accent,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(children: [
                  PhosphorIcon(PhosphorIcons.palette(PhosphorIconsStyle.bold), size: 16, color: AppColors.secondary),
                  const SizedBox(width: 8),
                  Text('ACTIVE PRESET', style: t.labelLarge?.copyWith(color: AppColors.muted, letterSpacing: 1.5, fontSize: 10)),
                ]),
                const SizedBox(height: 8),
                Text(activePreset.name, style: t.headlineSmall?.copyWith(fontWeight: FontWeight.w900)),
                const SizedBox(height: 12),
                _ColorStrip(preset: activePreset, isDark: isDark, height: 32),
              ],
            ),
          ),
          const SizedBox(height: 24),

          // ── Built-in presets ──────────────────────────────────────────────
          Text('BUILT-IN PRESETS', style: t.headlineMedium),
          const SizedBox(height: 4),
          Text('READ-ONLY — THESE CANNOT BE EDITED', style: t.bodySmall?.copyWith(color: AppColors.muted, fontSize: 9, letterSpacing: 1)),
          const SizedBox(height: 12),
          ...builtIns.map((p) => Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: _PresetRow(
                  preset: p,
                  isActive: p.id == activePreset.id,
                  isDark: isDark,
                  scheme: scheme,
                  onSelect: () => selectPreset(p),
                ),
              )),

          if (customs.isNotEmpty) ...[
            const SizedBox(height: 24),
            Text('YOUR PRESETS', style: t.headlineMedium),
            const SizedBox(height: 12),
            ...customs.map((p) => Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: _PresetRow(
                    preset: p,
                    isActive: p.id == activePreset.id,
                    isDark: isDark,
                    scheme: scheme,
                    onSelect: () => selectPreset(p),
                    onEdit: () => context.push('/preset-manager/edit/${p.id}'),
                    onDelete: () => deleteCustom(p),
                  ),
                )),
          ],

          const SizedBox(height: 24),
          GestureDetector(
            onTap: () => context.push('/preset-manager/create'),
            child: Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                border: Border.all(color: AppColors.border, width: 2),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  PhosphorIcon(PhosphorIcons.plus(PhosphorIconsStyle.bold), size: 18, color: AppColors.muted),
                  const SizedBox(width: 8),
                  Text('CREATE NEW PRESET', style: t.labelLarge?.copyWith(color: AppColors.muted, letterSpacing: 1.5, fontWeight: FontWeight.w900)),
                ],
              ),
            ),
          ),
          const SizedBox(height: 32),
        ],
      ),
    );
  }
}

class _PresetRow extends StatelessWidget {
  final ColorPreset preset;
  final bool isActive;
  final bool isDark;
  final ColorScheme scheme;
  final VoidCallback onSelect;
  final VoidCallback? onEdit;
  final VoidCallback? onDelete;
  const _PresetRow({
    required this.preset,
    required this.isActive,
    required this.isDark,
    required this.scheme,
    required this.onSelect,
    this.onEdit,
    this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context).textTheme;
    final primary = isDark ? preset.darkPrimary : preset.lightPrimary;

    return GestureDetector(
      onTap: onSelect,
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: scheme.surface,
          border: Border.all(
            color: isActive ? primary : scheme.outline,
            width: isActive ? 2.5 : 1.5,
          ),
        ),
        child: Row(
          children: [
            _ColorStrip(preset: preset, isDark: isDark, width: 48, height: 48),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(preset.name, style: t.titleMedium?.copyWith(fontWeight: FontWeight.w900, fontSize: 13)),
                  if (isActive) ...[
                    const SizedBox(height: 2),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                      color: primary,
                      child: Text('ACTIVE', style: t.labelSmall?.copyWith(color: Colors.white, fontSize: 8, fontWeight: FontWeight.w900, letterSpacing: 1)),
                    ),
                  ],
                ],
              ),
            ),
            if (onEdit != null)
              GestureDetector(
                onTap: onEdit,
                child: Padding(
                  padding: const EdgeInsets.all(8),
                  child: PhosphorIcon(PhosphorIcons.pencilSimple(PhosphorIconsStyle.bold), size: 18, color: AppColors.muted),
                ),
              ),
            if (onDelete != null)
              GestureDetector(
                onTap: onDelete,
                child: Padding(
                  padding: const EdgeInsets.all(8),
                  child: PhosphorIcon(PhosphorIcons.trash(PhosphorIconsStyle.bold), size: 18, color: AppColors.danger),
                ),
              ),
            if (onEdit == null && onDelete == null)
              PhosphorIcon(PhosphorIcons.lockSimple(PhosphorIconsStyle.bold), size: 16, color: AppColors.muted),
          ],
        ),
      ),
    );
  }
}

class _ColorStrip extends StatelessWidget {
  final ColorPreset preset;
  final bool isDark;
  final double? width;
  final double height;
  const _ColorStrip({required this.preset, required this.isDark, this.width, this.height = 24});

  @override
  Widget build(BuildContext context) {
    final primary   = isDark ? preset.darkPrimary   : preset.lightPrimary;
    final secondary = isDark ? preset.darkSecondary : preset.lightSecondary;
    final accent    = isDark ? preset.darkAccent    : preset.lightAccent;
    final scaffold  = isDark
        ? (preset.darkScaffold  ?? const Color(0xFF0D0D0D))
        : (preset.lightScaffold ?? AppColors.background);

    return SizedBox(
      width: width,
      height: height,
      child: Row(children: [
        Expanded(child: Container(color: scaffold)),
        Expanded(child: Container(color: primary)),
        Expanded(child: Container(color: secondary)),
        Expanded(child: Container(color: accent)),
      ]),
    );
  }
}
