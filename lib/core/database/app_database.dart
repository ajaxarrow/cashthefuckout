import 'dart:io';
import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'package:uuid/uuid.dart';

part 'app_database.g.dart';

// ── Seeded system constants ───────────────────────────────────────────────────

const kPhysicalWalletId = '__physical_wallet__';
const kWithdrawalCategoryId = '__cat_withdrawal__';
const kTxnFeeCategoryId = '__cat_txn_fee__';

// ── Tables ────────────────────────────────────────────────────────────────────

class BankAccounts extends Table {
  TextColumn get id => text()();
  TextColumn get name => text()();
  TextColumn get icon => text().nullable()();
  TextColumn get color => text().nullable()();
  RealColumn get currentBalance => real().withDefault(const Constant(0))();
  TextColumn get notes => text().nullable()();
  BoolColumn get isArchived => boolean().withDefault(const Constant(false))();
  BoolColumn get isSavingsAccount => boolean().withDefault(const Constant(false))();
  IntColumn get sortOrder => integer().withDefault(const Constant(0))();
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
  BoolColumn get isCustom => boolean().withDefault(const Constant(false))();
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
  TextColumn get sourceAccountId => text().nullable()();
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
  BoolColumn get isBalanceCarryover => boolean().withDefault(const Constant(false))();
  BoolColumn get isTransferred => boolean().withDefault(const Constant(false))();
  TextColumn get transferId => text().nullable()();
  TextColumn get createdAt => text()();
  @override
  Set<Column> get primaryKey => {id};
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
  List<Set<Column>> get uniqueKeys => [{spendingPlanId, accountId}];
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
      text().nullable().references(FundingPeriods, #id)();
  TextColumn get fundingSourceTypeId => text().nullable().references(FundingSourceTypes, #id)();
  TextColumn get merchant => text().nullable()();
  TextColumn get notes => text().nullable()();
  TextColumn get receiptImagePath => text().nullable()();
  TextColumn get expenseDate => text()();
  TextColumn get expenseType => text()
      .withDefault(const Constant('one_time'))
      .map(const ExpenseTypeConverter())();
  TextColumn get savingsTargetAccountId => text().nullable()();
  BoolColumn get excludeFromBudget => boolean().withDefault(const Constant(false))();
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

// ── New Tables (schema v2) ────────────────────────────────────────────────────

class Transfers extends Table {
  TextColumn get id => text()();
  TextColumn get transferType => text()(); // 'account' | 'budget'
  TextColumn get fromId => text()();
  TextColumn get toId => text()();
  TextColumn get fromName => text()();
  TextColumn get toName => text()();
  RealColumn get amount => real()();
  TextColumn get notes => text().nullable()();
  TextColumn get transferDate => text()();
  TextColumn get createdAt => text()();
  @override
  Set<Column> get primaryKey => {id};
}

class Debts extends Table {
  TextColumn get id => text()();
  TextColumn get personName => text()();
  RealColumn get amount => real()();
  TextColumn get description => text().nullable()();
  BoolColumn get isOwedByMe => boolean()();
  BoolColumn get isSettled => boolean().withDefault(const Constant(false))();
  TextColumn get dueDate => text().nullable()();
  BoolColumn get isFromBankAccount => boolean().withDefault(const Constant(false))();
  TextColumn get bankAccountId => text().nullable()();
  TextColumn get createdAt => text()();
  TextColumn get updatedAt => text()();
  @override
  Set<Column> get primaryKey => {id};
}

class Investments extends Table {
  TextColumn get id => text()();
  TextColumn get name => text()();
  TextColumn get platform => text().nullable()();
  RealColumn get amountInvested => real()();
  RealColumn get profitEarned => real().withDefault(const Constant(0))();
  TextColumn get notes => text().nullable()();
  TextColumn get startDate => text()();
  TextColumn get createdAt => text()();
  TextColumn get updatedAt => text()();
  @override
  Set<Column> get primaryKey => {id};
}

class SavingsGoals extends Table {
  TextColumn get id => text()();
  TextColumn get title => text()();
  RealColumn get targetAmount => real()();
  RealColumn get currentAmount => real().withDefault(const Constant(0))();
  TextColumn get targetDate => text().nullable()();
  BoolColumn get isCompleted => boolean().withDefault(const Constant(false))();
  TextColumn get notes => text().nullable()();
  TextColumn get createdAt => text()();
  TextColumn get updatedAt => text()();
  @override
  Set<Column> get primaryKey => {id};
}

class CustomColorPresets extends Table {
  TextColumn get id => text()();
  TextColumn get name => text()();
  IntColumn get lightPrimary => integer()();
  IntColumn get lightSecondary => integer()();
  IntColumn get lightAccent => integer()();
  IntColumn get lightScaffold => integer().nullable()();
  IntColumn get lightSurface => integer().nullable()();
  IntColumn get darkPrimary => integer()();
  IntColumn get darkSecondary => integer()();
  IntColumn get darkAccent => integer()();
  IntColumn get darkScaffold => integer().nullable()();
  IntColumn get darkSurface => integer().nullable()();
  TextColumn get createdAt => text()();
  @override
  Set<Column> get primaryKey => {id};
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
  Transfers,
  Debts,
  SavingsGoals,
  Investments,
  CustomColorPresets,
])
class AppDatabase extends _$AppDatabase {
  AppDatabase() : super(_openConnection());
  AppDatabase.forTesting(super.executor);

  @override
  int get schemaVersion => 10;

  @override
  MigrationStrategy get migration => MigrationStrategy(
        onCreate: (m) async {
          await m.createAll();
          await _seedDefaults();
        },
        onUpgrade: (m, from, to) async {
          if (from < 2) {
            await m.createTable(transfers);
            await m.createTable(debts);
            await m.createTable(savingsGoals);
          }
          if (from < 3) {
            await customStatement('ALTER TABLE expenses ADD COLUMN merchant TEXT');
          }
          if (from < 4) {
            await customStatement('ALTER TABLE spending_categories ADD COLUMN is_custom INTEGER NOT NULL DEFAULT 0');
          }
          if (from < 5) {
            await m.alterTable(TableMigration(expenses));
            await customStatement('ALTER TABLE bank_accounts ADD COLUMN is_savings_account INTEGER NOT NULL DEFAULT 0');
            await customStatement('ALTER TABLE account_allocations ADD COLUMN is_balance_carryover INTEGER NOT NULL DEFAULT 0');
          }
          if (from < 6) {
            await m.createTable(investments);
            await customStatement('ALTER TABLE debts ADD COLUMN is_from_bank_account INTEGER NOT NULL DEFAULT 0');
            await customStatement('ALTER TABLE debts ADD COLUMN bank_account_id TEXT');
          }
          if (from < 7) {
            await customStatement('ALTER TABLE bank_accounts ADD COLUMN sort_order INTEGER NOT NULL DEFAULT 0');
            await _seedV7Defaults();
          }
          if (from < 8) {
            await customStatement('ALTER TABLE funding_periods ADD COLUMN source_account_id TEXT');
            // Recreate account_allocations to drop unique(funding_period_id, account_id)
            // and add is_transferred + transfer_id columns
            await customStatement('''
              CREATE TABLE account_allocations_new (
                id TEXT NOT NULL PRIMARY KEY,
                funding_period_id TEXT NOT NULL REFERENCES funding_periods(id),
                account_id TEXT NOT NULL REFERENCES bank_accounts(id),
                amount REAL NOT NULL,
                is_balance_carryover INTEGER NOT NULL DEFAULT 0,
                is_transferred INTEGER NOT NULL DEFAULT 0,
                transfer_id TEXT,
                created_at TEXT NOT NULL
              )
            ''');
            await customStatement(
              'INSERT INTO account_allocations_new '
              'SELECT id, funding_period_id, account_id, amount, is_balance_carryover, 0, NULL, created_at '
              'FROM account_allocations',
            );
            await customStatement('DROP TABLE account_allocations');
            await customStatement('ALTER TABLE account_allocations_new RENAME TO account_allocations');
          }
          if (from < 9) {
            await customStatement('''
              CREATE TABLE IF NOT EXISTS custom_color_presets (
                id TEXT NOT NULL PRIMARY KEY,
                name TEXT NOT NULL,
                light_primary INTEGER NOT NULL,
                light_secondary INTEGER NOT NULL,
                light_accent INTEGER NOT NULL,
                light_scaffold INTEGER,
                light_surface INTEGER,
                dark_primary INTEGER NOT NULL,
                dark_secondary INTEGER NOT NULL,
                dark_accent INTEGER NOT NULL,
                dark_scaffold INTEGER,
                dark_surface INTEGER,
                created_at TEXT NOT NULL
              )
            ''');
          }
          if (from < 10) {
            await customStatement('ALTER TABLE expenses ADD COLUMN exclude_from_budget INTEGER NOT NULL DEFAULT 0');
          }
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
        'Savings', 'Investments', 'Groceries', 'Food Delivery', 'Online Shopping',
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

      await _seedV7Defaults();
    });
  }

  Future<void> _seedV7Defaults() async {
    final now = DateTime.now().toIso8601String();

    await into(bankAccounts).insertOnConflictUpdate(BankAccountsCompanion(
      id: const Value(kPhysicalWalletId),
      name: const Value('Physical Wallet'),
      createdAt: Value(now),
      updatedAt: Value(now),
    ));

    await into(spendingCategories).insertOnConflictUpdate(SpendingCategoriesCompanion(
      id: const Value(kWithdrawalCategoryId),
      name: const Value('Withdrawal'),
      createdAt: Value(now),
    ));

    await into(spendingCategories).insertOnConflictUpdate(SpendingCategoriesCompanion(
      id: const Value(kTxnFeeCategoryId),
      name: const Value('Transaction Fee'),
      createdAt: Value(now),
    ));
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
