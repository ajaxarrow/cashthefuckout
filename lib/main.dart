import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'core/routing/app_router.dart';
import 'core/theme/app_colors.dart';
import 'core/theme/app_theme.dart';
import 'features/onboarding/presentation/providers/settings_provider.dart';
import 'features/profile/presentation/providers/preset_provider.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const ProviderScope(child: _App()));
}

class _App extends ConsumerStatefulWidget {
  const _App();
  @override
  ConsumerState<_App> createState() => _AppState();
}

class _AppState extends ConsumerState<_App> with WidgetsBindingObserver {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangePlatformBrightness() {
    // Force rebuild when OS switches dark/light so AppColors.updateFromPreset runs
    if (mounted) setState(() {});
  }

  Brightness _effectiveBrightness(ThemeMode mode) {
    switch (mode) {
      case ThemeMode.light:
        return Brightness.light;
      case ThemeMode.dark:
        return Brightness.dark;
      case ThemeMode.system:
        return WidgetsBinding.instance.platformDispatcher.platformBrightness;
    }
  }

  @override
  Widget build(BuildContext context) {
    final settings = ref.watch(settingsProvider);
    final themeMode = settings.valueOrNull?.themeMode ?? ThemeMode.system;
    final preset = ref.watch(activePresetProvider);

    // Update AppColors before MaterialApp so every widget that reads
    // AppColors.primary / .secondary / .accent etc. gets the preset values.
    AppColors.updateFromPreset(preset, _effectiveBrightness(themeMode));

    return MaterialApp.router(
      title: 'CashTheFuckOut',
      theme: AppTheme.light(preset),
      darkTheme: AppTheme.dark(preset),
      themeMode: themeMode,
      routerConfig: ref.watch(appRouterProvider),
      debugShowCheckedModeBanner: false,
    );
  }
}
