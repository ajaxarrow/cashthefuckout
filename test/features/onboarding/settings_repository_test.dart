import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:sqlite3/open.dart';
import 'dart:ffi';
import 'package:cashthefuckout/core/database/app_database.dart' hide UserSettings;
import 'package:cashthefuckout/features/onboarding/data/repositories/settings_repository.dart';
import 'package:cashthefuckout/features/onboarding/domain/entities/user_settings.dart';

void main() {
  setUpAll(() {
    open.overrideFor(OperatingSystem.linux, () => DynamicLibrary.open('libsqlite3.so.0'));
  });

  late AppDatabase db;
  late SettingsRepository repo;

  setUp(() { db = AppDatabase.forTesting(NativeDatabase.memory()); repo = SettingsRepository(db); });
  tearDown(() async => db.close());

  test('returns defaults when nothing saved', () async {
    final s = await repo.load();
    expect(s.roastLanguage, RoastLanguage.taglish);
    expect(s.roastIntensity, RoastIntensity.judgmental);
    expect(s.userName, isNull);
  });

  test('saves and reloads userName', () async {
    await repo.save(const UserSettings(userName: 'Axl', roastLanguage: RoastLanguage.taglish, roastIntensity: RoastIntensity.nuclear));
    final s = await repo.load();
    expect(s.userName, 'Axl');
    expect(s.roastIntensity, RoastIntensity.nuclear);
  });

  test('saving with null userName removes previously set name', () async {
    await repo.save(const UserSettings(userName: 'Axl', roastLanguage: RoastLanguage.taglish, roastIntensity: RoastIntensity.judgmental));
    await repo.save(const UserSettings(userName: null, roastLanguage: RoastLanguage.taglish, roastIntensity: RoastIntensity.judgmental));
    final s = await repo.load();
    expect(s.userName, isNull);
  });
}
