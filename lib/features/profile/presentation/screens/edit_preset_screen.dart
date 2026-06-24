import 'package:flutter/material.dart';
import 'package:flutter_colorpicker/flutter_colorpicker.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';
import 'package:cashthefuckout/core/theme/app_colors.dart';
import 'package:cashthefuckout/core/theme/color_preset.dart';
import 'package:cashthefuckout/features/profile/presentation/providers/preset_provider.dart';

class EditPresetScreen extends ConsumerStatefulWidget {
  final String? presetId; // null = create new

  const EditPresetScreen({super.key, this.presetId});

  @override
  ConsumerState<EditPresetScreen> createState() => _EditPresetScreenState();
}

class _EditPresetScreenState extends ConsumerState<EditPresetScreen> with SingleTickerProviderStateMixin {
  late TabController _tabCtrl;

  final _nameCtrl = TextEditingController();

  // Light mode colors
  late Color _lightPrimary;
  late Color _lightSecondary;
  late Color _lightAccent;
  Color? _lightScaffold;
  Color? _lightSurface;

  // Dark mode colors
  late Color _darkPrimary;
  late Color _darkSecondary;
  late Color _darkAccent;
  Color? _darkScaffold;
  Color? _darkSurface;

  bool _loaded = false;
  bool _saving = false;

  @override
  void initState() {
    super.initState();
    _tabCtrl = TabController(length: 2, vsync: this);
    _initDefaults();
  }

  void _initDefaults() {
    final d = ColorPreset.defaultPreset;
    _lightPrimary   = d.lightPrimary;
    _lightSecondary = d.lightSecondary;
    _lightAccent    = d.lightAccent;
    _lightScaffold  = d.lightScaffold;
    _lightSurface   = d.lightSurface;
    _darkPrimary    = d.darkPrimary;
    _darkSecondary  = d.darkSecondary;
    _darkAccent     = d.darkAccent;
    _darkScaffold   = d.darkScaffold;
    _darkSurface    = d.darkSurface;
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (!_loaded && widget.presetId != null) {
      final custom = ref.read(customPresetsProvider).valueOrNull ?? [];
      final existing = ColorPreset.findById(widget.presetId!, custom: custom);
      if (existing != null && !existing.isBuiltIn) {
        _nameCtrl.text = existing.name;
        _lightPrimary   = existing.lightPrimary;
        _lightSecondary = existing.lightSecondary;
        _lightAccent    = existing.lightAccent;
        _lightScaffold  = existing.lightScaffold;
        _lightSurface   = existing.lightSurface;
        _darkPrimary    = existing.darkPrimary;
        _darkSecondary  = existing.darkSecondary;
        _darkAccent     = existing.darkAccent;
        _darkScaffold   = existing.darkScaffold;
        _darkSurface    = existing.darkSurface;
        _loaded = true;
        if (mounted) setState(() {});
      }
    }
  }

  @override
  void dispose() {
    _tabCtrl.dispose();
    _nameCtrl.dispose();
    super.dispose();
  }

  ColorPreset _buildPreset() => ColorPreset(
        id: widget.presetId ?? '',
        name: _nameCtrl.text.trim().isEmpty ? 'UNNAMED PRESET' : _nameCtrl.text.trim().toUpperCase(),
        lightPrimary: _lightPrimary,
        lightSecondary: _lightSecondary,
        lightAccent: _lightAccent,
        lightScaffold: _lightScaffold,
        lightSurface: _lightSurface,
        darkPrimary: _darkPrimary,
        darkSecondary: _darkSecondary,
        darkAccent: _darkAccent,
        darkScaffold: _darkScaffold,
        darkSurface: _darkSurface,
      );

