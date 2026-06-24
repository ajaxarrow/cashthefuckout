import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:cashthefuckout/core/database/app_database.dart';
import 'package:cashthefuckout/core/theme/color_preset.dart';
import 'package:cashthefuckout/features/onboarding/presentation/providers/settings_provider.dart';
import 'package:cashthefuckout/features/profile/data/repositories/preset_repository.dart';

final presetRepositoryProvider = Provider(
  (ref) => PresetRepository(ref.watch(appDatabaseProvider)),
);

final customPresetsProvider = StreamProvider<List<ColorPreset>>(
  (ref) => ref.watch(presetRepositoryProvider).watchCustomPresets(),
);

final allPresetsProvider = Provider<List<ColorPreset>>((ref) {
  final custom = ref.watch(customPresetsProvider).valueOrNull ?? [];
  return [...ColorPreset.builtIn, ...custom];
});

final activePresetProvider = Provider<ColorPreset>((ref) {
  final settings = ref.watch(settingsProvider).valueOrNull;
  final id = settings?.selectedPresetId ?? 'default';
  final custom = ref.watch(customPresetsProvider).valueOrNull ?? [];
  return ColorPreset.findById(id, custom: custom) ?? ColorPreset.defaultPreset;
});
