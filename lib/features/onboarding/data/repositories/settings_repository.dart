import 'package:drift/drift.dart';
import 'package:flutter/material.dart';
import 'package:cashthefuckout/core/database/app_database.dart' hide UserSettings;
import 'package:cashthefuckout/features/onboarding/domain/entities/user_settings.dart';

class SettingsRepository {
  final AppDatabase _db;
  const SettingsRepository(this._db);

  Future<UserSettings> load() async {
    final rows = await _db.select(_db.userSettings).get();
    final map = {for (final r in rows) r.key: r.value};
    return UserSettings(
      userName: map['user_name'],
      roastLanguage:  RoastLanguage.values.firstWhere( (l) => l.name == map['roast_language'],  orElse: () => RoastLanguage.taglish),
      roastIntensity: RoastIntensity.values.firstWhere((i) => i.name == map['roast_intensity'], orElse: () => RoastIntensity.judgmental),
      hasSeenTour: map['has_seen_tour'] == 'true',
      guiltTripMode: map['guilt_trip_mode'] == 'true',
      largePurchaseThreshold: double.tryParse(map['large_purchase_threshold'] ?? '') ?? 1500.0,
      showRoasts: map['show_roasts'] != 'false',
      currencySymbol: map['currency_symbol'] ?? '₱',
      themeMode: ThemeMode.values.firstWhere((m) => m.name == map['theme_mode'], orElse: () => ThemeMode.system),
      selectedPresetId: map['selected_preset_id'] ?? 'default',
      allowEditExpense: map['allow_edit_expense'] == 'true',
    );
  }

  Future<void> save(UserSettings s) async {
    await _db.transaction(() async {
      final pairs = <String, String>{
        'roast_language':           s.roastLanguage.name,
        'roast_intensity':          s.roastIntensity.name,
        'has_seen_tour':            s.hasSeenTour.toString(),
        'guilt_trip_mode':          s.guiltTripMode.toString(),
        'large_purchase_threshold': s.largePurchaseThreshold.toString(),
        'show_roasts':              s.showRoasts.toString(),
        'currency_symbol':          s.currencySymbol,
        'theme_mode':               s.themeMode.name,
        'selected_preset_id':       s.selectedPresetId,
        'allow_edit_expense':       s.allowEditExpense.toString(),
      };
      if (s.userName != null) {
        pairs['user_name'] = s.userName!;
      } else {
        await (_db.delete(_db.userSettings)
          ..where((t) => t.key.equals('user_name'))).go();
      }
      for (final e in pairs.entries) {
        await _db.into(_db.userSettings).insertOnConflictUpdate(
          UserSettingsCompanion(key: Value(e.key), value: Value(e.value)),
        );
      }
    });
  }

  Stream<UserSettings> watch() => _db.select(_db.userSettings).watch().asyncMap((_) => load());
}