  Future<void> _save() async {
    if (_saving) return;
    final name = _nameCtrl.text.trim();
    if (name.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('GIVE IT A NAME FIRST')),
      );
      return;
    }

    setState(() => _saving = true);
    try {
      final repo = ref.read(presetRepositoryProvider);
      final preset = _buildPreset();
      if (widget.presetId == null) {
        await repo.createPreset(preset);
      } else {
        await repo.updatePreset(preset);
      }
      if (mounted) context.pop();
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context).textTheme;
    final isNew = widget.presetId == null;

    return Scaffold(
      appBar: AppBar(
        title: Text(isNew ? 'CREATE PRESET' : 'EDIT PRESET'),
        actions: [
          TextButton(
            onPressed: _saving ? null : _save,
            child: Text(_saving ? 'SAVING...' : 'SAVE',
                style: const TextStyle(fontWeight: FontWeight.w900, letterSpacing: 1)),
          ),
        ],
      ),
      body: Column(
        children: [
          // ── Name input ──────────────────────────────────────────────────
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
            child: TextField(
              controller: _nameCtrl,
              textCapitalization: TextCapitalization.characters,
              style: t.titleLarge?.copyWith(fontWeight: FontWeight.w900),
              decoration: const InputDecoration(
                labelText: 'PRESET NAME',
                hintText: 'e.g. MY DRIP',
              ),
            ),
          ),
          const SizedBox(height: 12),

          // ── Preview strip ───────────────────────────────────────────────
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: _LivePreviewStrip(
              lightPrimary: _lightPrimary,
              lightSecondary: _lightSecondary,
              lightAccent: _lightAccent,
              lightScaffold: _lightScaffold,
              darkPrimary: _darkPrimary,
              darkSecondary: _darkSecondary,
              darkAccent: _darkAccent,
              darkScaffold: _darkScaffold,
            ),
          ),
          const SizedBox(height: 12),

          // ── Tab bar ─────────────────────────────────────────────────────
          Container(
            color: AppColors.dark,
            child: TabBar(
              controller: _tabCtrl,
              indicatorColor: AppColors.secondary,
              labelColor: AppColors.secondary,
              unselectedLabelColor: AppColors.muted,
              labelStyle: t.labelLarge?.copyWith(fontWeight: FontWeight.w900, letterSpacing: 1.5, fontSize: 12),
              tabs: const [
                Tab(text: 'LIGHT MODE'),
                Tab(text: 'DARK MODE'),
              ],
            ),
          ),

          // ── Tab views ───────────────────────────────────────────────────
          Expanded(
            child: TabBarView(
              controller: _tabCtrl,
              children: [
                _ColorColumn(
                  bgLabel: 'BACKGROUND COLOR',
                  bgColor: _lightScaffold,
                  bgDefault: AppColors.background,
                  onBgChanged: (c) => setState(() => _lightScaffold = c),
                  surfaceLabel: 'CARD SURFACE COLOR',
                  surfaceColor: _lightSurface,
                  surfaceDefault: AppColors.surface,
                  onSurfaceChanged: (c) => setState(() => _lightSurface = c),
                  primaryColor: _lightPrimary,
                  onPrimaryChanged: (c) => setState(() => _lightPrimary = c),
                  secondaryColor: _lightSecondary,
                  onSecondaryChanged: (c) => setState(() => _lightSecondary = c),
                  accentColor: _lightAccent,
                  onAccentChanged: (c) => setState(() => _lightAccent = c),
                ),
                _ColorColumn(
                  bgLabel: 'DARK BACKGROUND',
                  bgColor: _darkScaffold,
                  bgDefault: const Color(0xFF0D0D0D),
                  onBgChanged: (c) => setState(() => _darkScaffold = c),
                  surfaceLabel: 'DARK CARD SURFACE',
                  surfaceColor: _darkSurface,
                  surfaceDefault: const Color(0xFF1C1C1C),
                  onSurfaceChanged: (c) => setState(() => _darkSurface = c),
                  primaryColor: _darkPrimary,
                  onPrimaryChanged: (c) => setState(() => _darkPrimary = c),
                  secondaryColor: _darkSecondary,
                  onSecondaryChanged: (c) => setState(() => _darkSecondary = c),
                  accentColor: _darkAccent,
                  onAccentChanged: (c) => setState(() => _darkAccent = c),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ── Live preview strip ─────────────────────────────────────────────────────────

class _LivePreviewStrip extends StatelessWidget {
  final Color lightPrimary, lightSecondary, lightAccent;
  final Color? lightScaffold;
  final Color darkPrimary, darkSecondary, darkAccent;
  final Color? darkScaffold;

  const _LivePreviewStrip({
    required this.lightPrimary, required this.lightSecondary, required this.lightAccent,
    this.lightScaffold,
    required this.darkPrimary, required this.darkSecondary, required this.darkAccent,
    this.darkScaffold,
  });

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context).textTheme;
    return Row(children: [
      Expanded(child: _ModePreview(
        label: 'LIGHT',
        scaffold: lightScaffold ?? AppColors.background,
        primary: lightPrimary,
        secondary: lightSecondary,
        accent: lightAccent,
        textStyle: t,
      )),
      const SizedBox(width: 8),
      Expanded(child: _ModePreview(
        label: 'DARK',
        scaffold: darkScaffold ?? const Color(0xFF0D0D0D),
        primary: darkPrimary,
        secondary: darkSecondary,
        accent: darkAccent,
        textStyle: t,
      )),
    ]);
  }
}

class _ModePreview extends StatelessWidget {
  final String label;
  final Color scaffold, primary, secondary, accent;
  final TextTheme textStyle;
  const _ModePreview({required this.label, required this.scaffold, required this.primary,
      required this.secondary, required this.accent, required this.textStyle});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 56,
      decoration: BoxDecoration(
        color: scaffold,
        border: Border.all(color: AppColors.border, width: 1.5),
      ),
      child: Row(children: [
        Expanded(child: Container(color: primary, alignment: Alignment.center,
            child: Text('P', style: TextStyle(color: Colors.white, fontWeight: FontWeight.w900, fontSize: 12)))),
        Expanded(child: Container(color: secondary, alignment: Alignment.center,
            child: Text('S', style: TextStyle(color: Colors.white, fontWeight: FontWeight.w900, fontSize: 12)))),
        Expanded(child: Container(color: accent, alignment: Alignment.center,
            child: Text('A', style: TextStyle(color: Colors.white, fontWeight: FontWeight.w900, fontSize: 12)))),
        Expanded(child: Container(color: scaffold, alignment: Alignment.center,
            child: Text(label, style: TextStyle(color: primary, fontWeight: FontWeight.w900, fontSize: 9)))),
      ]),
    );
  }
}

// ── Color column ───────────────────────────────────────────────────────────────

class _ColorColumn extends StatelessWidget {
  final String bgLabel;
  final Color? bgColor;
  final Color bgDefault;
  final ValueChanged<Color?> onBgChanged;
  final String surfaceLabel;
  final Color? surfaceColor;
  final Color surfaceDefault;
  final ValueChanged<Color?> onSurfaceChanged;
  final Color primaryColor;
  final ValueChanged<Color> onPrimaryChanged;
  final Color secondaryColor;
  final ValueChanged<Color> onSecondaryChanged;
  final Color accentColor;
  final ValueChanged<Color> onAccentChanged;

  const _ColorColumn({
    required this.bgLabel,
    required this.bgColor,
    required this.bgDefault,
    required this.onBgChanged,
    required this.surfaceLabel,
    required this.surfaceColor,
    required this.surfaceDefault,
    required this.onSurfaceChanged,
    required this.primaryColor,
    required this.onPrimaryChanged,
    required this.secondaryColor,
    required this.onSecondaryChanged,
    required this.accentColor,
    required this.onAccentChanged,
  });

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        _ColorTile(
          label: 'PRIMARY',
          sublabel: 'Main action color — buttons, borders, highlights',
          color: primaryColor,
          nullable: false,
          defaultColor: null,
          onChanged: (c) { if (c != null) onPrimaryChanged(c); },
        ),
        const SizedBox(height: 12),
        _ColorTile(
          label: 'SECONDARY',
          sublabel: 'Supporting accent — badges, labels',
          color: secondaryColor,
          nullable: false,
          defaultColor: null,
          onChanged: (c) { if (c != null) onSecondaryChanged(c); },
        ),
        const SizedBox(height: 12),
        _ColorTile(
          label: 'ACCENT',
          sublabel: 'Highlight / tertiary color',
          color: accentColor,
          nullable: false,
          defaultColor: null,
          onChanged: (c) { if (c != null) onAccentChanged(c); },
        ),
        const SizedBox(height: 12),
        _ColorTile(
          label: bgLabel,
          sublabel: 'Scaffold / screen background',
          color: bgColor ?? bgDefault,
          nullable: true,
          defaultColor: bgDefault,
          isCustom: bgColor != null,
          onChanged: onBgChanged,
        ),
        const SizedBox(height: 12),
        _ColorTile(
          label: surfaceLabel,
          sublabel: 'Card and sheet background',
          color: surfaceColor ?? surfaceDefault,
          nullable: true,
          defaultColor: surfaceDefault,
          isCustom: surfaceColor != null,
          onChanged: onSurfaceChanged,
        ),
        const SizedBox(height: 32),
      ],
    );
  }
}

