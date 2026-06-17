import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:cashthefuckout/core/theme/app_colors.dart';
import 'package:cashthefuckout/features/onboarding/domain/entities/user_settings.dart';
import 'package:cashthefuckout/features/onboarding/presentation/providers/settings_provider.dart';

class OnboardingScreen extends ConsumerStatefulWidget {
  const OnboardingScreen({super.key});
  @override ConsumerState<OnboardingScreen> createState() => _State();
}

class _State extends ConsumerState<OnboardingScreen> {
  final _nameCtrl = TextEditingController();
  var _lang = RoastLanguage.taglish;
  var _intensity = RoastIntensity.judgmental;
  bool _saving = false;

  @override void dispose() { _nameCtrl.dispose(); super.dispose(); }

  Future<void> _save() async {
    setState(() => _saving = true);
    try {
      final name = _nameCtrl.text.trim();
      await ref.read(settingsRepositoryProvider).save(UserSettings(
        userName: name.isEmpty ? null : name,
        roastLanguage: _lang,
        roastIntensity: _intensity,
      ));
      if (mounted) context.go('/dashboard');
    } catch (_) {
      if (mounted) setState(() => _saving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context).textTheme;
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            const SizedBox(height: 40),
            Text('CASHTHEFUCKOUT', style: t.displayLarge),
            const SizedBox(height: 8),
            Text('Track your money.\nGet roasted for your decisions.', style: t.headlineMedium),
            const SizedBox(height: 40),
            Text('What should we call you?', style: t.titleLarge),
            const SizedBox(height: 8),
            TextField(controller: _nameCtrl, decoration: const InputDecoration(hintText: 'Axl, Boss, Future Millionaire...', border: OutlineInputBorder())),
            const SizedBox(height: 24),
            Text('Roast language', style: t.titleLarge),
            const SizedBox(height: 8),
            _Chips<RoastLanguage>(options: RoastLanguage.values, selected: _lang,
              label: (l) => l.name[0].toUpperCase() + l.name.substring(1),
              onChanged: (l) => setState(() => _lang = l)),
            const SizedBox(height: 24),
            Text('Roast intensity', style: t.titleLarge),
            const SizedBox(height: 8),
            _Chips<RoastIntensity>(options: RoastIntensity.values, selected: _intensity,
              label: (i) => i.name[0].toUpperCase() + i.name.substring(1),
              onChanged: (i) => setState(() => _intensity = i)),
            const SizedBox(height: 40),
            SizedBox(width: double.infinity,
              child: ElevatedButton(onPressed: _saving ? null : _save, child: Text(_saving ? 'Setting up...' : "Let's go"))),
          ]),
        ),
      ),
    );
  }
}

class _Chips<T> extends StatelessWidget {
  final List<T> options; final T selected; final String Function(T) label; final void Function(T) onChanged;
  const _Chips({required this.options, required this.selected, required this.label, required this.onChanged});

  @override
  Widget build(BuildContext context) => Wrap(spacing: 8, children: options.map((o) => FilterChip(
    label: Text(label(o)), selected: o == selected,
    onSelected: (_) => onChanged(o),
    selectedColor: AppColors.primary,
    labelStyle: TextStyle(color: o == selected ? Colors.white : null),
  )).toList());
}
