import 'dart:io';
import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'package:uuid/uuid.dart';

part 'app_database.g.dart';

// ── Tables ────────────────────────────────────────────────────────────────────

class BankAccounts extends Table {
  TextColumn get id => text()();
  TextColumn get name => text()();
  TextColumn get icon => text().nullable()();
  TextColumn get color => text().nullable()();
  RealColumn get currentBalance => real().withDefault(const Constant(0))();
  TextColumn get notes => text().nullable()();
  BoolColumn get isArchived => boolean().withDefault(const Constant(false))();
  TextColumn get createdAt => text()();
  TextColumn get updatedAt => text()();
  @override
  Set<Column> get primaryKey => {id};
}

class FundingSourceTypes extends Table {
  TextColumn get id => text()();
  TextColumn get name => text()();
  BoolColumn get isArchived => boolean().withDefault(const Constant(false))();
  TextColumn get createdAt => text()();
  @override
  Set<Column> get primaryKey => {id};
}

class SpendingCategories extends Table {
  TextColumn get id => text()();
  TextColumn get name => text()();
  TextColumn get icon => text().nullable()();
  TextColumn get color => text().nullable()();
  BoolColumn get isArchived => boolean().withDefault(const Constant(false))();
  TextColumn get createdAt => text()();
  @override
  Set<Column> get primaryKey => {id};
}

class SpendingTags extends Table {
  TextColumn get id => text()();
  TextColumn get name => text()();
  TextColumn get color => text().nullable()();
  BoolColumn get isArchived => boolean().withDefault(const Constant(false))();
  TextColumn get createdAt => text()();
  @override
  Set<Column> get primaryKey => {id};
}

class FundingPeriods extends Table {
  TextColumn get id => text()();
  TextColumn get title => text()();
  TextColumn get startDate => text()();
  TextColumn get endDate => text()();
  RealColumn get totalBudget => real()();
  TextColumn get notes => text().nullable()();
  TextColumn get createdAt => text()();
  TextColumn get updatedAt => text()();
  @override
  Set<Column> get primaryKey => {id};
}

