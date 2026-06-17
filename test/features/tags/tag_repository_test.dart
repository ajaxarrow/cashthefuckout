import 'dart:ffi';
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:sqlite3/open.dart';
import 'package:cashthefuckout/core/database/app_database.dart';
import 'package:cashthefuckout/features/tags/data/repositories/tag_repository.dart';

void main() {
  setUpAll(() {
    open.overrideFor(OperatingSystem.linux, () => DynamicLibrary.open('libsqlite3.so.0'));
  });

  late AppDatabase db;
  late TagRepository repo;

  setUp(() { db = AppDatabase.forTesting(NativeDatabase.memory()); repo = TagRepository(db); });
  tearDown(() async => db.close());

  test('creates and retrieves tag', () async {
    await repo.create(name: 'Food');
    final list = await repo.getAll();
    expect(list.length, 1);
    expect(list.first.name, 'Food');
  });

  test('archive hides tag from getAll by default', () async {
    final id = await repo.create(name: 'Old Tag');
    await repo.archive(id);
    expect(await repo.getAll(), isEmpty);
    expect(await repo.getAll(includeArchived: true), hasLength(1));
  });
}
