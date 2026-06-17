import 'dart:ffi';
import 'dart:io';

import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:sqlite3/open.dart';
import 'package:cashthefuckout/core/database/app_database.dart';

void main() {
  setUpAll(() {
    // On Linux CI, libsqlite3.so (unversioned symlink) may be missing.
    // Fall back to libsqlite3.so.0 which ships with the OS.
    if (Platform.isLinux) {
      open.overrideFor(OperatingSystem.linux, () {
        try {
          return DynamicLibrary.open('libsqlite3.so');
        } catch (_) {
          return DynamicLibrary.open('libsqlite3.so.0');
        }
      });
    }
  });

  late AppDatabase db;

  setUp(() => db = AppDatabase.forTesting(NativeDatabase.memory()));
  tearDown(() async => db.close());

  test('database opens and bank_accounts table exists', () async {
    final now = DateTime.now().toIso8601String();
    await db.into(db.bankAccounts).insert(BankAccountsCompanion(
      id: const Value('acc-1'),
      name: const Value('BPI'),
      currentBalance: const Value(0),
      createdAt: Value(now),
      updatedAt: Value(now),
    ));
    final accounts = await db.select(db.bankAccounts).get();
    expect(accounts.length, 1);
    expect(accounts.first.name, 'BPI');
  });

  test('user settings key-value upsert works', () async {
    await db.into(db.userSettings).insertOnConflictUpdate(
      const UserSettingsCompanion(key: Value('language'), value: Value('taglish')),
    );
    await db.into(db.userSettings).insertOnConflictUpdate(
      const UserSettingsCompanion(key: Value('language'), value: Value('english')),
    );
    final rows = await (db.select(db.userSettings)
          ..where((t) => t.key.equals('language')))
        .get();
    expect(rows.length, 1);
    expect(rows.first.value, 'english');
  });
}
