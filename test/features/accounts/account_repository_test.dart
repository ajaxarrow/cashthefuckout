import 'dart:ffi';
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:sqlite3/open.dart';
import 'package:cashthefuckout/core/database/app_database.dart';
import 'package:cashthefuckout/features/accounts/data/repositories/account_repository.dart';

void main() {
  setUpAll(() {
    open.overrideFor(OperatingSystem.linux, () => DynamicLibrary.open('libsqlite3.so.0'));
  });

  late AppDatabase db;
  late AccountRepository repo;

  setUp(() {
    db = AppDatabase.forTesting(NativeDatabase.memory());
    repo = AccountRepository(db);
  });
  tearDown(() async => db.close());

  test('creates and retrieves account', () async {
    await repo.create(name: 'BPI', currentBalance: 50000);
    final accounts = await repo.getAll();
    expect(accounts.length, 1);
    expect(accounts.first.name, 'BPI');
    expect(accounts.first.currentBalance, 50000);
  });

  test('archive hides account from getAll by default', () async {
    final id = await repo.create(name: 'Old Account', currentBalance: 0);
    await repo.archive(id);
    expect(await repo.getAll(), isEmpty);
    expect(await repo.getAll(includeArchived: true), hasLength(1));
  });

  test('update changes name and notes', () async {
    final id = await repo.create(name: 'BPI', currentBalance: 1000);
    await repo.update(id: id, name: 'BPI Savings', notes: 'Main account');
    final accounts = await repo.getAll();
    expect(accounts.first.name, 'BPI Savings');
    expect(accounts.first.notes, 'Main account');
  });

  test('updateBalance changes current balance', () async {
    final id = await repo.create(name: 'BPI', currentBalance: 1000);
    await repo.updateBalance(id, 5000);
    final accounts = await repo.getAll();
    expect(accounts.first.currentBalance, 5000);
  });
}
