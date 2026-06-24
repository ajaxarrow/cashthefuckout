import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:cashthefuckout/core/database/app_database.dart' hide UserSettings;
import 'package:cashthefuckout/features/onboarding/data/repositories/settings_repository.dart';
import 'package:cashthefuckout/features/onboarding/domain/entities/user_settings.dart';

final settingsRepositoryProvider = Provider((ref) => SettingsRepository(ref.watch(appDatabaseProvider)));
final settingsProvider = StreamProvider<UserSettings>((ref) => ref.watch(settingsRepositoryProvider).watch());