// ── Individual color tile ──────────────────────────────────────────────────────

class _ColorTile extends StatelessWidget {
  final String label;
  final String sublabel;
  final Color color;
  final bool nullable;
  final Color? defaultColor;
  final bool isCustom;
  final ValueChanged<Color?> onChanged;

  const _ColorTile({
    required this.label,
    required this.sublabel,
    required this.color,
    required this.nullable,
    required this.defaultColor,
    this.isCustom = true,
    required this.onChanged,
  });

  String _hexOf(Color c) =>
      '#${c.toARGB32().toRadixString(16).substring(2).toUpperCase()}';

  void _pickColor(BuildContext context) {
    Color tempColor = color;
    showDialog<void>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(label, style: const TextStyle(fontWeight: FontWeight.w900, letterSpacing: 1)),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ColorPicker(
                pickerColor: tempColor,
                onColorChanged: (c) => tempColor = c,
                enableAlpha: false,
                labelTypes: const [ColorLabelType.hex, ColorLabelType.rgb],
                pickerAreaHeightPercent: 0.6,
              ),
            ],
          ),
        ),
        actions: [
          if (nullable && isCustom)
            TextButton(
              onPressed: () {
                Navigator.pop(ctx);
                onChanged(null);
              },
              child: const Text('RESET TO DEFAULT', style: TextStyle(color: AppColors.muted)),
            ),
          TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('CANCEL')),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(ctx);
              onChanged(tempColor);
            },
            child: const Text('APPLY'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context).textTheme;
    final scheme = Theme.of(context).colorScheme;

    return GestureDetector(
      onTap: () => _pickColor(context),
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: scheme.surface,
          border: Border.all(color: scheme.outline, width: 1.5),
        ),
        child: Row(
          children: [
            Container(
              width: 48,
              height: 48,
              color: color,
              child: nullable && !isCustom
                  ? const Center(child: Icon(Icons.auto_awesome, color: Colors.white54, size: 18))
                  : null,
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(label, style: t.labelLarge?.copyWith(fontWeight: FontWeight.w900, letterSpacing: 1)),
                  const SizedBox(height: 2),
                  Text(sublabel, style: t.bodySmall?.copyWith(color: AppColors.muted, fontSize: 10)),
                  const SizedBox(height: 4),
                  Text(
                    nullable && !isCustom ? 'DEFAULT' : _hexOf(color),
                    style: t.bodySmall?.copyWith(color: AppColors.muted, fontSize: 10, fontWeight: FontWeight.w700, letterSpacing: 1),
                  ),
                ],
              ),
            ),
            PhosphorIcon(PhosphorIcons.pencilSimple(PhosphorIconsStyle.bold), size: 18, color: AppColors.muted),
          ],
        ),
      ),
    );
  }
}
