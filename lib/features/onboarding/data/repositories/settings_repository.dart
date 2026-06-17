import 'package:drift/drift.dart';
import 'package:cashthefuckout/core/database/app_database.dart';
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
    );
  }

  Future<void> save(UserSettings s) async {
    await _db.transaction(() async {
      final pairs = <String, String>{
        'roast_language':  s.roastLanguage.name,
        'roast_intensity': s.roastIntensity.name,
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