class AccountAllocations extends Table {
  TextColumn get id => text()();
  TextColumn get fundingPeriodId =>
      text().references(FundingPeriods, #id)();
  TextColumn get accountId => text().references(BankAccounts, #id)();
  RealColumn get amount => real()();
  TextColumn get createdAt => text()();
  @override
  Set<Column> get primaryKey => {id};
  @override
  Set<List<Column>> get uniqueKeys => [{fundingPeriodId, accountId}];
}

class SpendingPlans extends Table {
  TextColumn get id => text()();
  TextColumn get fundingPeriodId =>
      text().references(FundingPeriods, #id)();
  TextColumn get categoryId =>
      text().references(SpendingCategories, #id)();
  RealColumn get plannedAmount => real()();
  TextColumn get createdAt => text()();
  TextColumn get updatedAt => text()();
  @override
  Set<Column> get primaryKey => {id};
}

class CategoryFundingSources extends Table {
  TextColumn get id => text()();
  TextColumn get spendingPlanId =>
      text().references(SpendingPlans, #id)();
  TextColumn get accountId => text().references(BankAccounts, #id)();
  RealColumn get amount => real()();
  @override
  Set<Column> get primaryKey => {id};
  @override
  Set<List<Column>> get uniqueKeys => [{spendingPlanId, accountId}];
}

enum ExpenseType { oneTime, recurring, installment }

class ExpenseTypeConverter extends TypeConverter<ExpenseType, String> {
  const ExpenseTypeConverter();

  @override
  ExpenseType fromSql(String fromDb) => switch (fromDb) {
        'recurring'   => ExpenseType.recurring,
        'installment' => ExpenseType.installment,
        _             => ExpenseType.oneTime,
      };

  @override
  String toSql(ExpenseType value) => switch (value) {
        ExpenseType.oneTime     => 'one_time',
        ExpenseType.recurring   => 'recurring',
        ExpenseType.installment => 'installment',
      };
}

class Expenses extends Table {
  TextColumn get id => text()();
  RealColumn get amount => real()();
  TextColumn get categoryId =>
      text().references(SpendingCategories, #id)();
  TextColumn get accountId => text().references(BankAccounts, #id)();
  TextColumn get fundingPeriodId =>
      text().references(FundingPeriods, #id)();
  TextColumn get fundingSourceTypeId => text().nullable().references(FundingSourceTypes, #id)();
  TextColumn get notes => text().nullable()();
  TextColumn get receiptImagePath => text().nullable()();
  TextColumn get expenseDate => text()();
  TextColumn get expenseType => text()
      .withDefault(const Constant('one_time'))
      .map(const ExpenseTypeConverter())();
  TextColumn get createdAt => text()();
  TextColumn get updatedAt => text()();
  @override
  Set<Column> get primaryKey => {id};
}

class ExpenseTags extends Table {
  TextColumn get expenseId => text().references(Expenses, #id)();
  TextColumn get tagId => text().references(SpendingTags, #id)();
  @override
  Set<Column> get primaryKey => {expenseId, tagId};
}

class Installments extends Table {
  TextColumn get id => text()();
  TextColumn get expenseId => text().references(Expenses, #id)();
  TextColumn get productName => text()();
  RealColumn get totalPrice => real()();
  RealColumn get downpayment =>
      real().withDefault(const Constant(0))();
  RealColumn get remainingBalance => real()();
  RealColumn get monthlyPayment => real()();
  TextColumn get startDate => text()();
  TextColumn get endDate => text()();
  IntColumn get paymentsMade =>
      integer().withDefault(const Constant(0))();
  IntColumn get totalPayments => integer()();
  BoolColumn get isCompleted =>
      boolean().withDefault(const Constant(false))();
  TextColumn get createdAt => text()();
  @override
  Set<Column> get primaryKey => {id};
}

class UserSettings extends Table {
  TextColumn get key => text()();
  TextColumn get value => text()();
  @override
  Set<Column> get primaryKey => {key};
}

// ── Database ──────────────────────────────────────────────────────────────────

@DriftDatabase(tables: [
  BankAccounts,
  FundingSourceTypes,
  SpendingCategories,
  SpendingTags,
  FundingPeriods,
  AccountAllocations,
  SpendingPlans,
  CategoryFundingSources,
  Expenses,
  ExpenseTags,
  Installments,
  UserSettings,
])
class AppDatabase extends _$AppDatabase {
  AppDatabase() : super(_openConnection());
  AppDatabase.forTesting(super.executor);

  @override
  int get schemaVersion => 1;

  @override
  MigrationStrategy get migration => MigrationStrategy(
        onCreate: (m) async {
          await m.createAll();
          await _seedDefaults();
        },
      );

  Future<void> _seedDefaults() async {
    await transaction(() async {
      final now = DateTime.now().toIso8601String();
      const uuid = Uuid();

      for (final name in [
        'Salary', 'Freelance', 'Side Hustle', 'Bonus',
        'Commission', 'Allowance', 'Found Money', 'Other'
      ]) {
        await into(fundingSourceTypes).insertOnConflictUpdate(FundingSourceTypesCompanion(
          id: Value(uuid.v4()),
          name: Value(name),
          createdAt: Value(now),
        ));
      }

      for (final name in [
        'Savings', 'Investments', 'Groceries', 'Food Delivery',
        'Internet', 'Electricity', 'Water', 'Transportation',
        'Books', 'Luho', 'Miscellaneous', 'Bad Decisions'
      ]) {
        await into(spendingCategories).insertOnConflictUpdate(SpendingCategoriesCompanion(
          id: Value(uuid.v4()),
          name: Value(name),
          createdAt: Value(now),
        ));
      }

      for (final name in [
        'Need', 'Want', 'Budol', 'Impulse Buy',
        'Future Regret', 'Retail Therapy', 'Worth It', 'Emergency'
      ]) {
        await into(spendingTags).insertOnConflictUpdate(SpendingTagsCompanion(
          id: Value(uuid.v4()),
          name: Value(name),
          createdAt: Value(now),
        ));
      }

      await into(userSettings).insertOnConflictUpdate(
        const UserSettingsCompanion(
            key: Value('roast_language'), value: Value('taglish')));
      await into(userSettings).insertOnConflictUpdate(
        const UserSettingsCompanion(
            key: Value('roast_intensity'), value: Value('judgmental')));
    });
  }

  static QueryExecutor _openConnection() {
    return LazyDatabase(() async {
      final dir = await getApplicationDocumentsDirectory();
      return NativeDatabase.createInBackground(
          File(p.join(dir.path, 'cashthefuckout.db')));
    });
  }
}

// ── Global Provider ────────────────────────────────────────────────────────────

final appDatabaseProvider = Provider<AppDatabase>((ref) {
  final db = AppDatabase();
  ref.onDispose(() { db.close().ignore(); });
  return db;
});
