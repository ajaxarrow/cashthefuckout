import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:cashthefuckout/core/theme/app_colors.dart';
import 'package:cashthefuckout/features/onboarding/domain/entities/user_settings.dart';
import 'package:cashthefuckout/features/onboarding/presentation/providers/settings_provider.dart';
import 'package:cashthefuckout/core/utils/localized_text.dart';

class OnboardingScreen extends ConsumerStatefulWidget {
  const OnboardingScreen({super.key});
  @override
  ConsumerState<OnboardingScreen> createState() => _State();
}

class _State extends ConsumerState<OnboardingScreen> {
  final _nameCtrl = TextEditingController();
  var _lang = RoastLanguage.taglish;
  var _intensity = RoastIntensity.judgmental;
  bool _saving = false;
  String? _nameError;

  @override
  void dispose() {
    _nameCtrl.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    final name = _nameCtrl.text.trim();
    if (name.isEmpty) {
      setState(() => _nameError = 'YOU NEED A NAME. HOW ELSE WILL WE KNOW WHO TO ROAST?');
      return;
    }
    setState(() { _saving = true; _nameError = null; });
    try {
      await ref.read(settingsRepositoryProvider).save(UserSettings(
        userName: name,
        roastLanguage: _lang,
        roastIntensity: _intensity,
      ));
      if (mounted) context.go('/disclaimer');
    } catch (_) {
      if (mounted) setState(() => _saving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context).textTheme;

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            const SizedBox(height: 32),

            // Brutalist SVG logo
            SizedBox(
              width: MediaQuery.of(context).size.width,
              child: SvgPicture.asset(
                'assets/logo.svg',
                fit: BoxFit.fitWidth,
              ),
            ),
            const SizedBox(height: 32),

            // Divider with text
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: AppColors.dark,
                border: Border(left: BorderSide(color: AppColors.primary, width: 6)),
              ),
              child: LocalizedText(
                'We track the money you pretend you\'re not spending. No sugar coating. Just the truth.',
                style: t.headlineMedium?.copyWith(color: Colors.white),
              ),
            ),
            const SizedBox(height: 40),

            LocalizedText('WHAT DO WE CALL YOU?', style: t.titleLarge?.copyWith(fontWeight: FontWeight.w900, letterSpacing: 1)),
            const SizedBox(height: 8),
            TextField(
              controller: _nameCtrl,
              style: t.titleLarge?.copyWith(fontWeight: FontWeight.w700),
              onChanged: (_) { if (_nameError != null) setState(() => _nameError = null); },
              decoration: const InputDecoration(
                hintText: 'Boss, Gastador, Future Millionaire...',
              ),
            ),
            if (_nameError != null) ...[
              const SizedBox(height: 8),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                decoration: BoxDecoration(
                  color: AppColors.primary,
                  border: Border(left: BorderSide(color: AppColors.dark, width: 5)),
                ),
                child: Text(
                  _nameError!,
                  style: t.labelLarge?.copyWith(
                    color: Colors.white,
                    fontWeight: FontWeight.w900,
                    letterSpacing: 0.5,
                  ),
                ),
              ),
            ],
            const SizedBox(height: 28),

            LocalizedText('ROAST LANGUAGE', style: t.titleLarge?.copyWith(fontWeight: FontWeight.w900, letterSpacing: 1)),
            const SizedBox(height: 10),
            _HardChips<RoastLanguage>(
              options: RoastLanguage.values,
              selected: _lang,
              label: (l) => '${l.label}\n${l.sublabel}',
              onChanged: (l) => setState(() => _lang = l),
            ),
            const SizedBox(height: 28),

            LocalizedText('ROAST INTENSITY', style: t.titleLarge?.copyWith(fontWeight: FontWeight.w900, letterSpacing: 1)),
            const SizedBox(height: 10),
            _HardChips<RoastIntensity>(
              options: RoastIntensity.values,
              selected: _intensity,
              label: (i) => i.name.toUpperCase(),
              onChanged: (i) => setState(() => _intensity = i),
            ),
            const SizedBox(height: 48),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: _saving ? null : _save,
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primary,
                  padding: const EdgeInsets.symmetric(vertical: 20),
                ),
                child: LocalizedText(
                  _saving ? 'SETTING UP YOUR CRIMES...' : "LET'S FUCKING GO!",
                  style: t.titleLarge?.copyWith(color: Colors.white, fontWeight: FontWeight.w900, letterSpacing: 1),
                ),
              ),
            ),
            const SizedBox(height: 24),
          ]),
        ),
      ),
    );
  }
}

class _HardChips<T> extends StatelessWidget {
  final List<T> options;
  final T selected;
  final String Function(T) label;
  final void Function(T) onChanged;

  const _HardChips({
    required this.options,
    required this.selected,
    required this.label,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context).textTheme;
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: options.map((o) {
        final isSelected = o == selected;
        return GestureDetector(
          onTap: () => onChanged(o),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
            decoration: BoxDecoration(
              color: isSelected ? AppColors.dark : AppColors.surface,
              border: Border.all(
                color: isSelected ? AppColors.primary : AppColors.border,
                width: 2,
              ),
            ),
            child: Text(
              label(o),
              style: t.labelLarge?.copyWith(
                color: isSelected ? AppColors.secondary : AppColors.dark,
                fontWeight: FontWeight.w900,
                letterSpacing: 1,
              ),
            ),
          ),
        );
      }).toList(),
    );
  }
}
