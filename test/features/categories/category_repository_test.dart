import 'dart:ffi';
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:sqlite3/open.dart';
import 'package:cashthefuckout/core/database/app_database.dart';
import 'package:cashthefuckout/features/categories/data/repositories/category_repository.dart';

void main() {
  setUpAll(() {
    open.overrideFor(OperatingSystem.linux, () => DynamicLibrary.open('libsqlite3.so.0'));
  });

  late AppDatabase db;
  late CategoryRepository repo;

  setUp(() { db = AppDatabase.forTesting(NativeDatabase.memory()); repo = CategoryRepository(db); });
  tearDown(() async => db.close());

  test('creates and retrieves category', () async {
    await repo.create(name: 'Groceries');
    final list = await repo.getAll();
    expect(list.length, 1);
    expect(list.first.name, 'Groceries');
  });

  test('archive hides category from getAll by default', () async {
    final id = await repo.create(name: 'Old Category');
    await repo.archive(id);
    expect(await repo.getAll(), isEmpty);
    expect(await repo.getAll(includeArchived: true), hasLength(1));
  });
}
