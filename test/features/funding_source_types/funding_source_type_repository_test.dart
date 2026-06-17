import 'dart:ffi';
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:sqlite3/open.dart';
import 'package:cashthefuckout/core/database/app_database.dart';
import 'package:cashthefuckout/features/funding_source_types/data/repositories/funding_source_type_repository.dart';

void main() {
  setUpAll(() {
    open.overrideFor(OperatingSystem.linux, () => DynamicLibrary.open('libsqlite3.so.0'));
  });

  late AppDatabase db;
  late FundingSourceTypeRepository repo;

  setUp(() { db = AppDatabase.forTesting(NativeDatabase.memory()); repo = FundingSourceTypeRepository(db); });
  tearDown(() async => db.close());

  test('creates and retrieves funding source type', () async {
    await repo.create(name: 'Salary');
    final list = await repo.getAll();
    expect(list.length, 1);
    expect(list.first.name, 'Salary');
  });

  test('archive hides funding source type from getAll by default', () async {
    final id = await repo.create(name: 'Old Source');
    await repo.archive(id);
    expect(await repo.getAll(), isEmpty);
    expect(await repo.getAll(includeArchived: true), hasLength(1));
  });
}
