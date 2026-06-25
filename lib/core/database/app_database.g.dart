// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class $BankAccountsTable extends BankAccounts
    with TableInfo<$BankAccountsTable, BankAccount> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $BankAccountsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
      'name', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _iconMeta = const VerificationMeta('icon');
  @override
  late final GeneratedColumn<String> icon = GeneratedColumn<String>(
      'icon', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _colorMeta = const VerificationMeta('color');
  @override
  late final GeneratedColumn<String> color = GeneratedColumn<String>(
      'color', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _currentBalanceMeta =
      const VerificationMeta('currentBalance');
  @override
  late final GeneratedColumn<double> currentBalance = GeneratedColumn<double>(
      'current_balance', aliasedName, false,
      type: DriftSqlType.double,
      requiredDuringInsert: false,
      defaultValue: const Constant(0));
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  @override
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
      'notes', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _isArchivedMeta =
      const VerificationMeta('isArchived');
  @override
  late final GeneratedColumn<bool> isArchived = GeneratedColumn<bool>(
      'is_archived', aliasedName, false,
      type: DriftSqlType.bool,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('CHECK ("is_archived" IN (0, 1))'),
      defaultValue: const Constant(false));
  static const VerificationMeta _isSavingsAccountMeta =
      const VerificationMeta('isSavingsAccount');
  @override
  late final GeneratedColumn<bool> isSavingsAccount = GeneratedColumn<bool>(
      'is_savings_account', aliasedName, false,
      type: DriftSqlType.bool,
      requiredDuringInsert: false,
      defaultConstraints: GeneratedColumn.constraintIsAlways(
          'CHECK ("is_savings_account" IN (0, 1))'),
      defaultValue: const Constant(false));
  static const VerificationMeta _sortOrderMeta =
      const VerificationMeta('sortOrder');
  @override
  late final GeneratedColumn<int> sortOrder = GeneratedColumn<int>(
      'sort_order', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultValue: const Constant(0));
  static const VerificationMeta _createdAtMeta =
      const VerificationMeta('createdAt');
  @override
  late final GeneratedColumn<String> createdAt = GeneratedColumn<String>(
      'created_at', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _updatedAtMeta =
      const VerificationMeta('updatedAt');
  @override
  late final GeneratedColumn<String> updatedAt = GeneratedColumn<String>(
      'updated_at', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  @override
  List<GeneratedColumn> get $columns => [
        id,
        name,
        icon,
        color,
        currentBalance,
        notes,
        isArchived,
        isSavingsAccount,
        sortOrder,
        createdAt,
        updatedAt
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'bank_accounts';
  @override
  VerificationContext validateIntegrity(Insertable<BankAccount> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
          _nameMeta, name.isAcceptableOrUnknown(data['name']!, _nameMeta));
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('icon')) {
      context.handle(
          _iconMeta, icon.isAcceptableOrUnknown(data['icon']!, _iconMeta));
    }
    if (data.containsKey('color')) {
      context.handle(
          _colorMeta, color.isAcceptableOrUnknown(data['color']!, _colorMeta));
    }
    if (data.containsKey('current_balance')) {
      context.handle(
          _currentBalanceMeta,
          currentBalance.isAcceptableOrUnknown(
              data['current_balance']!, _currentBalanceMeta));
    }
    if (data.containsKey('notes')) {
      context.handle(
          _notesMeta, notes.isAcceptableOrUnknown(data['notes']!, _notesMeta));
    }
    if (data.containsKey('is_archived')) {
      context.handle(
          _isArchivedMeta,
          isArchived.isAcceptableOrUnknown(
              data['is_archived']!, _isArchivedMeta));
    }
    if (data.containsKey('is_savings_account')) {
      context.handle(
          _isSavingsAccountMeta,
          isSavingsAccount.isAcceptableOrUnknown(
              data['is_savings_account']!, _isSavingsAccountMeta));
    }
    if (data.containsKey('sort_order')) {
      context.handle(_sortOrderMeta,
          sortOrder.isAcceptableOrUnknown(data['sort_order']!, _sortOrderMeta));
    }
    if (data.containsKey('created_at')) {
      context.handle(_createdAtMeta,
          createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta));
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(_updatedAtMeta,
          updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta));
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  BankAccount map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return BankAccount(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      name: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}name'])!,
      icon: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}icon']),
      color: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}color']),
      currentBalance: attachedDatabase.typeMapping.read(
          DriftSqlType.double, data['${effectivePrefix}current_balance'])!,
      notes: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}notes']),
      isArchived: attachedDatabase.typeMapping
          .read(DriftSqlType.bool, data['${effectivePrefix}is_archived'])!,
      isSavingsAccount: attachedDatabase.typeMapping.read(
          DriftSqlType.bool, data['${effectivePrefix}is_savings_account'])!,
      sortOrder: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}sort_order'])!,
      createdAt: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}created_at'])!,
      updatedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}updated_at'])!,
    );
  }

  @override
  $BankAccountsTable createAlias(String alias) {
    return $BankAccountsTable(attachedDatabase, alias);
  }
}

class BankAccount extends DataClass implements Insertable<BankAccount> {
  final String id;
  final String name;
  final String? icon;
  final String? color;
  final double currentBalance;
  final String? notes;
  final bool isArchived;
  final bool isSavingsAccount;
  final int sortOrder;
  final String createdAt;
  final String updatedAt;
  const BankAccount(
      {required this.id,
      required this.name,
      this.icon,
      this.color,
      required this.currentBalance,
      this.notes,
      required this.isArchived,
      required this.isSavingsAccount,
      required this.sortOrder,
      required this.createdAt,
      required this.updatedAt});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['name'] = Variable<String>(name);
    if (!nullToAbsent || icon != null) {
      map['icon'] = Variable<String>(icon);
    }
    if (!nullToAbsent || color != null) {
      map['color'] = Variable<String>(color);
    }
    map['current_balance'] = Variable<double>(currentBalance);
    if (!nullToAbsent || notes != null) {
      map['notes'] = Variable<String>(notes);
    }
    map['is_archived'] = Variable<bool>(isArchived);
    map['is_savings_account'] = Variable<bool>(isSavingsAccount);
    map['sort_order'] = Variable<int>(sortOrder);
    map['created_at'] = Variable<String>(createdAt);
    map['updated_at'] = Variable<String>(updatedAt);
    return map;
  }

  BankAccountsCompanion toCompanion(bool nullToAbsent) {
    return BankAccountsCompanion(
      id: Value(id),
      name: Value(name),
      icon: icon == null && nullToAbsent ? const Value.absent() : Value(icon),
      color:
          color == null && nullToAbsent ? const Value.absent() : Value(color),
      currentBalance: Value(currentBalance),
      notes:
          notes == null && nullToAbsent ? const Value.absent() : Value(notes),
      isArchived: Value(isArchived),
      isSavingsAccount: Value(isSavingsAccount),
      sortOrder: Value(sortOrder),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory BankAccount.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return BankAccount(
      id: serializer.fromJson<String>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      icon: serializer.fromJson<String?>(json['icon']),
      color: serializer.fromJson<String?>(json['color']),
      currentBalance: serializer.fromJson<double>(json['currentBalance']),
      notes: serializer.fromJson<String?>(json['notes']),
      isArchived: serializer.fromJson<bool>(json['isArchived']),
      isSavingsAccount: serializer.fromJson<bool>(json['isSavingsAccount']),
      sortOrder: serializer.fromJson<int>(json['sortOrder']),
      createdAt: serializer.fromJson<String>(json['createdAt']),
      updatedAt: serializer.fromJson<String>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'name': serializer.toJson<String>(name),
      'icon': serializer.toJson<String?>(icon),
      'color': serializer.toJson<String?>(color),
      'currentBalance': serializer.toJson<double>(currentBalance),
      'notes': serializer.toJson<String?>(notes),
      'isArchived': serializer.toJson<bool>(isArchived),
      'isSavingsAccount': serializer.toJson<bool>(isSavingsAccount),
      'sortOrder': serializer.toJson<int>(sortOrder),
      'createdAt': serializer.toJson<String>(createdAt),
      'updatedAt': serializer.toJson<String>(updatedAt),
    };
  }

  BankAccount copyWith(
          {String? id,
          String? name,
          Value<String?> icon = const Value.absent(),
          Value<String?> color = const Value.absent(),
          double? currentBalance,
          Value<String?> notes = const Value.absent(),
          bool? isArchived,
          bool? isSavingsAccount,
          int? sortOrder,
          String? createdAt,
          String? updatedAt}) =>
      BankAccount(
        id: id ?? this.id,
        name: name ?? this.name,
        icon: icon.present ? icon.value : this.icon,
        color: color.present ? color.value : this.color,
        currentBalance: currentBalance ?? this.currentBalance,
        notes: notes.present ? notes.value : this.notes,
        isArchived: isArchived ?? this.isArchived,
        isSavingsAccount: isSavingsAccount ?? this.isSavingsAccount,
        sortOrder: sortOrder ?? this.sortOrder,
        createdAt: createdAt ?? this.createdAt,
        updatedAt: updatedAt ?? this.updatedAt,
      );
  BankAccount copyWithCompanion(BankAccountsCompanion data) {
    return BankAccount(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      icon: data.icon.present ? data.icon.value : this.icon,
      color: data.color.present ? data.color.value : this.color,
      currentBalance: data.currentBalance.present
          ? data.currentBalance.value
          : this.currentBalance,
      notes: data.notes.present ? data.notes.value : this.notes,
      isArchived:
          data.isArchived.present ? data.isArchived.value : this.isArchived,
      isSavingsAccount: data.isSavingsAccount.present
          ? data.isSavingsAccount.value
          : this.isSavingsAccount,
      sortOrder: data.sortOrder.present ? data.sortOrder.value : this.sortOrder,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('BankAccount(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('icon: $icon, ')
          ..write('color: $color, ')
          ..write('currentBalance: $currentBalance, ')
          ..write('notes: $notes, ')
          ..write('isArchived: $isArchived, ')
          ..write('isSavingsAccount: $isSavingsAccount, ')
          ..write('sortOrder: $sortOrder, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, name, icon, color, currentBalance, notes,
      isArchived, isSavingsAccount, sortOrder, createdAt, updatedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is BankAccount &&
          other.id == this.id &&
          other.name == this.name &&
          other.icon == this.icon &&
          other.color == this.color &&
          other.currentBalance == this.currentBalance &&
          other.notes == this.notes &&
          other.isArchived == this.isArchived &&
          other.isSavingsAccount == this.isSavingsAccount &&
          other.sortOrder == this.sortOrder &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class BankAccountsCompanion extends UpdateCompanion<BankAccount> {
  final Value<String> id;
  final Value<String> name;
  final Value<String?> icon;
  final Value<String?> color;
  final Value<double> currentBalance;
  final Value<String?> notes;
  final Value<bool> isArchived;
  final Value<bool> isSavingsAccount;
  final Value<int> sortOrder;
  final Value<String> createdAt;
  final Value<String> updatedAt;
  final Value<int> rowid;
  const BankAccountsCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.icon = const Value.absent(),
    this.color = const Value.absent(),
    this.currentBalance = const Value.absent(),
    this.notes = const Value.absent(),
    this.isArchived = const Value.absent(),
    this.isSavingsAccount = const Value.absent(),
    this.sortOrder = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  BankAccountsCompanion.insert({
    required String id,
    required String name,
    this.icon = const Value.absent(),
    this.color = const Value.absent(),
    this.currentBalance = const Value.absent(),
    this.notes = const Value.absent(),
    this.isArchived = const Value.absent(),
    this.isSavingsAccount = const Value.absent(),
    this.sortOrder = const Value.absent(),
    required String createdAt,
    required String updatedAt,
    this.rowid = const Value.absent(),
  })  : id = Value(id),
        name = Value(name),
        createdAt = Value(createdAt),
        updatedAt = Value(updatedAt);
  static Insertable<BankAccount> custom({
    Expression<String>? id,
    Expression<String>? name,
    Expression<String>? icon,
    Expression<String>? color,
    Expression<double>? currentBalance,
    Expression<String>? notes,
    Expression<bool>? isArchived,
    Expression<bool>? isSavingsAccount,
    Expression<int>? sortOrder,
    Expression<String>? createdAt,
    Expression<String>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (icon != null) 'icon': icon,
      if (color != null) 'color': color,
      if (currentBalance != null) 'current_balance': currentBalance,
      if (notes != null) 'notes': notes,
      if (isArchived != null) 'is_archived': isArchived,
      if (isSavingsAccount != null) 'is_savings_account': isSavingsAccount,
      if (sortOrder != null) 'sort_order': sortOrder,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  BankAccountsCompanion copyWith(
      {Value<String>? id,
      Value<String>? name,
      Value<String?>? icon,
      Value<String?>? color,
      Value<double>? currentBalance,
      Value<String?>? notes,
      Value<bool>? isArchived,
      Value<bool>? isSavingsAccount,
      Value<int>? sortOrder,
      Value<String>? createdAt,
      Value<String>? updatedAt,
      Value<int>? rowid}) {
    return BankAccountsCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      icon: icon ?? this.icon,
      color: color ?? this.color,
      currentBalance: currentBalance ?? this.currentBalance,
      notes: notes ?? this.notes,
      isArchived: isArchived ?? this.isArchived,
      isSavingsAccount: isSavingsAccount ?? this.isSavingsAccount,
      sortOrder: sortOrder ?? this.sortOrder,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (icon.present) {
      map['icon'] = Variable<String>(icon.value);
    }
    if (color.present) {
      map['color'] = Variable<String>(color.value);
    }
    if (currentBalance.present) {
      map['current_balance'] = Variable<double>(currentBalance.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    if (isArchived.present) {
      map['is_archived'] = Variable<bool>(isArchived.value);
    }
    if (isSavingsAccount.present) {
      map['is_savings_account'] = Variable<bool>(isSavingsAccount.value);
    }
    if (sortOrder.present) {
      map['sort_order'] = Variable<int>(sortOrder.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<String>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<String>(updatedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('BankAccountsCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('icon: $icon, ')
          ..write('color: $color, ')
          ..write('currentBalance: $currentBalance, ')
          ..write('notes: $notes, ')
          ..write('isArchived: $isArchived, ')
          ..write('isSavingsAccount: $isSavingsAccount, ')
          ..write('sortOrder: $sortOrder, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $FundingSourceTypesTable extends FundingSourceTypes
    with TableInfo<$FundingSourceTypesTable, FundingSourceType> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $FundingSourceTypesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
      'name', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _isArchivedMeta =
      const VerificationMeta('isArchived');
  @override
  late final GeneratedColumn<bool> isArchived = GeneratedColumn<bool>(
      'is_archived', aliasedName, false,
      type: DriftSqlType.bool,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('CHECK ("is_archived" IN (0, 1))'),
      defaultValue: const Constant(false));
  static const VerificationMeta _createdAtMeta =
      const VerificationMeta('createdAt');
  @override
  late final GeneratedColumn<String> createdAt = GeneratedColumn<String>(
      'created_at', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  @override
  List<GeneratedColumn> get $columns => [id, name, isArchived, createdAt];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'funding_source_types';
  @override
  VerificationContext validateIntegrity(Insertable<FundingSourceType> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
          _nameMeta, name.isAcceptableOrUnknown(data['name']!, _nameMeta));
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('is_archived')) {
      context.handle(
          _isArchivedMeta,
          isArchived.isAcceptableOrUnknown(
              data['is_archived']!, _isArchivedMeta));
    }
    if (data.containsKey('created_at')) {
      context.handle(_createdAtMeta,
          createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta));
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  FundingSourceType map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return FundingSourceType(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      name: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}name'])!,
      isArchived: attachedDatabase.typeMapping
          .read(DriftSqlType.bool, data['${effectivePrefix}is_archived'])!,
      createdAt: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}created_at'])!,
    );
  }

  @override
  $FundingSourceTypesTable createAlias(String alias) {
    return $FundingSourceTypesTable(attachedDatabase, alias);
  }
}

class FundingSourceType extends DataClass
    implements Insertable<FundingSourceType> {
  final String id;
  final String name;
  final bool isArchived;
  final String createdAt;
  const FundingSourceType(
      {required this.id,
      required this.name,
      required this.isArchived,
      required this.createdAt});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['name'] = Variable<String>(name);
    map['is_archived'] = Variable<bool>(isArchived);
    map['created_at'] = Variable<String>(createdAt);
    return map;
  }

  FundingSourceTypesCompanion toCompanion(bool nullToAbsent) {
    return FundingSourceTypesCompanion(
      id: Value(id),
      name: Value(name),
      isArchived: Value(isArchived),
      createdAt: Value(createdAt),
    );
  }

  factory FundingSourceType.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return FundingSourceType(
      id: serializer.fromJson<String>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      isArchived: serializer.fromJson<bool>(json['isArchived']),
      createdAt: serializer.fromJson<String>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'name': serializer.toJson<String>(name),
      'isArchived': serializer.toJson<bool>(isArchived),
      'createdAt': serializer.toJson<String>(createdAt),
    };
  }

  FundingSourceType copyWith(
          {String? id, String? name, bool? isArchived, String? createdAt}) =>
      FundingSourceType(
        id: id ?? this.id,
        name: name ?? this.name,
        isArchived: isArchived ?? this.isArchived,
        createdAt: createdAt ?? this.createdAt,
      );
  FundingSourceType copyWithCompanion(FundingSourceTypesCompanion data) {
    return FundingSourceType(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      isArchived:
          data.isArchived.present ? data.isArchived.value : this.isArchived,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('FundingSourceType(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('isArchived: $isArchived, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, name, isArchived, createdAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is FundingSourceType &&
          other.id == this.id &&
          other.name == this.name &&
          other.isArchived == this.isArchived &&
          other.createdAt == this.createdAt);
}

class FundingSourceTypesCompanion extends UpdateCompanion<FundingSourceType> {
  final Value<String> id;
  final Value<String> name;
  final Value<bool> isArchived;
  final Value<String> createdAt;
  final Value<int> rowid;
  const FundingSourceTypesCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.isArchived = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  FundingSourceTypesCompanion.insert({
    required String id,
    required String name,
    this.isArchived = const Value.absent(),
    required String createdAt,
    this.rowid = const Value.absent(),
  })  : id = Value(id),
        name = Value(name),
        createdAt = Value(createdAt);
  static Insertable<FundingSourceType> custom({
    Expression<String>? id,
    Expression<String>? name,
    Expression<bool>? isArchived,
    Expression<String>? createdAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (isArchived != null) 'is_archived': isArchived,
      if (createdAt != null) 'created_at': createdAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  FundingSourceTypesCompanion copyWith(
      {Value<String>? id,
      Value<String>? name,
      Value<bool>? isArchived,
      Value<String>? createdAt,
      Value<int>? rowid}) {
    return FundingSourceTypesCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      isArchived: isArchived ?? this.isArchived,
      createdAt: createdAt ?? this.createdAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (isArchived.present) {
      map['is_archived'] = Variable<bool>(isArchived.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<String>(createdAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('FundingSourceTypesCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('isArchived: $isArchived, ')
          ..write('createdAt: $createdAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $SpendingCategoriesTable extends SpendingCategories
    with TableInfo<$SpendingCategoriesTable, SpendingCategory> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SpendingCategoriesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
      'name', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _iconMeta = const VerificationMeta('icon');
  @override
  late final GeneratedColumn<String> icon = GeneratedColumn<String>(
      'icon', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _colorMeta = const VerificationMeta('color');
  @override
  late final GeneratedColumn<String> color = GeneratedColumn<String>(
      'color', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _isArchivedMeta =
      const VerificationMeta('isArchived');
  @override
  late final GeneratedColumn<bool> isArchived = GeneratedColumn<bool>(
      'is_archived', aliasedName, false,
      type: DriftSqlType.bool,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('CHECK ("is_archived" IN (0, 1))'),
      defaultValue: const Constant(false));
  static const VerificationMeta _isCustomMeta =
      const VerificationMeta('isCustom');
  @override
  late final GeneratedColumn<bool> isCustom = GeneratedColumn<bool>(
      'is_custom', aliasedName, false,
      type: DriftSqlType.bool,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('CHECK ("is_custom" IN (0, 1))'),
      defaultValue: const Constant(false));
  static const VerificationMeta _createdAtMeta =
      const VerificationMeta('createdAt');
  @override
  late final GeneratedColumn<String> createdAt = GeneratedColumn<String>(
      'created_at', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  @override
  List<GeneratedColumn> get $columns =>
      [id, name, icon, color, isArchived, isCustom, createdAt];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'spending_categories';
  @override
  VerificationContext validateIntegrity(Insertable<SpendingCategory> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
          _nameMeta, name.isAcceptableOrUnknown(data['name']!, _nameMeta));
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('icon')) {
      context.handle(
          _iconMeta, icon.isAcceptableOrUnknown(data['icon']!, _iconMeta));
    }
    if (data.containsKey('color')) {
      context.handle(
          _colorMeta, color.isAcceptableOrUnknown(data['color']!, _colorMeta));
    }
    if (data.containsKey('is_archived')) {
      context.handle(
          _isArchivedMeta,
          isArchived.isAcceptableOrUnknown(
              data['is_archived']!, _isArchivedMeta));
    }
    if (data.containsKey('is_custom')) {
      context.handle(_isCustomMeta,
          isCustom.isAcceptableOrUnknown(data['is_custom']!, _isCustomMeta));
    }
    if (data.containsKey('created_at')) {
      context.handle(_createdAtMeta,
          createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta));
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  SpendingCategory map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SpendingCategory(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      name: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}name'])!,
      icon: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}icon']),
      color: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}color']),
      isArchived: attachedDatabase.typeMapping
          .read(DriftSqlType.bool, data['${effectivePrefix}is_archived'])!,
      isCustom: attachedDatabase.typeMapping
          .read(DriftSqlType.bool, data['${effectivePrefix}is_custom'])!,
      createdAt: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}created_at'])!,
    );
  }

  @override
  $SpendingCategoriesTable createAlias(String alias) {
    return $SpendingCategoriesTable(attachedDatabase, alias);
  }
}

class SpendingCategory extends DataClass
    implements Insertable<SpendingCategory> {
  final String id;
  final String name;
  final String? icon;
  final String? color;
  final bool isArchived;
  final bool isCustom;
  final String createdAt;
  const SpendingCategory(
      {required this.id,
      required this.name,
      this.icon,
      this.color,
      required this.isArchived,
      required this.isCustom,
      required this.createdAt});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['name'] = Variable<String>(name);
    if (!nullToAbsent || icon != null) {
      map['icon'] = Variable<String>(icon);
    }
    if (!nullToAbsent || color != null) {
      map['color'] = Variable<String>(color);
    }
    map['is_archived'] = Variable<bool>(isArchived);
    map['is_custom'] = Variable<bool>(isCustom);
    map['created_at'] = Variable<String>(createdAt);
    return map;
  }

  SpendingCategoriesCompanion toCompanion(bool nullToAbsent) {
    return SpendingCategoriesCompanion(
      id: Value(id),
      name: Value(name),
      icon: icon == null && nullToAbsent ? const Value.absent() : Value(icon),
      color:
          color == null && nullToAbsent ? const Value.absent() : Value(color),
      isArchived: Value(isArchived),
      isCustom: Value(isCustom),
      createdAt: Value(createdAt),
    );
  }

  factory SpendingCategory.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SpendingCategory(
      id: serializer.fromJson<String>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      icon: serializer.fromJson<String?>(json['icon']),
      color: serializer.fromJson<String?>(json['color']),
      isArchived: serializer.fromJson<bool>(json['isArchived']),
      isCustom: serializer.fromJson<bool>(json['isCustom']),
      createdAt: serializer.fromJson<String>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'name': serializer.toJson<String>(name),
      'icon': serializer.toJson<String?>(icon),
      'color': serializer.toJson<String?>(color),
      'isArchived': serializer.toJson<bool>(isArchived),
      'isCustom': serializer.toJson<bool>(isCustom),
      'createdAt': serializer.toJson<String>(createdAt),
    };
  }

  SpendingCategory copyWith(
          {String? id,
          String? name,
          Value<String?> icon = const Value.absent(),
          Value<String?> color = const Value.absent(),
          bool? isArchived,
          bool? isCustom,
          String? createdAt}) =>
      SpendingCategory(
        id: id ?? this.id,
        name: name ?? this.name,
        icon: icon.present ? icon.value : this.icon,
        color: color.present ? color.value : this.color,
        isArchived: isArchived ?? this.isArchived,
        isCustom: isCustom ?? this.isCustom,
        createdAt: createdAt ?? this.createdAt,
      );
  SpendingCategory copyWithCompanion(SpendingCategoriesCompanion data) {
    return SpendingCategory(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      icon: data.icon.present ? data.icon.value : this.icon,
      color: data.color.present ? data.color.value : this.color,
      isArchived:
          data.isArchived.present ? data.isArchived.value : this.isArchived,
      isCustom: data.isCustom.present ? data.isCustom.value : this.isCustom,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SpendingCategory(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('icon: $icon, ')
          ..write('color: $color, ')
          ..write('isArchived: $isArchived, ')
          ..write('isCustom: $isCustom, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, name, icon, color, isArchived, isCustom, createdAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SpendingCategory &&
          other.id == this.id &&
          other.name == this.name &&
          other.icon == this.icon &&
          other.color == this.color &&
          other.isArchived == this.isArchived &&
          other.isCustom == this.isCustom &&
          other.createdAt == this.createdAt);
}

class SpendingCategoriesCompanion extends UpdateCompanion<SpendingCategory> {
  final Value<String> id;
  final Value<String> name;
  final Value<String?> icon;
  final Value<String?> color;
  final Value<bool> isArchived;
  final Value<bool> isCustom;
  final Value<String> createdAt;
  final Value<int> rowid;
  const SpendingCategoriesCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.icon = const Value.absent(),
    this.color = const Value.absent(),
    this.isArchived = const Value.absent(),
    this.isCustom = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  SpendingCategoriesCompanion.insert({
    required String id,
    required String name,
    this.icon = const Value.absent(),
    this.color = const Value.absent(),
    this.isArchived = const Value.absent(),
    this.isCustom = const Value.absent(),
    required String createdAt,
    this.rowid = const Value.absent(),
  })  : id = Value(id),
        name = Value(name),
        createdAt = Value(createdAt);
  static Insertable<SpendingCategory> custom({
    Expression<String>? id,
    Expression<String>? name,
    Expression<String>? icon,
    Expression<String>? color,
    Expression<bool>? isArchived,
    Expression<bool>? isCustom,
    Expression<String>? createdAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (icon != null) 'icon': icon,
      if (color != null) 'color': color,
      if (isArchived != null) 'is_archived': isArchived,
      if (isCustom != null) 'is_custom': isCustom,
      if (createdAt != null) 'created_at': createdAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  SpendingCategoriesCompanion copyWith(
      {Value<String>? id,
      Value<String>? name,
      Value<String?>? icon,
      Value<String?>? color,
      Value<bool>? isArchived,
      Value<bool>? isCustom,
      Value<String>? createdAt,
      Value<int>? rowid}) {
    return SpendingCategoriesCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      icon: icon ?? this.icon,
      color: color ?? this.color,
      isArchived: isArchived ?? this.isArchived,
      isCustom: isCustom ?? this.isCustom,
      createdAt: createdAt ?? this.createdAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (icon.present) {
      map['icon'] = Variable<String>(icon.value);
    }
    if (color.present) {
      map['color'] = Variable<String>(color.value);
    }
    if (isArchived.present) {
      map['is_archived'] = Variable<bool>(isArchived.value);
    }
    if (isCustom.present) {
      map['is_custom'] = Variable<bool>(isCustom.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<String>(createdAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SpendingCategoriesCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('icon: $icon, ')
          ..write('color: $color, ')
          ..write('isArchived: $isArchived, ')
          ..write('isCustom: $isCustom, ')
          ..write('createdAt: $createdAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $SpendingTagsTable extends SpendingTags
    with TableInfo<$SpendingTagsTable, SpendingTag> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SpendingTagsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
      'name', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _colorMeta = const VerificationMeta('color');
  @override
  late final GeneratedColumn<String> color = GeneratedColumn<String>(
      'color', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _isArchivedMeta =
      const VerificationMeta('isArchived');
  @override
  late final GeneratedColumn<bool> isArchived = GeneratedColumn<bool>(
      'is_archived', aliasedName, false,
      type: DriftSqlType.bool,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('CHECK ("is_archived" IN (0, 1))'),
      defaultValue: const Constant(false));
  static const VerificationMeta _createdAtMeta =
      const VerificationMeta('createdAt');
  @override
  late final GeneratedColumn<String> createdAt = GeneratedColumn<String>(
      'created_at', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  @override
  List<GeneratedColumn> get $columns =>
      [id, name, color, isArchived, createdAt];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'spending_tags';
  @override
  VerificationContext validateIntegrity(Insertable<SpendingTag> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
          _nameMeta, name.isAcceptableOrUnknown(data['name']!, _nameMeta));
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('color')) {
      context.handle(
          _colorMeta, color.isAcceptableOrUnknown(data['color']!, _colorMeta));
    }
    if (data.containsKey('is_archived')) {
      context.handle(
          _isArchivedMeta,
          isArchived.isAcceptableOrUnknown(
              data['is_archived']!, _isArchivedMeta));
    }
    if (data.containsKey('created_at')) {
      context.handle(_createdAtMeta,
          createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta));
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  SpendingTag map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SpendingTag(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      name: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}name'])!,
      color: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}color']),
      isArchived: attachedDatabase.typeMapping
          .read(DriftSqlType.bool, data['${effectivePrefix}is_archived'])!,
      createdAt: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}created_at'])!,
    );
  }

  @override
  $SpendingTagsTable createAlias(String alias) {
    return $SpendingTagsTable(attachedDatabase, alias);
  }
}

class SpendingTag extends DataClass implements Insertable<SpendingTag> {
  final String id;
  final String name;
  final String? color;
  final bool isArchived;
  final String createdAt;
  const SpendingTag(
      {required this.id,
      required this.name,
      this.color,
      required this.isArchived,
      required this.createdAt});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['name'] = Variable<String>(name);
    if (!nullToAbsent || color != null) {
      map['color'] = Variable<String>(color);
    }
    map['is_archived'] = Variable<bool>(isArchived);
    map['created_at'] = Variable<String>(createdAt);
    return map;
  }

  SpendingTagsCompanion toCompanion(bool nullToAbsent) {
    return SpendingTagsCompanion(
      id: Value(id),
      name: Value(name),
      color:
          color == null && nullToAbsent ? const Value.absent() : Value(color),
      isArchived: Value(isArchived),
      createdAt: Value(createdAt),
    );
  }

  factory SpendingTag.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SpendingTag(
      id: serializer.fromJson<String>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      color: serializer.fromJson<String?>(json['color']),
      isArchived: serializer.fromJson<bool>(json['isArchived']),
      createdAt: serializer.fromJson<String>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'name': serializer.toJson<String>(name),
      'color': serializer.toJson<String?>(color),
      'isArchived': serializer.toJson<bool>(isArchived),
      'createdAt': serializer.toJson<String>(createdAt),
    };
  }

  SpendingTag copyWith(
          {String? id,
          String? name,
          Value<String?> color = const Value.absent(),
          bool? isArchived,
          String? createdAt}) =>
      SpendingTag(
        id: id ?? this.id,
        name: name ?? this.name,
        color: color.present ? color.value : this.color,
        isArchived: isArchived ?? this.isArchived,
        createdAt: createdAt ?? this.createdAt,
      );
  SpendingTag copyWithCompanion(SpendingTagsCompanion data) {
    return SpendingTag(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      color: data.color.present ? data.color.value : this.color,
      isArchived:
          data.isArchived.present ? data.isArchived.value : this.isArchived,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SpendingTag(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('color: $color, ')
          ..write('isArchived: $isArchived, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, name, color, isArchived, createdAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SpendingTag &&
          other.id == this.id &&
          other.name == this.name &&
          other.color == this.color &&
          other.isArchived == this.isArchived &&
          other.createdAt == this.createdAt);
}

class SpendingTagsCompanion extends UpdateCompanion<SpendingTag> {
  final Value<String> id;
  final Value<String> name;
  final Value<String?> color;
  final Value<bool> isArchived;
  final Value<String> createdAt;
  final Value<int> rowid;
  const SpendingTagsCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.color = const Value.absent(),
    this.isArchived = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  SpendingTagsCompanion.insert({
    required String id,
    required String name,
    this.color = const Value.absent(),
    this.isArchived = const Value.absent(),
    required String createdAt,
    this.rowid = const Value.absent(),
  })  : id = Value(id),
        name = Value(name),
        createdAt = Value(createdAt);
  static Insertable<SpendingTag> custom({
    Expression<String>? id,
    Expression<String>? name,
    Expression<String>? color,
    Expression<bool>? isArchived,
    Expression<String>? createdAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (color != null) 'color': color,
      if (isArchived != null) 'is_archived': isArchived,
      if (createdAt != null) 'created_at': createdAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  SpendingTagsCompanion copyWith(
      {Value<String>? id,
      Value<String>? name,
      Value<String?>? color,
      Value<bool>? isArchived,
      Value<String>? createdAt,
      Value<int>? rowid}) {
    return SpendingTagsCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      color: color ?? this.color,
      isArchived: isArchived ?? this.isArchived,
      createdAt: createdAt ?? this.createdAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (color.present) {
      map['color'] = Variable<String>(color.value);
    }
    if (isArchived.present) {
      map['is_archived'] = Variable<bool>(isArchived.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<String>(createdAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SpendingTagsCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('color: $color, ')
          ..write('isArchived: $isArchived, ')
          ..write('createdAt: $createdAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $FundingPeriodsTable extends FundingPeriods
    with TableInfo<$FundingPeriodsTable, FundingPeriod> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $FundingPeriodsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _titleMeta = const VerificationMeta('title');
  @override
  late final GeneratedColumn<String> title = GeneratedColumn<String>(
      'title', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _startDateMeta =
      const VerificationMeta('startDate');
  @override
  late final GeneratedColumn<String> startDate = GeneratedColumn<String>(
      'start_date', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _endDateMeta =
      const VerificationMeta('endDate');
  @override
  late final GeneratedColumn<String> endDate = GeneratedColumn<String>(
      'end_date', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _totalBudgetMeta =
      const VerificationMeta('totalBudget');
  @override
  late final GeneratedColumn<double> totalBudget = GeneratedColumn<double>(
      'total_budget', aliasedName, false,
      type: DriftSqlType.double, requiredDuringInsert: true);
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  @override
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
      'notes', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _sourceAccountIdMeta =
      const VerificationMeta('sourceAccountId');
  @override
  late final GeneratedColumn<String> sourceAccountId = GeneratedColumn<String>(
      'source_account_id', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _createdAtMeta =
      const VerificationMeta('createdAt');
  @override
  late final GeneratedColumn<String> createdAt = GeneratedColumn<String>(
      'created_at', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _updatedAtMeta =
      const VerificationMeta('updatedAt');
  @override
  late final GeneratedColumn<String> updatedAt = GeneratedColumn<String>(
      'updated_at', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  @override
  List<GeneratedColumn> get $columns => [
        id,
        title,
        startDate,
        endDate,
        totalBudget,
        notes,
        sourceAccountId,
        createdAt,
        updatedAt
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'funding_periods';
  @override
  VerificationContext validateIntegrity(Insertable<FundingPeriod> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('title')) {
      context.handle(
          _titleMeta, title.isAcceptableOrUnknown(data['title']!, _titleMeta));
    } else if (isInserting) {
      context.missing(_titleMeta);
    }
    if (data.containsKey('start_date')) {
      context.handle(_startDateMeta,
          startDate.isAcceptableOrUnknown(data['start_date']!, _startDateMeta));
    } else if (isInserting) {
      context.missing(_startDateMeta);
    }
    if (data.containsKey('end_date')) {
      context.handle(_endDateMeta,
          endDate.isAcceptableOrUnknown(data['end_date']!, _endDateMeta));
    } else if (isInserting) {
      context.missing(_endDateMeta);
    }
    if (data.containsKey('total_budget')) {
      context.handle(
          _totalBudgetMeta,
          totalBudget.isAcceptableOrUnknown(
              data['total_budget']!, _totalBudgetMeta));
    } else if (isInserting) {
      context.missing(_totalBudgetMeta);
    }
    if (data.containsKey('notes')) {
      context.handle(
          _notesMeta, notes.isAcceptableOrUnknown(data['notes']!, _notesMeta));
    }
    if (data.containsKey('source_account_id')) {
      context.handle(
          _sourceAccountIdMeta,
          sourceAccountId.isAcceptableOrUnknown(
              data['source_account_id']!, _sourceAccountIdMeta));
    }
    if (data.containsKey('created_at')) {
      context.handle(_createdAtMeta,
          createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta));
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(_updatedAtMeta,
          updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta));
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  FundingPeriod map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return FundingPeriod(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      title: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}title'])!,
      startDate: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}start_date'])!,
      endDate: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}end_date'])!,
      totalBudget: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}total_budget'])!,
      notes: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}notes']),
      sourceAccountId: attachedDatabase.typeMapping.read(
          DriftSqlType.string, data['${effectivePrefix}source_account_id']),
      createdAt: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}created_at'])!,
      updatedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}updated_at'])!,
    );
  }

  @override
  $FundingPeriodsTable createAlias(String alias) {
    return $FundingPeriodsTable(attachedDatabase, alias);
  }
}

class FundingPeriod extends DataClass implements Insertable<FundingPeriod> {
  final String id;
  final String title;
  final String startDate;
  final String endDate;
  final double totalBudget;
  final String? notes;
  final String? sourceAccountId;
  final String createdAt;
  final String updatedAt;
  const FundingPeriod(
      {required this.id,
      required this.title,
      required this.startDate,
      required this.endDate,
      required this.totalBudget,
      this.notes,
      this.sourceAccountId,
      required this.createdAt,
      required this.updatedAt});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['title'] = Variable<String>(title);
    map['start_date'] = Variable<String>(startDate);
    map['end_date'] = Variable<String>(endDate);
    map['total_budget'] = Variable<double>(totalBudget);
    if (!nullToAbsent || notes != null) {
      map['notes'] = Variable<String>(notes);
    }
    if (!nullToAbsent || sourceAccountId != null) {
      map['source_account_id'] = Variable<String>(sourceAccountId);
    }
    map['created_at'] = Variable<String>(createdAt);
    map['updated_at'] = Variable<String>(updatedAt);
    return map;
  }

  FundingPeriodsCompanion toCompanion(bool nullToAbsent) {
    return FundingPeriodsCompanion(
      id: Value(id),
      title: Value(title),
      startDate: Value(startDate),
      endDate: Value(endDate),
      totalBudget: Value(totalBudget),
      notes:
          notes == null && nullToAbsent ? const Value.absent() : Value(notes),
      sourceAccountId: sourceAccountId == null && nullToAbsent
          ? const Value.absent()
          : Value(sourceAccountId),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory FundingPeriod.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return FundingPeriod(
      id: serializer.fromJson<String>(json['id']),
      title: serializer.fromJson<String>(json['title']),
      startDate: serializer.fromJson<String>(json['startDate']),
      endDate: serializer.fromJson<String>(json['endDate']),
      totalBudget: serializer.fromJson<double>(json['totalBudget']),
      notes: serializer.fromJson<String?>(json['notes']),
      sourceAccountId: serializer.fromJson<String?>(json['sourceAccountId']),
      createdAt: serializer.fromJson<String>(json['createdAt']),
      updatedAt: serializer.fromJson<String>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'title': serializer.toJson<String>(title),
      'startDate': serializer.toJson<String>(startDate),
      'endDate': serializer.toJson<String>(endDate),
      'totalBudget': serializer.toJson<double>(totalBudget),
      'notes': serializer.toJson<String?>(notes),
      'sourceAccountId': serializer.toJson<String?>(sourceAccountId),
      'createdAt': serializer.toJson<String>(createdAt),
      'updatedAt': serializer.toJson<String>(updatedAt),
    };
  }

  FundingPeriod copyWith(
          {String? id,
          String? title,
          String? startDate,
          String? endDate,
          double? totalBudget,
          Value<String?> notes = const Value.absent(),
          Value<String?> sourceAccountId = const Value.absent(),
          String? createdAt,
          String? updatedAt}) =>
      FundingPeriod(
        id: id ?? this.id,
        title: title ?? this.title,
        startDate: startDate ?? this.startDate,
        endDate: endDate ?? this.endDate,
        totalBudget: totalBudget ?? this.totalBudget,
        notes: notes.present ? notes.value : this.notes,
        sourceAccountId: sourceAccountId.present
            ? sourceAccountId.value
            : this.sourceAccountId,
        createdAt: createdAt ?? this.createdAt,
        updatedAt: updatedAt ?? this.updatedAt,
      );
  FundingPeriod copyWithCompanion(FundingPeriodsCompanion data) {
    return FundingPeriod(
      id: data.id.present ? data.id.value : this.id,
      title: data.title.present ? data.title.value : this.title,
      startDate: data.startDate.present ? data.startDate.value : this.startDate,
      endDate: data.endDate.present ? data.endDate.value : this.endDate,
      totalBudget:
          data.totalBudget.present ? data.totalBudget.value : this.totalBudget,
      notes: data.notes.present ? data.notes.value : this.notes,
      sourceAccountId: data.sourceAccountId.present
          ? data.sourceAccountId.value
          : this.sourceAccountId,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('FundingPeriod(')
          ..write('id: $id, ')
          ..write('title: $title, ')
          ..write('startDate: $startDate, ')
          ..write('endDate: $endDate, ')
          ..write('totalBudget: $totalBudget, ')
          ..write('notes: $notes, ')
          ..write('sourceAccountId: $sourceAccountId, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, title, startDate, endDate, totalBudget,
      notes, sourceAccountId, createdAt, updatedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is FundingPeriod &&
          other.id == this.id &&
          other.title == this.title &&
          other.startDate == this.startDate &&
          other.endDate == this.endDate &&
          other.totalBudget == this.totalBudget &&
          other.notes == this.notes &&
          other.sourceAccountId == this.sourceAccountId &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class FundingPeriodsCompanion extends UpdateCompanion<FundingPeriod> {
  final Value<String> id;
  final Value<String> title;
  final Value<String> startDate;
  final Value<String> endDate;
  final Value<double> totalBudget;
  final Value<String?> notes;
  final Value<String?> sourceAccountId;
  final Value<String> createdAt;
  final Value<String> updatedAt;
  final Value<int> rowid;
  const FundingPeriodsCompanion({
    this.id = const Value.absent(),
    this.title = const Value.absent(),
    this.startDate = const Value.absent(),
    this.endDate = const Value.absent(),
    this.totalBudget = const Value.absent(),
    this.notes = const Value.absent(),
    this.sourceAccountId = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  FundingPeriodsCompanion.insert({
    required String id,
    required String title,
    required String startDate,
    required String endDate,
    required double totalBudget,
    this.notes = const Value.absent(),
    this.sourceAccountId = const Value.absent(),
    required String createdAt,
    required String updatedAt,
    this.rowid = const Value.absent(),
  })  : id = Value(id),
        title = Value(title),
        startDate = Value(startDate),
        endDate = Value(endDate),
        totalBudget = Value(totalBudget),
        createdAt = Value(createdAt),
        updatedAt = Value(updatedAt);
  static Insertable<FundingPeriod> custom({
    Expression<String>? id,
    Expression<String>? title,
    Expression<String>? startDate,
    Expression<String>? endDate,
    Expression<double>? totalBudget,
    Expression<String>? notes,
    Expression<String>? sourceAccountId,
    Expression<String>? createdAt,
    Expression<String>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (title != null) 'title': title,
      if (startDate != null) 'start_date': startDate,
      if (endDate != null) 'end_date': endDate,
      if (totalBudget != null) 'total_budget': totalBudget,
      if (notes != null) 'notes': notes,
      if (sourceAccountId != null) 'source_account_id': sourceAccountId,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  FundingPeriodsCompanion copyWith(
      {Value<String>? id,
      Value<String>? title,
      Value<String>? startDate,
      Value<String>? endDate,
      Value<double>? totalBudget,
      Value<String?>? notes,
      Value<String?>? sourceAccountId,
      Value<String>? createdAt,
      Value<String>? updatedAt,
      Value<int>? rowid}) {
    return FundingPeriodsCompanion(
      id: id ?? this.id,
      title: title ?? this.title,
      startDate: startDate ?? this.startDate,
      endDate: endDate ?? this.endDate,
      totalBudget: totalBudget ?? this.totalBudget,
      notes: notes ?? this.notes,
      sourceAccountId: sourceAccountId ?? this.sourceAccountId,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (startDate.present) {
      map['start_date'] = Variable<String>(startDate.value);
    }
    if (endDate.present) {
      map['end_date'] = Variable<String>(endDate.value);
    }
    if (totalBudget.present) {
      map['total_budget'] = Variable<double>(totalBudget.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    if (sourceAccountId.present) {
      map['source_account_id'] = Variable<String>(sourceAccountId.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<String>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<String>(updatedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('FundingPeriodsCompanion(')
          ..write('id: $id, ')
          ..write('title: $title, ')
          ..write('startDate: $startDate, ')
          ..write('endDate: $endDate, ')
          ..write('totalBudget: $totalBudget, ')
          ..write('notes: $notes, ')
          ..write('sourceAccountId: $sourceAccountId, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $AccountAllocationsTable extends AccountAllocations
    with TableInfo<$AccountAllocationsTable, AccountAllocation> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $AccountAllocationsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _fundingPeriodIdMeta =
      const VerificationMeta('fundingPeriodId');
  @override
  late final GeneratedColumn<String> fundingPeriodId = GeneratedColumn<String>(
      'funding_period_id', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: true,
      defaultConstraints: GeneratedColumn.constraintIsAlways(
          'REFERENCES funding_periods (id)'));
  static const VerificationMeta _accountIdMeta =
      const VerificationMeta('accountId');
  @override
  late final GeneratedColumn<String> accountId = GeneratedColumn<String>(
      'account_id', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: true,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('REFERENCES bank_accounts (id)'));
  static const VerificationMeta _amountMeta = const VerificationMeta('amount');
  @override
  late final GeneratedColumn<double> amount = GeneratedColumn<double>(
      'amount', aliasedName, false,
      type: DriftSqlType.double, requiredDuringInsert: true);
  static const VerificationMeta _isBalanceCarryoverMeta =
      const VerificationMeta('isBalanceCarryover');
  @override
  late final GeneratedColumn<bool> isBalanceCarryover = GeneratedColumn<bool>(
      'is_balance_carryover', aliasedName, false,
      type: DriftSqlType.bool,
      requiredDuringInsert: false,
      defaultConstraints: GeneratedColumn.constraintIsAlways(
          'CHECK ("is_balance_carryover" IN (0, 1))'),
      defaultValue: const Constant(false));
  static const VerificationMeta _isTransferredMeta =
      const VerificationMeta('isTransferred');
  @override
  late final GeneratedColumn<bool> isTransferred = GeneratedColumn<bool>(
      'is_transferred', aliasedName, false,
      type: DriftSqlType.bool,
      requiredDuringInsert: false,
      defaultConstraints: GeneratedColumn.constraintIsAlways(
          'CHECK ("is_transferred" IN (0, 1))'),
      defaultValue: const Constant(false));
  static const VerificationMeta _transferIdMeta =
      const VerificationMeta('transferId');
  @override
  late final GeneratedColumn<String> transferId = GeneratedColumn<String>(
      'transfer_id', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _createdAtMeta =
      const VerificationMeta('createdAt');
  @override
  late final GeneratedColumn<String> createdAt = GeneratedColumn<String>(
      'created_at', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  @override
  List<GeneratedColumn> get $columns => [
        id,
        fundingPeriodId,
        accountId,
        amount,
        isBalanceCarryover,
        isTransferred,
        transferId,
        createdAt
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'account_allocations';
  @override
  VerificationContext validateIntegrity(Insertable<AccountAllocation> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('funding_period_id')) {
      context.handle(
          _fundingPeriodIdMeta,
          fundingPeriodId.isAcceptableOrUnknown(
              data['funding_period_id']!, _fundingPeriodIdMeta));
    } else if (isInserting) {
      context.missing(_fundingPeriodIdMeta);
    }
    if (data.containsKey('account_id')) {
      context.handle(_accountIdMeta,
          accountId.isAcceptableOrUnknown(data['account_id']!, _accountIdMeta));
    } else if (isInserting) {
      context.missing(_accountIdMeta);
    }
    if (data.containsKey('amount')) {
      context.handle(_amountMeta,
          amount.isAcceptableOrUnknown(data['amount']!, _amountMeta));
    } else if (isInserting) {
      context.missing(_amountMeta);
    }
    if (data.containsKey('is_balance_carryover')) {
      context.handle(
          _isBalanceCarryoverMeta,
          isBalanceCarryover.isAcceptableOrUnknown(
              data['is_balance_carryover']!, _isBalanceCarryoverMeta));
    }
    if (data.containsKey('is_transferred')) {
      context.handle(
          _isTransferredMeta,
          isTransferred.isAcceptableOrUnknown(
              data['is_transferred']!, _isTransferredMeta));
    }
    if (data.containsKey('transfer_id')) {
      context.handle(
          _transferIdMeta,
          transferId.isAcceptableOrUnknown(
              data['transfer_id']!, _transferIdMeta));
    }
    if (data.containsKey('created_at')) {
      context.handle(_createdAtMeta,
          createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta));
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  AccountAllocation map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return AccountAllocation(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      fundingPeriodId: attachedDatabase.typeMapping.read(
          DriftSqlType.string, data['${effectivePrefix}funding_period_id'])!,
      accountId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}account_id'])!,
      amount: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}amount'])!,
      isBalanceCarryover: attachedDatabase.typeMapping.read(
          DriftSqlType.bool, data['${effectivePrefix}is_balance_carryover'])!,
      isTransferred: attachedDatabase.typeMapping
          .read(DriftSqlType.bool, data['${effectivePrefix}is_transferred'])!,
      transferId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}transfer_id']),
      createdAt: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}created_at'])!,
    );
  }

  @override
  $AccountAllocationsTable createAlias(String alias) {
    return $AccountAllocationsTable(attachedDatabase, alias);
  }
}

class AccountAllocation extends DataClass
    implements Insertable<AccountAllocation> {
  final String id;
  final String fundingPeriodId;
  final String accountId;
  final double amount;
  final bool isBalanceCarryover;
  final bool isTransferred;
  final String? transferId;
  final String createdAt;
  const AccountAllocation(
      {required this.id,
      required this.fundingPeriodId,
      required this.accountId,
      required this.amount,
      required this.isBalanceCarryover,
      required this.isTransferred,
      this.transferId,
      required this.createdAt});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['funding_period_id'] = Variable<String>(fundingPeriodId);
    map['account_id'] = Variable<String>(accountId);
    map['amount'] = Variable<double>(amount);
    map['is_balance_carryover'] = Variable<bool>(isBalanceCarryover);
    map['is_transferred'] = Variable<bool>(isTransferred);
    if (!nullToAbsent || transferId != null) {
      map['transfer_id'] = Variable<String>(transferId);
    }
    map['created_at'] = Variable<String>(createdAt);
    return map;
  }

  AccountAllocationsCompanion toCompanion(bool nullToAbsent) {
    return AccountAllocationsCompanion(
      id: Value(id),
      fundingPeriodId: Value(fundingPeriodId),
      accountId: Value(accountId),
      amount: Value(amount),
      isBalanceCarryover: Value(isBalanceCarryover),
      isTransferred: Value(isTransferred),
      transferId: transferId == null && nullToAbsent
          ? const Value.absent()
          : Value(transferId),
      createdAt: Value(createdAt),
    );
  }

  factory AccountAllocation.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return AccountAllocation(
      id: serializer.fromJson<String>(json['id']),
      fundingPeriodId: serializer.fromJson<String>(json['fundingPeriodId']),
      accountId: serializer.fromJson<String>(json['accountId']),
      amount: serializer.fromJson<double>(json['amount']),
      isBalanceCarryover: serializer.fromJson<bool>(json['isBalanceCarryover']),
      isTransferred: serializer.fromJson<bool>(json['isTransferred']),
      transferId: serializer.fromJson<String?>(json['transferId']),
      createdAt: serializer.fromJson<String>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'fundingPeriodId': serializer.toJson<String>(fundingPeriodId),
      'accountId': serializer.toJson<String>(accountId),
      'amount': serializer.toJson<double>(amount),
      'isBalanceCarryover': serializer.toJson<bool>(isBalanceCarryover),
      'isTransferred': serializer.toJson<bool>(isTransferred),
      'transferId': serializer.toJson<String?>(transferId),
      'createdAt': serializer.toJson<String>(createdAt),
    };
  }

  AccountAllocation copyWith(
          {String? id,
          String? fundingPeriodId,
          String? accountId,
          double? amount,
          bool? isBalanceCarryover,
          bool? isTransferred,
          Value<String?> transferId = const Value.absent(),
          String? createdAt}) =>
      AccountAllocation(
        id: id ?? this.id,
        fundingPeriodId: fundingPeriodId ?? this.fundingPeriodId,
        accountId: accountId ?? this.accountId,
        amount: amount ?? this.amount,
        isBalanceCarryover: isBalanceCarryover ?? this.isBalanceCarryover,
        isTransferred: isTransferred ?? this.isTransferred,
        transferId: transferId.present ? transferId.value : this.transferId,
        createdAt: createdAt ?? this.createdAt,
      );
  AccountAllocation copyWithCompanion(AccountAllocationsCompanion data) {
    return AccountAllocation(
      id: data.id.present ? data.id.value : this.id,
      fundingPeriodId: data.fundingPeriodId.present
          ? data.fundingPeriodId.value
          : this.fundingPeriodId,
      accountId: data.accountId.present ? data.accountId.value : this.accountId,
      amount: data.amount.present ? data.amount.value : this.amount,
      isBalanceCarryover: data.isBalanceCarryover.present
          ? data.isBalanceCarryover.value
          : this.isBalanceCarryover,
      isTransferred: data.isTransferred.present
          ? data.isTransferred.value
          : this.isTransferred,
      transferId:
          data.transferId.present ? data.transferId.value : this.transferId,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('AccountAllocation(')
          ..write('id: $id, ')
          ..write('fundingPeriodId: $fundingPeriodId, ')
          ..write('accountId: $accountId, ')
          ..write('amount: $amount, ')
          ..write('isBalanceCarryover: $isBalanceCarryover, ')
          ..write('isTransferred: $isTransferred, ')
          ..write('transferId: $transferId, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, fundingPeriodId, accountId, amount,
      isBalanceCarryover, isTransferred, transferId, createdAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is AccountAllocation &&
          other.id == this.id &&
          other.fundingPeriodId == this.fundingPeriodId &&
          other.accountId == this.accountId &&
          other.amount == this.amount &&
          other.isBalanceCarryover == this.isBalanceCarryover &&
          other.isTransferred == this.isTransferred &&
          other.transferId == this.transferId &&
          other.createdAt == this.createdAt);
}

class AccountAllocationsCompanion extends UpdateCompanion<AccountAllocation> {
  final Value<String> id;
  final Value<String> fundingPeriodId;
  final Value<String> accountId;
  final Value<double> amount;
  final Value<bool> isBalanceCarryover;
  final Value<bool> isTransferred;
  final Value<String?> transferId;
  final Value<String> createdAt;
  final Value<int> rowid;
  const AccountAllocationsCompanion({
    this.id = const Value.absent(),
    this.fundingPeriodId = const Value.absent(),
    this.accountId = const Value.absent(),
    this.amount = const Value.absent(),
    this.isBalanceCarryover = const Value.absent(),
    this.isTransferred = const Value.absent(),
    this.transferId = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  AccountAllocationsCompanion.insert({
    required String id,
    required String fundingPeriodId,
    required String accountId,
    required double amount,
    this.isBalanceCarryover = const Value.absent(),
    this.isTransferred = const Value.absent(),
    this.transferId = const Value.absent(),
    required String createdAt,
    this.rowid = const Value.absent(),
  })  : id = Value(id),
        fundingPeriodId = Value(fundingPeriodId),
        accountId = Value(accountId),
        amount = Value(amount),
        createdAt = Value(createdAt);
  static Insertable<AccountAllocation> custom({
    Expression<String>? id,
    Expression<String>? fundingPeriodId,
    Expression<String>? accountId,
    Expression<double>? amount,
    Expression<bool>? isBalanceCarryover,
    Expression<bool>? isTransferred,
    Expression<String>? transferId,
    Expression<String>? createdAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (fundingPeriodId != null) 'funding_period_id': fundingPeriodId,
      if (accountId != null) 'account_id': accountId,
      if (amount != null) 'amount': amount,
      if (isBalanceCarryover != null)
        'is_balance_carryover': isBalanceCarryover,
      if (isTransferred != null) 'is_transferred': isTransferred,
      if (transferId != null) 'transfer_id': transferId,
      if (createdAt != null) 'created_at': createdAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  AccountAllocationsCompanion copyWith(
      {Value<String>? id,
      Value<String>? fundingPeriodId,
      Value<String>? accountId,
      Value<double>? amount,
      Value<bool>? isBalanceCarryover,
      Value<bool>? isTransferred,
      Value<String?>? transferId,
      Value<String>? createdAt,
      Value<int>? rowid}) {
    return AccountAllocationsCompanion(
      id: id ?? this.id,
      fundingPeriodId: fundingPeriodId ?? this.fundingPeriodId,
      accountId: accountId ?? this.accountId,
      amount: amount ?? this.amount,
      isBalanceCarryover: isBalanceCarryover ?? this.isBalanceCarryover,
      isTransferred: isTransferred ?? this.isTransferred,
      transferId: transferId ?? this.transferId,
      createdAt: createdAt ?? this.createdAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (fundingPeriodId.present) {
      map['funding_period_id'] = Variable<String>(fundingPeriodId.value);
    }
    if (accountId.present) {
      map['account_id'] = Variable<String>(accountId.value);
    }
    if (amount.present) {
      map['amount'] = Variable<double>(amount.value);
    }
    if (isBalanceCarryover.present) {
      map['is_balance_carryover'] = Variable<bool>(isBalanceCarryover.value);
    }
    if (isTransferred.present) {
      map['is_transferred'] = Variable<bool>(isTransferred.value);
    }
    if (transferId.present) {
      map['transfer_id'] = Variable<String>(transferId.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<String>(createdAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('AccountAllocationsCompanion(')
          ..write('id: $id, ')
          ..write('fundingPeriodId: $fundingPeriodId, ')
          ..write('accountId: $accountId, ')
          ..write('amount: $amount, ')
          ..write('isBalanceCarryover: $isBalanceCarryover, ')
          ..write('isTransferred: $isTransferred, ')
          ..write('transferId: $transferId, ')
          ..write('createdAt: $createdAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $SpendingPlansTable extends SpendingPlans
    with TableInfo<$SpendingPlansTable, SpendingPlan> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SpendingPlansTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _fundingPeriodIdMeta =
      const VerificationMeta('fundingPeriodId');
  @override
  late final GeneratedColumn<String> fundingPeriodId = GeneratedColumn<String>(
      'funding_period_id', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: true,
      defaultConstraints: GeneratedColumn.constraintIsAlways(
          'REFERENCES funding_periods (id)'));
  static const VerificationMeta _categoryIdMeta =
      const VerificationMeta('categoryId');
  @override
  late final GeneratedColumn<String> categoryId = GeneratedColumn<String>(
      'category_id', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: true,
      defaultConstraints: GeneratedColumn.constraintIsAlways(
          'REFERENCES spending_categories (id)'));
  static const VerificationMeta _plannedAmountMeta =
      const VerificationMeta('plannedAmount');
  @override
  late final GeneratedColumn<double> plannedAmount = GeneratedColumn<double>(
      'planned_amount', aliasedName, false,
      type: DriftSqlType.double, requiredDuringInsert: true);
  static const VerificationMeta _createdAtMeta =
      const VerificationMeta('createdAt');
  @override
  late final GeneratedColumn<String> createdAt = GeneratedColumn<String>(
      'created_at', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _updatedAtMeta =
      const VerificationMeta('updatedAt');
  @override
  late final GeneratedColumn<String> updatedAt = GeneratedColumn<String>(
      'updated_at', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  @override
  List<GeneratedColumn> get $columns =>
      [id, fundingPeriodId, categoryId, plannedAmount, createdAt, updatedAt];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'spending_plans';
  @override
  VerificationContext validateIntegrity(Insertable<SpendingPlan> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('funding_period_id')) {
      context.handle(
          _fundingPeriodIdMeta,
          fundingPeriodId.isAcceptableOrUnknown(
              data['funding_period_id']!, _fundingPeriodIdMeta));
    } else if (isInserting) {
      context.missing(_fundingPeriodIdMeta);
    }
    if (data.containsKey('category_id')) {
      context.handle(
          _categoryIdMeta,
          categoryId.isAcceptableOrUnknown(
              data['category_id']!, _categoryIdMeta));
    } else if (isInserting) {
      context.missing(_categoryIdMeta);
    }
    if (data.containsKey('planned_amount')) {
      context.handle(
          _plannedAmountMeta,
          plannedAmount.isAcceptableOrUnknown(
              data['planned_amount']!, _plannedAmountMeta));
    } else if (isInserting) {
      context.missing(_plannedAmountMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(_createdAtMeta,
          createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta));
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(_updatedAtMeta,
          updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta));
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  SpendingPlan map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SpendingPlan(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      fundingPeriodId: attachedDatabase.typeMapping.read(
          DriftSqlType.string, data['${effectivePrefix}funding_period_id'])!,
      categoryId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}category_id'])!,
      plannedAmount: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}planned_amount'])!,
      createdAt: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}created_at'])!,
      updatedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}updated_at'])!,
    );
  }

  @override
  $SpendingPlansTable createAlias(String alias) {
    return $SpendingPlansTable(attachedDatabase, alias);
  }
}

class SpendingPlan extends DataClass implements Insertable<SpendingPlan> {
  final String id;
  final String fundingPeriodId;
  final String categoryId;
  final double plannedAmount;
  final String createdAt;
  final String updatedAt;
  const SpendingPlan(
      {required this.id,
      required this.fundingPeriodId,
      required this.categoryId,
      required this.plannedAmount,
      required this.createdAt,
      required this.updatedAt});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['funding_period_id'] = Variable<String>(fundingPeriodId);
    map['category_id'] = Variable<String>(categoryId);
    map['planned_amount'] = Variable<double>(plannedAmount);
    map['created_at'] = Variable<String>(createdAt);
    map['updated_at'] = Variable<String>(updatedAt);
    return map;
  }

  SpendingPlansCompanion toCompanion(bool nullToAbsent) {
    return SpendingPlansCompanion(
      id: Value(id),
      fundingPeriodId: Value(fundingPeriodId),
      categoryId: Value(categoryId),
      plannedAmount: Value(plannedAmount),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory SpendingPlan.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SpendingPlan(
      id: serializer.fromJson<String>(json['id']),
      fundingPeriodId: serializer.fromJson<String>(json['fundingPeriodId']),
      categoryId: serializer.fromJson<String>(json['categoryId']),
      plannedAmount: serializer.fromJson<double>(json['plannedAmount']),
      createdAt: serializer.fromJson<String>(json['createdAt']),
      updatedAt: serializer.fromJson<String>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'fundingPeriodId': serializer.toJson<String>(fundingPeriodId),
      'categoryId': serializer.toJson<String>(categoryId),
      'plannedAmount': serializer.toJson<double>(plannedAmount),
      'createdAt': serializer.toJson<String>(createdAt),
      'updatedAt': serializer.toJson<String>(updatedAt),
    };
  }

  SpendingPlan copyWith(
          {String? id,
          String? fundingPeriodId,
          String? categoryId,
          double? plannedAmount,
          String? createdAt,
          String? updatedAt}) =>
      SpendingPlan(
        id: id ?? this.id,
        fundingPeriodId: fundingPeriodId ?? this.fundingPeriodId,
        categoryId: categoryId ?? this.categoryId,
        plannedAmount: plannedAmount ?? this.plannedAmount,
        createdAt: createdAt ?? this.createdAt,
        updatedAt: updatedAt ?? this.updatedAt,
      );
  SpendingPlan copyWithCompanion(SpendingPlansCompanion data) {
    return SpendingPlan(
      id: data.id.present ? data.id.value : this.id,
      fundingPeriodId: data.fundingPeriodId.present
          ? data.fundingPeriodId.value
          : this.fundingPeriodId,
      categoryId:
          data.categoryId.present ? data.categoryId.value : this.categoryId,
      plannedAmount: data.plannedAmount.present
          ? data.plannedAmount.value
          : this.plannedAmount,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SpendingPlan(')
          ..write('id: $id, ')
          ..write('fundingPeriodId: $fundingPeriodId, ')
          ..write('categoryId: $categoryId, ')
          ..write('plannedAmount: $plannedAmount, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
      id, fundingPeriodId, categoryId, plannedAmount, createdAt, updatedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SpendingPlan &&
          other.id == this.id &&
          other.fundingPeriodId == this.fundingPeriodId &&
          other.categoryId == this.categoryId &&
          other.plannedAmount == this.plannedAmount &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class SpendingPlansCompanion extends UpdateCompanion<SpendingPlan> {
  final Value<String> id;
  final Value<String> fundingPeriodId;
  final Value<String> categoryId;
  final Value<double> plannedAmount;
  final Value<String> createdAt;
  final Value<String> updatedAt;
  final Value<int> rowid;
  const SpendingPlansCompanion({
    this.id = const Value.absent(),
    this.fundingPeriodId = const Value.absent(),
    this.categoryId = const Value.absent(),
    this.plannedAmount = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  SpendingPlansCompanion.insert({
    required String id,
    required String fundingPeriodId,
    required String categoryId,
    required double plannedAmount,
    required String createdAt,
    required String updatedAt,
    this.rowid = const Value.absent(),
  })  : id = Value(id),
        fundingPeriodId = Value(fundingPeriodId),
        categoryId = Value(categoryId),
        plannedAmount = Value(plannedAmount),
        createdAt = Value(createdAt),
        updatedAt = Value(updatedAt);
  static Insertable<SpendingPlan> custom({
    Expression<String>? id,
    Expression<String>? fundingPeriodId,
    Expression<String>? categoryId,
    Expression<double>? plannedAmount,
    Expression<String>? createdAt,
    Expression<String>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (fundingPeriodId != null) 'funding_period_id': fundingPeriodId,
      if (categoryId != null) 'category_id': categoryId,
      if (plannedAmount != null) 'planned_amount': plannedAmount,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  SpendingPlansCompanion copyWith(
      {Value<String>? id,
      Value<String>? fundingPeriodId,
      Value<String>? categoryId,
      Value<double>? plannedAmount,
      Value<String>? createdAt,
      Value<String>? updatedAt,
      Value<int>? rowid}) {
    return SpendingPlansCompanion(
      id: id ?? this.id,
      fundingPeriodId: fundingPeriodId ?? this.fundingPeriodId,
      categoryId: categoryId ?? this.categoryId,
      plannedAmount: plannedAmount ?? this.plannedAmount,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (fundingPeriodId.present) {
      map['funding_period_id'] = Variable<String>(fundingPeriodId.value);
    }
    if (categoryId.present) {
      map['category_id'] = Variable<String>(categoryId.value);
    }
    if (plannedAmount.present) {
      map['planned_amount'] = Variable<double>(plannedAmount.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<String>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<String>(updatedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SpendingPlansCompanion(')
          ..write('id: $id, ')
          ..write('fundingPeriodId: $fundingPeriodId, ')
          ..write('categoryId: $categoryId, ')
          ..write('plannedAmount: $plannedAmount, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $CategoryFundingSourcesTable extends CategoryFundingSources
    with TableInfo<$CategoryFundingSourcesTable, CategoryFundingSource> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CategoryFundingSourcesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _spendingPlanIdMeta =
      const VerificationMeta('spendingPlanId');
  @override
  late final GeneratedColumn<String> spendingPlanId = GeneratedColumn<String>(
      'spending_plan_id', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: true,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('REFERENCES spending_plans (id)'));
  static const VerificationMeta _accountIdMeta =
      const VerificationMeta('accountId');
  @override
  late final GeneratedColumn<String> accountId = GeneratedColumn<String>(
      'account_id', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: true,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('REFERENCES bank_accounts (id)'));
  static const VerificationMeta _amountMeta = const VerificationMeta('amount');
  @override
  late final GeneratedColumn<double> amount = GeneratedColumn<double>(
      'amount', aliasedName, false,
      type: DriftSqlType.double, requiredDuringInsert: true);
  @override
  List<GeneratedColumn> get $columns => [id, spendingPlanId, accountId, amount];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'category_funding_sources';
  @override
  VerificationContext validateIntegrity(
      Insertable<CategoryFundingSource> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('spending_plan_id')) {
      context.handle(
          _spendingPlanIdMeta,
          spendingPlanId.isAcceptableOrUnknown(
              data['spending_plan_id']!, _spendingPlanIdMeta));
    } else if (isInserting) {
      context.missing(_spendingPlanIdMeta);
    }
    if (data.containsKey('account_id')) {
      context.handle(_accountIdMeta,
          accountId.isAcceptableOrUnknown(data['account_id']!, _accountIdMeta));
    } else if (isInserting) {
      context.missing(_accountIdMeta);
    }
    if (data.containsKey('amount')) {
      context.handle(_amountMeta,
          amount.isAcceptableOrUnknown(data['amount']!, _amountMeta));
    } else if (isInserting) {
      context.missing(_amountMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  List<Set<GeneratedColumn>> get uniqueKeys => [
        {spendingPlanId, accountId},
      ];
  @override
  CategoryFundingSource map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return CategoryFundingSource(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      spendingPlanId: attachedDatabase.typeMapping.read(
          DriftSqlType.string, data['${effectivePrefix}spending_plan_id'])!,
      accountId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}account_id'])!,
      amount: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}amount'])!,
    );
  }

  @override
  $CategoryFundingSourcesTable createAlias(String alias) {
    return $CategoryFundingSourcesTable(attachedDatabase, alias);
  }
}

class CategoryFundingSource extends DataClass
    implements Insertable<CategoryFundingSource> {
  final String id;
  final String spendingPlanId;
  final String accountId;
  final double amount;
  const CategoryFundingSource(
      {required this.id,
      required this.spendingPlanId,
      required this.accountId,
      required this.amount});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['spending_plan_id'] = Variable<String>(spendingPlanId);
    map['account_id'] = Variable<String>(accountId);
    map['amount'] = Variable<double>(amount);
    return map;
  }

  CategoryFundingSourcesCompanion toCompanion(bool nullToAbsent) {
    return CategoryFundingSourcesCompanion(
      id: Value(id),
      spendingPlanId: Value(spendingPlanId),
      accountId: Value(accountId),
      amount: Value(amount),
    );
  }

  factory CategoryFundingSource.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return CategoryFundingSource(
      id: serializer.fromJson<String>(json['id']),
      spendingPlanId: serializer.fromJson<String>(json['spendingPlanId']),
      accountId: serializer.fromJson<String>(json['accountId']),
      amount: serializer.fromJson<double>(json['amount']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'spendingPlanId': serializer.toJson<String>(spendingPlanId),
      'accountId': serializer.toJson<String>(accountId),
      'amount': serializer.toJson<double>(amount),
    };
  }

  CategoryFundingSource copyWith(
          {String? id,
          String? spendingPlanId,
          String? accountId,
          double? amount}) =>
      CategoryFundingSource(
        id: id ?? this.id,
        spendingPlanId: spendingPlanId ?? this.spendingPlanId,
        accountId: accountId ?? this.accountId,
        amount: amount ?? this.amount,
      );
  CategoryFundingSource copyWithCompanion(
      CategoryFundingSourcesCompanion data) {
    return CategoryFundingSource(
      id: data.id.present ? data.id.value : this.id,
      spendingPlanId: data.spendingPlanId.present
          ? data.spendingPlanId.value
          : this.spendingPlanId,
      accountId: data.accountId.present ? data.accountId.value : this.accountId,
      amount: data.amount.present ? data.amount.value : this.amount,
    );
  }

  @override
  String toString() {
    return (StringBuffer('CategoryFundingSource(')
          ..write('id: $id, ')
          ..write('spendingPlanId: $spendingPlanId, ')
          ..write('accountId: $accountId, ')
          ..write('amount: $amount')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, spendingPlanId, accountId, amount);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is CategoryFundingSource &&
          other.id == this.id &&
          other.spendingPlanId == this.spendingPlanId &&
          other.accountId == this.accountId &&
          other.amount == this.amount);
}

class CategoryFundingSourcesCompanion
    extends UpdateCompanion<CategoryFundingSource> {
  final Value<String> id;
  final Value<String> spendingPlanId;
  final Value<String> accountId;
  final Value<double> amount;
  final Value<int> rowid;
  const CategoryFundingSourcesCompanion({
    this.id = const Value.absent(),
    this.spendingPlanId = const Value.absent(),
    this.accountId = const Value.absent(),
    this.amount = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  CategoryFundingSourcesCompanion.insert({
    required String id,
    required String spendingPlanId,
    required String accountId,
    required double amount,
    this.rowid = const Value.absent(),
  })  : id = Value(id),
        spendingPlanId = Value(spendingPlanId),
        accountId = Value(accountId),
        amount = Value(amount);
  static Insertable<CategoryFundingSource> custom({
    Expression<String>? id,
    Expression<String>? spendingPlanId,
    Expression<String>? accountId,
    Expression<double>? amount,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (spendingPlanId != null) 'spending_plan_id': spendingPlanId,
      if (accountId != null) 'account_id': accountId,
      if (amount != null) 'amount': amount,
      if (rowid != null) 'rowid': rowid,
    });
  }

  CategoryFundingSourcesCompanion copyWith(
      {Value<String>? id,
      Value<String>? spendingPlanId,
      Value<String>? accountId,
      Value<double>? amount,
      Value<int>? rowid}) {
    return CategoryFundingSourcesCompanion(
      id: id ?? this.id,
      spendingPlanId: spendingPlanId ?? this.spendingPlanId,
      accountId: accountId ?? this.accountId,
      amount: amount ?? this.amount,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (spendingPlanId.present) {
      map['spending_plan_id'] = Variable<String>(spendingPlanId.value);
    }
    if (accountId.present) {
      map['account_id'] = Variable<String>(accountId.value);
    }
    if (amount.present) {
      map['amount'] = Variable<double>(amount.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('CategoryFundingSourcesCompanion(')
          ..write('id: $id, ')
          ..write('spendingPlanId: $spendingPlanId, ')
          ..write('accountId: $accountId, ')
          ..write('amount: $amount, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $ExpensesTable extends Expenses with TableInfo<$ExpensesTable, Expense> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ExpensesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _amountMeta = const VerificationMeta('amount');
  @override
  late final GeneratedColumn<double> amount = GeneratedColumn<double>(
      'amount', aliasedName, false,
      type: DriftSqlType.double, requiredDuringInsert: true);
  static const VerificationMeta _categoryIdMeta =
      const VerificationMeta('categoryId');
  @override
  late final GeneratedColumn<String> categoryId = GeneratedColumn<String>(
      'category_id', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: true,
      defaultConstraints: GeneratedColumn.constraintIsAlways(
          'REFERENCES spending_categories (id)'));
  static const VerificationMeta _accountIdMeta =
      const VerificationMeta('accountId');
  @override
  late final GeneratedColumn<String> accountId = GeneratedColumn<String>(
      'account_id', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: true,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('REFERENCES bank_accounts (id)'));
  static const VerificationMeta _fundingPeriodIdMeta =
      const VerificationMeta('fundingPeriodId');
  @override
  late final GeneratedColumn<String> fundingPeriodId = GeneratedColumn<String>(
      'funding_period_id', aliasedName, true,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultConstraints: GeneratedColumn.constraintIsAlways(
          'REFERENCES funding_periods (id)'));
  static const VerificationMeta _fundingSourceTypeIdMeta =
      const VerificationMeta('fundingSourceTypeId');
  @override
  late final GeneratedColumn<String> fundingSourceTypeId =
      GeneratedColumn<String>('funding_source_type_id', aliasedName, true,
          type: DriftSqlType.string,
          requiredDuringInsert: false,
          defaultConstraints: GeneratedColumn.constraintIsAlways(
              'REFERENCES funding_source_types (id)'));
  static const VerificationMeta _merchantMeta =
      const VerificationMeta('merchant');
  @override
  late final GeneratedColumn<String> merchant = GeneratedColumn<String>(
      'merchant', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  @override
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
      'notes', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _receiptImagePathMeta =
      const VerificationMeta('receiptImagePath');
  @override
  late final GeneratedColumn<String> receiptImagePath = GeneratedColumn<String>(
      'receipt_image_path', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _expenseDateMeta =
      const VerificationMeta('expenseDate');
  @override
  late final GeneratedColumn<String> expenseDate = GeneratedColumn<String>(
      'expense_date', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _expenseTypeMeta =
      const VerificationMeta('expenseType');
  @override
  late final GeneratedColumnWithTypeConverter<ExpenseType, String> expenseType =
      GeneratedColumn<String>('expense_type', aliasedName, false,
              type: DriftSqlType.string,
              requiredDuringInsert: false,
              defaultValue: const Constant('one_time'))
          .withConverter<ExpenseType>($ExpensesTable.$converterexpenseType);
  static const VerificationMeta _savingsTargetAccountIdMeta =
      const VerificationMeta('savingsTargetAccountId');
  @override
  late final GeneratedColumn<String> savingsTargetAccountId =
      GeneratedColumn<String>('savings_target_account_id', aliasedName, true,
          type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _excludeFromBudgetMeta =
      const VerificationMeta('excludeFromBudget');
  @override
  late final GeneratedColumn<bool> excludeFromBudget = GeneratedColumn<bool>(
      'exclude_from_budget', aliasedName, false,
      type: DriftSqlType.bool,
      requiredDuringInsert: false,
      defaultConstraints: GeneratedColumn.constraintIsAlways(
          'CHECK ("exclude_from_budget" IN (0, 1))'),
      defaultValue: const Constant(false));
  static const VerificationMeta _createdAtMeta =
      const VerificationMeta('createdAt');
  @override
  late final GeneratedColumn<String> createdAt = GeneratedColumn<String>(
      'created_at', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _updatedAtMeta =
      const VerificationMeta('updatedAt');
  @override
  late final GeneratedColumn<String> updatedAt = GeneratedColumn<String>(
      'updated_at', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  @override
  List<GeneratedColumn> get $columns => [
        id,
        amount,
        categoryId,
        accountId,
        fundingPeriodId,
        fundingSourceTypeId,
        merchant,
        notes,
        receiptImagePath,
        expenseDate,
        expenseType,
        savingsTargetAccountId,
        excludeFromBudget,
        createdAt,
        updatedAt
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'expenses';
  @override
  VerificationContext validateIntegrity(Insertable<Expense> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('amount')) {
      context.handle(_amountMeta,
          amount.isAcceptableOrUnknown(data['amount']!, _amountMeta));
    } else if (isInserting) {
      context.missing(_amountMeta);
    }
    if (data.containsKey('category_id')) {
      context.handle(
          _categoryIdMeta,
          categoryId.isAcceptableOrUnknown(
              data['category_id']!, _categoryIdMeta));
    } else if (isInserting) {
      context.missing(_categoryIdMeta);
    }
    if (data.containsKey('account_id')) {
      context.handle(_accountIdMeta,
          accountId.isAcceptableOrUnknown(data['account_id']!, _accountIdMeta));
    } else if (isInserting) {
      context.missing(_accountIdMeta);
    }
    if (data.containsKey('funding_period_id')) {
      context.handle(
          _fundingPeriodIdMeta,
          fundingPeriodId.isAcceptableOrUnknown(
              data['funding_period_id']!, _fundingPeriodIdMeta));
    }
    if (data.containsKey('funding_source_type_id')) {
      context.handle(
          _fundingSourceTypeIdMeta,
          fundingSourceTypeId.isAcceptableOrUnknown(
              data['funding_source_type_id']!, _fundingSourceTypeIdMeta));
    }
    if (data.containsKey('merchant')) {
      context.handle(_merchantMeta,
          merchant.isAcceptableOrUnknown(data['merchant']!, _merchantMeta));
    }
    if (data.containsKey('notes')) {
      context.handle(
          _notesMeta, notes.isAcceptableOrUnknown(data['notes']!, _notesMeta));
    }
    if (data.containsKey('receipt_image_path')) {
      context.handle(
          _receiptImagePathMeta,
          receiptImagePath.isAcceptableOrUnknown(
              data['receipt_image_path']!, _receiptImagePathMeta));
    }
    if (data.containsKey('expense_date')) {
      context.handle(
          _expenseDateMeta,
          expenseDate.isAcceptableOrUnknown(
              data['expense_date']!, _expenseDateMeta));
    } else if (isInserting) {
      context.missing(_expenseDateMeta);
    }
    context.handle(_expenseTypeMeta, const VerificationResult.success());
    if (data.containsKey('savings_target_account_id')) {
      context.handle(
          _savingsTargetAccountIdMeta,
          savingsTargetAccountId.isAcceptableOrUnknown(
              data['savings_target_account_id']!, _savingsTargetAccountIdMeta));
    }
    if (data.containsKey('exclude_from_budget')) {
      context.handle(
          _excludeFromBudgetMeta,
          excludeFromBudget.isAcceptableOrUnknown(
              data['exclude_from_budget']!, _excludeFromBudgetMeta));
    }
    if (data.containsKey('created_at')) {
      context.handle(_createdAtMeta,
          createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta));
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(_updatedAtMeta,
          updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta));
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Expense map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Expense(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      amount: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}amount'])!,
      categoryId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}category_id'])!,
      accountId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}account_id'])!,
      fundingPeriodId: attachedDatabase.typeMapping.read(
          DriftSqlType.string, data['${effectivePrefix}funding_period_id']),
      fundingSourceTypeId: attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}funding_source_type_id']),
      merchant: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}merchant']),
      notes: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}notes']),
      receiptImagePath: attachedDatabase.typeMapping.read(
          DriftSqlType.string, data['${effectivePrefix}receipt_image_path']),
      expenseDate: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}expense_date'])!,
      expenseType: $ExpensesTable.$converterexpenseType.fromSql(attachedDatabase
          .typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}expense_type'])!),
      savingsTargetAccountId: attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}savings_target_account_id']),
      excludeFromBudget: attachedDatabase.typeMapping.read(
          DriftSqlType.bool, data['${effectivePrefix}exclude_from_budget'])!,
      createdAt: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}created_at'])!,
      updatedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}updated_at'])!,
    );
  }

  @override
  $ExpensesTable createAlias(String alias) {
    return $ExpensesTable(attachedDatabase, alias);
  }

  static TypeConverter<ExpenseType, String> $converterexpenseType =
      const ExpenseTypeConverter();
}

class Expense extends DataClass implements Insertable<Expense> {
  final String id;
  final double amount;
  final String categoryId;
  final String accountId;
  final String? fundingPeriodId;
  final String? fundingSourceTypeId;
  final String? merchant;
  final String? notes;
  final String? receiptImagePath;
  final String expenseDate;
  final ExpenseType expenseType;
  final String? savingsTargetAccountId;
  final bool excludeFromBudget;
  final String createdAt;
  final String updatedAt;
  const Expense(
      {required this.id,
      required this.amount,
      required this.categoryId,
      required this.accountId,
      this.fundingPeriodId,
      this.fundingSourceTypeId,
      this.merchant,
      this.notes,
      this.receiptImagePath,
      required this.expenseDate,
      required this.expenseType,
      this.savingsTargetAccountId,
      required this.excludeFromBudget,
      required this.createdAt,
      required this.updatedAt});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['amount'] = Variable<double>(amount);
    map['category_id'] = Variable<String>(categoryId);
    map['account_id'] = Variable<String>(accountId);
    if (!nullToAbsent || fundingPeriodId != null) {
      map['funding_period_id'] = Variable<String>(fundingPeriodId);
    }
    if (!nullToAbsent || fundingSourceTypeId != null) {
      map['funding_source_type_id'] = Variable<String>(fundingSourceTypeId);
    }
    if (!nullToAbsent || merchant != null) {
      map['merchant'] = Variable<String>(merchant);
    }
    if (!nullToAbsent || notes != null) {
      map['notes'] = Variable<String>(notes);
    }
    if (!nullToAbsent || receiptImagePath != null) {
      map['receipt_image_path'] = Variable<String>(receiptImagePath);
    }
    map['expense_date'] = Variable<String>(expenseDate);
    {
      map['expense_type'] = Variable<String>(
          $ExpensesTable.$converterexpenseType.toSql(expenseType));
    }
    if (!nullToAbsent || savingsTargetAccountId != null) {
      map['savings_target_account_id'] =
          Variable<String>(savingsTargetAccountId);
    }
    map['exclude_from_budget'] = Variable<bool>(excludeFromBudget);
    map['created_at'] = Variable<String>(createdAt);
    map['updated_at'] = Variable<String>(updatedAt);
    return map;
  }

  ExpensesCompanion toCompanion(bool nullToAbsent) {
    return ExpensesCompanion(
      id: Value(id),
      amount: Value(amount),
      categoryId: Value(categoryId),
      accountId: Value(accountId),
      fundingPeriodId: fundingPeriodId == null && nullToAbsent
          ? const Value.absent()
          : Value(fundingPeriodId),
      fundingSourceTypeId: fundingSourceTypeId == null && nullToAbsent
          ? const Value.absent()
          : Value(fundingSourceTypeId),
      merchant: merchant == null && nullToAbsent
          ? const Value.absent()
          : Value(merchant),
      notes:
          notes == null && nullToAbsent ? const Value.absent() : Value(notes),
      receiptImagePath: receiptImagePath == null && nullToAbsent
          ? const Value.absent()
          : Value(receiptImagePath),
      expenseDate: Value(expenseDate),
      expenseType: Value(expenseType),
      savingsTargetAccountId: savingsTargetAccountId == null && nullToAbsent
          ? const Value.absent()
          : Value(savingsTargetAccountId),
      excludeFromBudget: Value(excludeFromBudget),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory Expense.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Expense(
      id: serializer.fromJson<String>(json['id']),
      amount: serializer.fromJson<double>(json['amount']),
      categoryId: serializer.fromJson<String>(json['categoryId']),
      accountId: serializer.fromJson<String>(json['accountId']),
      fundingPeriodId: serializer.fromJson<String?>(json['fundingPeriodId']),
      fundingSourceTypeId:
          serializer.fromJson<String?>(json['fundingSourceTypeId']),
      merchant: serializer.fromJson<String?>(json['merchant']),
      notes: serializer.fromJson<String?>(json['notes']),
      receiptImagePath: serializer.fromJson<String?>(json['receiptImagePath']),
      expenseDate: serializer.fromJson<String>(json['expenseDate']),
      expenseType: serializer.fromJson<ExpenseType>(json['expenseType']),
      savingsTargetAccountId:
          serializer.fromJson<String?>(json['savingsTargetAccountId']),
      excludeFromBudget: serializer.fromJson<bool>(json['excludeFromBudget']),
      createdAt: serializer.fromJson<String>(json['createdAt']),
      updatedAt: serializer.fromJson<String>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'amount': serializer.toJson<double>(amount),
      'categoryId': serializer.toJson<String>(categoryId),
      'accountId': serializer.toJson<String>(accountId),
      'fundingPeriodId': serializer.toJson<String?>(fundingPeriodId),
      'fundingSourceTypeId': serializer.toJson<String?>(fundingSourceTypeId),
      'merchant': serializer.toJson<String?>(merchant),
      'notes': serializer.toJson<String?>(notes),
      'receiptImagePath': serializer.toJson<String?>(receiptImagePath),
      'expenseDate': serializer.toJson<String>(expenseDate),
      'expenseType': serializer.toJson<ExpenseType>(expenseType),
      'savingsTargetAccountId':
          serializer.toJson<String?>(savingsTargetAccountId),
      'excludeFromBudget': serializer.toJson<bool>(excludeFromBudget),
      'createdAt': serializer.toJson<String>(createdAt),
      'updatedAt': serializer.toJson<String>(updatedAt),
    };
  }

  Expense copyWith(
          {String? id,
          double? amount,
          String? categoryId,
          String? accountId,
          Value<String?> fundingPeriodId = const Value.absent(),
          Value<String?> fundingSourceTypeId = const Value.absent(),
          Value<String?> merchant = const Value.absent(),
          Value<String?> notes = const Value.absent(),
          Value<String?> receiptImagePath = const Value.absent(),
          String? expenseDate,
          ExpenseType? expenseType,
          Value<String?> savingsTargetAccountId = const Value.absent(),
          bool? excludeFromBudget,
          String? createdAt,
          String? updatedAt}) =>
      Expense(
        id: id ?? this.id,
        amount: amount ?? this.amount,
        categoryId: categoryId ?? this.categoryId,
        accountId: accountId ?? this.accountId,
        fundingPeriodId: fundingPeriodId.present
            ? fundingPeriodId.value
            : this.fundingPeriodId,
        fundingSourceTypeId: fundingSourceTypeId.present
            ? fundingSourceTypeId.value
            : this.fundingSourceTypeId,
        merchant: merchant.present ? merchant.value : this.merchant,
        notes: notes.present ? notes.value : this.notes,
        receiptImagePath: receiptImagePath.present
            ? receiptImagePath.value
            : this.receiptImagePath,
        expenseDate: expenseDate ?? this.expenseDate,
        expenseType: expenseType ?? this.expenseType,
        savingsTargetAccountId: savingsTargetAccountId.present
            ? savingsTargetAccountId.value
            : this.savingsTargetAccountId,
        excludeFromBudget: excludeFromBudget ?? this.excludeFromBudget,
        createdAt: createdAt ?? this.createdAt,
        updatedAt: updatedAt ?? this.updatedAt,
      );
  Expense copyWithCompanion(ExpensesCompanion data) {
    return Expense(
      id: data.id.present ? data.id.value : this.id,
      amount: data.amount.present ? data.amount.value : this.amount,
      categoryId:
          data.categoryId.present ? data.categoryId.value : this.categoryId,
      accountId: data.accountId.present ? data.accountId.value : this.accountId,
      fundingPeriodId: data.fundingPeriodId.present
          ? data.fundingPeriodId.value
          : this.fundingPeriodId,
      fundingSourceTypeId: data.fundingSourceTypeId.present
          ? data.fundingSourceTypeId.value
          : this.fundingSourceTypeId,
      merchant: data.merchant.present ? data.merchant.value : this.merchant,
      notes: data.notes.present ? data.notes.value : this.notes,
      receiptImagePath: data.receiptImagePath.present
          ? data.receiptImagePath.value
          : this.receiptImagePath,
      expenseDate:
          data.expenseDate.present ? data.expenseDate.value : this.expenseDate,
      expenseType:
          data.expenseType.present ? data.expenseType.value : this.expenseType,
      savingsTargetAccountId: data.savingsTargetAccountId.present
          ? data.savingsTargetAccountId.value
          : this.savingsTargetAccountId,
      excludeFromBudget: data.excludeFromBudget.present
          ? data.excludeFromBudget.value
          : this.excludeFromBudget,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Expense(')
          ..write('id: $id, ')
          ..write('amount: $amount, ')
          ..write('categoryId: $categoryId, ')
          ..write('accountId: $accountId, ')
          ..write('fundingPeriodId: $fundingPeriodId, ')
          ..write('fundingSourceTypeId: $fundingSourceTypeId, ')
          ..write('merchant: $merchant, ')
          ..write('notes: $notes, ')
          ..write('receiptImagePath: $receiptImagePath, ')
          ..write('expenseDate: $expenseDate, ')
          ..write('expenseType: $expenseType, ')
          ..write('savingsTargetAccountId: $savingsTargetAccountId, ')
          ..write('excludeFromBudget: $excludeFromBudget, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
      id,
      amount,
      categoryId,
      accountId,
      fundingPeriodId,
      fundingSourceTypeId,
      merchant,
      notes,
      receiptImagePath,
      expenseDate,
      expenseType,
      savingsTargetAccountId,
      excludeFromBudget,
      createdAt,
      updatedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Expense &&
          other.id == this.id &&
          other.amount == this.amount &&
          other.categoryId == this.categoryId &&
          other.accountId == this.accountId &&
          other.fundingPeriodId == this.fundingPeriodId &&
          other.fundingSourceTypeId == this.fundingSourceTypeId &&
          other.merchant == this.merchant &&
          other.notes == this.notes &&
          other.receiptImagePath == this.receiptImagePath &&
          other.expenseDate == this.expenseDate &&
          other.expenseType == this.expenseType &&
          other.savingsTargetAccountId == this.savingsTargetAccountId &&
          other.excludeFromBudget == this.excludeFromBudget &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class ExpensesCompanion extends UpdateCompanion<Expense> {
  final Value<String> id;
  final Value<double> amount;
  final Value<String> categoryId;
  final Value<String> accountId;
  final Value<String?> fundingPeriodId;
  final Value<String?> fundingSourceTypeId;
  final Value<String?> merchant;
  final Value<String?> notes;
  final Value<String?> receiptImagePath;
  final Value<String> expenseDate;
  final Value<ExpenseType> expenseType;
  final Value<String?> savingsTargetAccountId;
  final Value<bool> excludeFromBudget;
  final Value<String> createdAt;
  final Value<String> updatedAt;
  final Value<int> rowid;
  const ExpensesCompanion({
    this.id = const Value.absent(),
    this.amount = const Value.absent(),
    this.categoryId = const Value.absent(),
    this.accountId = const Value.absent(),
    this.fundingPeriodId = const Value.absent(),
    this.fundingSourceTypeId = const Value.absent(),
    this.merchant = const Value.absent(),
    this.notes = const Value.absent(),
    this.receiptImagePath = const Value.absent(),
    this.expenseDate = const Value.absent(),
    this.expenseType = const Value.absent(),
    this.savingsTargetAccountId = const Value.absent(),
    this.excludeFromBudget = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ExpensesCompanion.insert({
    required String id,
    required double amount,
    required String categoryId,
    required String accountId,
    this.fundingPeriodId = const Value.absent(),
    this.fundingSourceTypeId = const Value.absent(),
    this.merchant = const Value.absent(),
    this.notes = const Value.absent(),
    this.receiptImagePath = const Value.absent(),
    required String expenseDate,
    this.expenseType = const Value.absent(),
    this.savingsTargetAccountId = const Value.absent(),
    this.excludeFromBudget = const Value.absent(),
    required String createdAt,
    required String updatedAt,
    this.rowid = const Value.absent(),
  })  : id = Value(id),
        amount = Value(amount),
        categoryId = Value(categoryId),
        accountId = Value(accountId),
        expenseDate = Value(expenseDate),
        createdAt = Value(createdAt),
        updatedAt = Value(updatedAt);
  static Insertable<Expense> custom({
    Expression<String>? id,
    Expression<double>? amount,
    Expression<String>? categoryId,
    Expression<String>? accountId,
    Expression<String>? fundingPeriodId,
    Expression<String>? fundingSourceTypeId,
    Expression<String>? merchant,
    Expression<String>? notes,
    Expression<String>? receiptImagePath,
    Expression<String>? expenseDate,
    Expression<String>? expenseType,
    Expression<String>? savingsTargetAccountId,
    Expression<bool>? excludeFromBudget,
    Expression<String>? createdAt,
    Expression<String>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (amount != null) 'amount': amount,
      if (categoryId != null) 'category_id': categoryId,
      if (accountId != null) 'account_id': accountId,
      if (fundingPeriodId != null) 'funding_period_id': fundingPeriodId,
      if (fundingSourceTypeId != null)
        'funding_source_type_id': fundingSourceTypeId,
      if (merchant != null) 'merchant': merchant,
      if (notes != null) 'notes': notes,
      if (receiptImagePath != null) 'receipt_image_path': receiptImagePath,
      if (expenseDate != null) 'expense_date': expenseDate,
      if (expenseType != null) 'expense_type': expenseType,
      if (savingsTargetAccountId != null)
        'savings_target_account_id': savingsTargetAccountId,
      if (excludeFromBudget != null) 'exclude_from_budget': excludeFromBudget,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ExpensesCompanion copyWith(
      {Value<String>? id,
      Value<double>? amount,
      Value<String>? categoryId,
      Value<String>? accountId,
      Value<String?>? fundingPeriodId,
      Value<String?>? fundingSourceTypeId,
      Value<String?>? merchant,
      Value<String?>? notes,
      Value<String?>? receiptImagePath,
      Value<String>? expenseDate,
      Value<ExpenseType>? expenseType,
      Value<String?>? savingsTargetAccountId,
      Value<bool>? excludeFromBudget,
      Value<String>? createdAt,
      Value<String>? updatedAt,
      Value<int>? rowid}) {
    return ExpensesCompanion(
      id: id ?? this.id,
      amount: amount ?? this.amount,
      categoryId: categoryId ?? this.categoryId,
      accountId: accountId ?? this.accountId,
      fundingPeriodId: fundingPeriodId ?? this.fundingPeriodId,
      fundingSourceTypeId: fundingSourceTypeId ?? this.fundingSourceTypeId,
      merchant: merchant ?? this.merchant,
      notes: notes ?? this.notes,
      receiptImagePath: receiptImagePath ?? this.receiptImagePath,
      expenseDate: expenseDate ?? this.expenseDate,
      expenseType: expenseType ?? this.expenseType,
      savingsTargetAccountId:
          savingsTargetAccountId ?? this.savingsTargetAccountId,
      excludeFromBudget: excludeFromBudget ?? this.excludeFromBudget,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (amount.present) {
      map['amount'] = Variable<double>(amount.value);
    }
    if (categoryId.present) {
      map['category_id'] = Variable<String>(categoryId.value);
    }
    if (accountId.present) {
      map['account_id'] = Variable<String>(accountId.value);
    }
    if (fundingPeriodId.present) {
      map['funding_period_id'] = Variable<String>(fundingPeriodId.value);
    }
    if (fundingSourceTypeId.present) {
      map['funding_source_type_id'] =
          Variable<String>(fundingSourceTypeId.value);
    }
    if (merchant.present) {
      map['merchant'] = Variable<String>(merchant.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    if (receiptImagePath.present) {
      map['receipt_image_path'] = Variable<String>(receiptImagePath.value);
    }
    if (expenseDate.present) {
      map['expense_date'] = Variable<String>(expenseDate.value);
    }
    if (expenseType.present) {
      map['expense_type'] = Variable<String>(
          $ExpensesTable.$converterexpenseType.toSql(expenseType.value));
    }
    if (savingsTargetAccountId.present) {
      map['savings_target_account_id'] =
          Variable<String>(savingsTargetAccountId.value);
    }
    if (excludeFromBudget.present) {
      map['exclude_from_budget'] = Variable<bool>(excludeFromBudget.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<String>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<String>(updatedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ExpensesCompanion(')
          ..write('id: $id, ')
          ..write('amount: $amount, ')
          ..write('categoryId: $categoryId, ')
          ..write('accountId: $accountId, ')
          ..write('fundingPeriodId: $fundingPeriodId, ')
          ..write('fundingSourceTypeId: $fundingSourceTypeId, ')
          ..write('merchant: $merchant, ')
          ..write('notes: $notes, ')
          ..write('receiptImagePath: $receiptImagePath, ')
          ..write('expenseDate: $expenseDate, ')
          ..write('expenseType: $expenseType, ')
          ..write('savingsTargetAccountId: $savingsTargetAccountId, ')
          ..write('excludeFromBudget: $excludeFromBudget, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $ExpenseTagsTable extends ExpenseTags
    with TableInfo<$ExpenseTagsTable, ExpenseTag> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ExpenseTagsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _expenseIdMeta =
      const VerificationMeta('expenseId');
  @override
  late final GeneratedColumn<String> expenseId = GeneratedColumn<String>(
      'expense_id', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: true,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('REFERENCES expenses (id)'));
  static const VerificationMeta _tagIdMeta = const VerificationMeta('tagId');
  @override
  late final GeneratedColumn<String> tagId = GeneratedColumn<String>(
      'tag_id', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: true,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('REFERENCES spending_tags (id)'));
  @override
  List<GeneratedColumn> get $columns => [expenseId, tagId];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'expense_tags';
  @override
  VerificationContext validateIntegrity(Insertable<ExpenseTag> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('expense_id')) {
      context.handle(_expenseIdMeta,
          expenseId.isAcceptableOrUnknown(data['expense_id']!, _expenseIdMeta));
    } else if (isInserting) {
      context.missing(_expenseIdMeta);
    }
    if (data.containsKey('tag_id')) {
      context.handle(
          _tagIdMeta, tagId.isAcceptableOrUnknown(data['tag_id']!, _tagIdMeta));
    } else if (isInserting) {
      context.missing(_tagIdMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {expenseId, tagId};
  @override
  ExpenseTag map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ExpenseTag(
      expenseId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}expense_id'])!,
      tagId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}tag_id'])!,
    );
  }

  @override
  $ExpenseTagsTable createAlias(String alias) {
    return $ExpenseTagsTable(attachedDatabase, alias);
  }
}

class ExpenseTag extends DataClass implements Insertable<ExpenseTag> {
  final String expenseId;
  final String tagId;
  const ExpenseTag({required this.expenseId, required this.tagId});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['expense_id'] = Variable<String>(expenseId);
    map['tag_id'] = Variable<String>(tagId);
    return map;
  }

  ExpenseTagsCompanion toCompanion(bool nullToAbsent) {
    return ExpenseTagsCompanion(
      expenseId: Value(expenseId),
      tagId: Value(tagId),
    );
  }

  factory ExpenseTag.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ExpenseTag(
      expenseId: serializer.fromJson<String>(json['expenseId']),
      tagId: serializer.fromJson<String>(json['tagId']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'expenseId': serializer.toJson<String>(expenseId),
      'tagId': serializer.toJson<String>(tagId),
    };
  }

  ExpenseTag copyWith({String? expenseId, String? tagId}) => ExpenseTag(
        expenseId: expenseId ?? this.expenseId,
        tagId: tagId ?? this.tagId,
      );
  ExpenseTag copyWithCompanion(ExpenseTagsCompanion data) {
    return ExpenseTag(
      expenseId: data.expenseId.present ? data.expenseId.value : this.expenseId,
      tagId: data.tagId.present ? data.tagId.value : this.tagId,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ExpenseTag(')
          ..write('expenseId: $expenseId, ')
          ..write('tagId: $tagId')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(expenseId, tagId);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ExpenseTag &&
          other.expenseId == this.expenseId &&
          other.tagId == this.tagId);
}

class ExpenseTagsCompanion extends UpdateCompanion<ExpenseTag> {
  final Value<String> expenseId;
  final Value<String> tagId;
  final Value<int> rowid;
  const ExpenseTagsCompanion({
    this.expenseId = const Value.absent(),
    this.tagId = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ExpenseTagsCompanion.insert({
    required String expenseId,
    required String tagId,
    this.rowid = const Value.absent(),
  })  : expenseId = Value(expenseId),
        tagId = Value(tagId);
  static Insertable<ExpenseTag> custom({
    Expression<String>? expenseId,
    Expression<String>? tagId,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (expenseId != null) 'expense_id': expenseId,
      if (tagId != null) 'tag_id': tagId,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ExpenseTagsCompanion copyWith(
      {Value<String>? expenseId, Value<String>? tagId, Value<int>? rowid}) {
    return ExpenseTagsCompanion(
      expenseId: expenseId ?? this.expenseId,
      tagId: tagId ?? this.tagId,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (expenseId.present) {
      map['expense_id'] = Variable<String>(expenseId.value);
    }
    if (tagId.present) {
      map['tag_id'] = Variable<String>(tagId.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ExpenseTagsCompanion(')
          ..write('expenseId: $expenseId, ')
          ..write('tagId: $tagId, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $InstallmentsTable extends Installments
    with TableInfo<$InstallmentsTable, Installment> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $InstallmentsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _expenseIdMeta =
      const VerificationMeta('expenseId');
  @override
  late final GeneratedColumn<String> expenseId = GeneratedColumn<String>(
      'expense_id', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: true,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('REFERENCES expenses (id)'));
  static const VerificationMeta _productNameMeta =
      const VerificationMeta('productName');
  @override
  late final GeneratedColumn<String> productName = GeneratedColumn<String>(
      'product_name', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _totalPriceMeta =
      const VerificationMeta('totalPrice');
  @override
  late final GeneratedColumn<double> totalPrice = GeneratedColumn<double>(
      'total_price', aliasedName, false,
      type: DriftSqlType.double, requiredDuringInsert: true);
  static const VerificationMeta _downpaymentMeta =
      const VerificationMeta('downpayment');
  @override
  late final GeneratedColumn<double> downpayment = GeneratedColumn<double>(
      'downpayment', aliasedName, false,
      type: DriftSqlType.double,
      requiredDuringInsert: false,
      defaultValue: const Constant(0));
  static const VerificationMeta _remainingBalanceMeta =
      const VerificationMeta('remainingBalance');
  @override
  late final GeneratedColumn<double> remainingBalance = GeneratedColumn<double>(
      'remaining_balance', aliasedName, false,
      type: DriftSqlType.double, requiredDuringInsert: true);
  static const VerificationMeta _monthlyPaymentMeta =
      const VerificationMeta('monthlyPayment');
  @override
  late final GeneratedColumn<double> monthlyPayment = GeneratedColumn<double>(
      'monthly_payment', aliasedName, false,
      type: DriftSqlType.double, requiredDuringInsert: true);
  static const VerificationMeta _startDateMeta =
      const VerificationMeta('startDate');
  @override
  late final GeneratedColumn<String> startDate = GeneratedColumn<String>(
      'start_date', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _endDateMeta =
      const VerificationMeta('endDate');
  @override
  late final GeneratedColumn<String> endDate = GeneratedColumn<String>(
      'end_date', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _paymentsMadeMeta =
      const VerificationMeta('paymentsMade');
  @override
  late final GeneratedColumn<int> paymentsMade = GeneratedColumn<int>(
      'payments_made', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultValue: const Constant(0));
  static const VerificationMeta _totalPaymentsMeta =
      const VerificationMeta('totalPayments');
  @override
  late final GeneratedColumn<int> totalPayments = GeneratedColumn<int>(
      'total_payments', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _isCompletedMeta =
      const VerificationMeta('isCompleted');
  @override
  late final GeneratedColumn<bool> isCompleted = GeneratedColumn<bool>(
      'is_completed', aliasedName, false,
      type: DriftSqlType.bool,
      requiredDuringInsert: false,
      defaultConstraints: GeneratedColumn.constraintIsAlways(
          'CHECK ("is_completed" IN (0, 1))'),
      defaultValue: const Constant(false));
  static const VerificationMeta _createdAtMeta =
      const VerificationMeta('createdAt');
  @override
  late final GeneratedColumn<String> createdAt = GeneratedColumn<String>(
      'created_at', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  @override
  List<GeneratedColumn> get $columns => [
        id,
        expenseId,
        productName,
        totalPrice,
        downpayment,
        remainingBalance,
        monthlyPayment,
        startDate,
        endDate,
        paymentsMade,
        totalPayments,
        isCompleted,
        createdAt
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'installments';
  @override
  VerificationContext validateIntegrity(Insertable<Installment> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('expense_id')) {
      context.handle(_expenseIdMeta,
          expenseId.isAcceptableOrUnknown(data['expense_id']!, _expenseIdMeta));
    } else if (isInserting) {
      context.missing(_expenseIdMeta);
    }
    if (data.containsKey('product_name')) {
      context.handle(
          _productNameMeta,
          productName.isAcceptableOrUnknown(
              data['product_name']!, _productNameMeta));
    } else if (isInserting) {
      context.missing(_productNameMeta);
    }
    if (data.containsKey('total_price')) {
      context.handle(
          _totalPriceMeta,
          totalPrice.isAcceptableOrUnknown(
              data['total_price']!, _totalPriceMeta));
    } else if (isInserting) {
      context.missing(_totalPriceMeta);
    }
    if (data.containsKey('downpayment')) {
      context.handle(
          _downpaymentMeta,
          downpayment.isAcceptableOrUnknown(
              data['downpayment']!, _downpaymentMeta));
    }
    if (data.containsKey('remaining_balance')) {
      context.handle(
          _remainingBalanceMeta,
          remainingBalance.isAcceptableOrUnknown(
              data['remaining_balance']!, _remainingBalanceMeta));
    } else if (isInserting) {
      context.missing(_remainingBalanceMeta);
    }
    if (data.containsKey('monthly_payment')) {
      context.handle(
          _monthlyPaymentMeta,
          monthlyPayment.isAcceptableOrUnknown(
              data['monthly_payment']!, _monthlyPaymentMeta));
    } else if (isInserting) {
      context.missing(_monthlyPaymentMeta);
    }
    if (data.containsKey('start_date')) {
      context.handle(_startDateMeta,
          startDate.isAcceptableOrUnknown(data['start_date']!, _startDateMeta));
    } else if (isInserting) {
      context.missing(_startDateMeta);
    }
    if (data.containsKey('end_date')) {
      context.handle(_endDateMeta,
          endDate.isAcceptableOrUnknown(data['end_date']!, _endDateMeta));
    } else if (isInserting) {
      context.missing(_endDateMeta);
    }
    if (data.containsKey('payments_made')) {
      context.handle(
          _paymentsMadeMeta,
          paymentsMade.isAcceptableOrUnknown(
              data['payments_made']!, _paymentsMadeMeta));
    }
    if (data.containsKey('total_payments')) {
      context.handle(
          _totalPaymentsMeta,
          totalPayments.isAcceptableOrUnknown(
              data['total_payments']!, _totalPaymentsMeta));
    } else if (isInserting) {
      context.missing(_totalPaymentsMeta);
    }
    if (data.containsKey('is_completed')) {
      context.handle(
          _isCompletedMeta,
          isCompleted.isAcceptableOrUnknown(
              data['is_completed']!, _isCompletedMeta));
    }
    if (data.containsKey('created_at')) {
      context.handle(_createdAtMeta,
          createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta));
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Installment map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Installment(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      expenseId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}expense_id'])!,
      productName: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}product_name'])!,
      totalPrice: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}total_price'])!,
      downpayment: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}downpayment'])!,
      remainingBalance: attachedDatabase.typeMapping.read(
          DriftSqlType.double, data['${effectivePrefix}remaining_balance'])!,
      monthlyPayment: attachedDatabase.typeMapping.read(
          DriftSqlType.double, data['${effectivePrefix}monthly_payment'])!,
      startDate: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}start_date'])!,
      endDate: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}end_date'])!,
      paymentsMade: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}payments_made'])!,
      totalPayments: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}total_payments'])!,
      isCompleted: attachedDatabase.typeMapping
          .read(DriftSqlType.bool, data['${effectivePrefix}is_completed'])!,
      createdAt: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}created_at'])!,
    );
  }

  @override
  $InstallmentsTable createAlias(String alias) {
    return $InstallmentsTable(attachedDatabase, alias);
  }
}

class Installment extends DataClass implements Insertable<Installment> {
  final String id;
  final String expenseId;
  final String productName;
  final double totalPrice;
  final double downpayment;
  final double remainingBalance;
  final double monthlyPayment;
  final String startDate;
  final String endDate;
  final int paymentsMade;
  final int totalPayments;
  final bool isCompleted;
  final String createdAt;
  const Installment(
      {required this.id,
      required this.expenseId,
      required this.productName,
      required this.totalPrice,
      required this.downpayment,
      required this.remainingBalance,
      required this.monthlyPayment,
      required this.startDate,
      required this.endDate,
      required this.paymentsMade,
      required this.totalPayments,
      required this.isCompleted,
      required this.createdAt});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['expense_id'] = Variable<String>(expenseId);
    map['product_name'] = Variable<String>(productName);
    map['total_price'] = Variable<double>(totalPrice);
    map['downpayment'] = Variable<double>(downpayment);
    map['remaining_balance'] = Variable<double>(remainingBalance);
    map['monthly_payment'] = Variable<double>(monthlyPayment);
    map['start_date'] = Variable<String>(startDate);
    map['end_date'] = Variable<String>(endDate);
    map['payments_made'] = Variable<int>(paymentsMade);
    map['total_payments'] = Variable<int>(totalPayments);
    map['is_completed'] = Variable<bool>(isCompleted);
    map['created_at'] = Variable<String>(createdAt);
    return map;
  }

  InstallmentsCompanion toCompanion(bool nullToAbsent) {
    return InstallmentsCompanion(
      id: Value(id),
      expenseId: Value(expenseId),
      productName: Value(productName),
      totalPrice: Value(totalPrice),
      downpayment: Value(downpayment),
      remainingBalance: Value(remainingBalance),
      monthlyPayment: Value(monthlyPayment),
      startDate: Value(startDate),
      endDate: Value(endDate),
      paymentsMade: Value(paymentsMade),
      totalPayments: Value(totalPayments),
      isCompleted: Value(isCompleted),
      createdAt: Value(createdAt),
    );
  }

  factory Installment.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Installment(
      id: serializer.fromJson<String>(json['id']),
      expenseId: serializer.fromJson<String>(json['expenseId']),
      productName: serializer.fromJson<String>(json['productName']),
      totalPrice: serializer.fromJson<double>(json['totalPrice']),
      downpayment: serializer.fromJson<double>(json['downpayment']),
      remainingBalance: serializer.fromJson<double>(json['remainingBalance']),
      monthlyPayment: serializer.fromJson<double>(json['monthlyPayment']),
      startDate: serializer.fromJson<String>(json['startDate']),
      endDate: serializer.fromJson<String>(json['endDate']),
      paymentsMade: serializer.fromJson<int>(json['paymentsMade']),
      totalPayments: serializer.fromJson<int>(json['totalPayments']),
      isCompleted: serializer.fromJson<bool>(json['isCompleted']),
      createdAt: serializer.fromJson<String>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'expenseId': serializer.toJson<String>(expenseId),
      'productName': serializer.toJson<String>(productName),
      'totalPrice': serializer.toJson<double>(totalPrice),
      'downpayment': serializer.toJson<double>(downpayment),
      'remainingBalance': serializer.toJson<double>(remainingBalance),
      'monthlyPayment': serializer.toJson<double>(monthlyPayment),
      'startDate': serializer.toJson<String>(startDate),
      'endDate': serializer.toJson<String>(endDate),
      'paymentsMade': serializer.toJson<int>(paymentsMade),
      'totalPayments': serializer.toJson<int>(totalPayments),
      'isCompleted': serializer.toJson<bool>(isCompleted),
      'createdAt': serializer.toJson<String>(createdAt),
    };
  }

  Installment copyWith(
          {String? id,
          String? expenseId,
          String? productName,
          double? totalPrice,
          double? downpayment,
          double? remainingBalance,
          double? monthlyPayment,
          String? startDate,
          String? endDate,
          int? paymentsMade,
          int? totalPayments,
          bool? isCompleted,
          String? createdAt}) =>
      Installment(
        id: id ?? this.id,
        expenseId: expenseId ?? this.expenseId,
        productName: productName ?? this.productName,
        totalPrice: totalPrice ?? this.totalPrice,
        downpayment: downpayment ?? this.downpayment,
        remainingBalance: remainingBalance ?? this.remainingBalance,
        monthlyPayment: monthlyPayment ?? this.monthlyPayment,
        startDate: startDate ?? this.startDate,
        endDate: endDate ?? this.endDate,
        paymentsMade: paymentsMade ?? this.paymentsMade,
        totalPayments: totalPayments ?? this.totalPayments,
        isCompleted: isCompleted ?? this.isCompleted,
        createdAt: createdAt ?? this.createdAt,
      );
  Installment copyWithCompanion(InstallmentsCompanion data) {
    return Installment(
      id: data.id.present ? data.id.value : this.id,
      expenseId: data.expenseId.present ? data.expenseId.value : this.expenseId,
      productName:
          data.productName.present ? data.productName.value : this.productName,
      totalPrice:
          data.totalPrice.present ? data.totalPrice.value : this.totalPrice,
      downpayment:
          data.downpayment.present ? data.downpayment.value : this.downpayment,
      remainingBalance: data.remainingBalance.present
          ? data.remainingBalance.value
          : this.remainingBalance,
      monthlyPayment: data.monthlyPayment.present
          ? data.monthlyPayment.value
          : this.monthlyPayment,
      startDate: data.startDate.present ? data.startDate.value : this.startDate,
      endDate: data.endDate.present ? data.endDate.value : this.endDate,
      paymentsMade: data.paymentsMade.present
          ? data.paymentsMade.value
          : this.paymentsMade,
      totalPayments: data.totalPayments.present
          ? data.totalPayments.value
          : this.totalPayments,
      isCompleted:
          data.isCompleted.present ? data.isCompleted.value : this.isCompleted,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Installment(')
          ..write('id: $id, ')
          ..write('expenseId: $expenseId, ')
          ..write('productName: $productName, ')
          ..write('totalPrice: $totalPrice, ')
          ..write('downpayment: $downpayment, ')
          ..write('remainingBalance: $remainingBalance, ')
          ..write('monthlyPayment: $monthlyPayment, ')
          ..write('startDate: $startDate, ')
          ..write('endDate: $endDate, ')
          ..write('paymentsMade: $paymentsMade, ')
          ..write('totalPayments: $totalPayments, ')
          ..write('isCompleted: $isCompleted, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
      id,
      expenseId,
      productName,
      totalPrice,
      downpayment,
      remainingBalance,
      monthlyPayment,
      startDate,
      endDate,
      paymentsMade,
      totalPayments,
      isCompleted,
      createdAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Installment &&
          other.id == this.id &&
          other.expenseId == this.expenseId &&
          other.productName == this.productName &&
          other.totalPrice == this.totalPrice &&
          other.downpayment == this.downpayment &&
          other.remainingBalance == this.remainingBalance &&
          other.monthlyPayment == this.monthlyPayment &&
          other.startDate == this.startDate &&
          other.endDate == this.endDate &&
          other.paymentsMade == this.paymentsMade &&
          other.totalPayments == this.totalPayments &&
          other.isCompleted == this.isCompleted &&
          other.createdAt == this.createdAt);
}

class InstallmentsCompanion extends UpdateCompanion<Installment> {
  final Value<String> id;
  final Value<String> expenseId;
  final Value<String> productName;
  final Value<double> totalPrice;
  final Value<double> downpayment;
  final Value<double> remainingBalance;
  final Value<double> monthlyPayment;
  final Value<String> startDate;
  final Value<String> endDate;
  final Value<int> paymentsMade;
  final Value<int> totalPayments;
  final Value<bool> isCompleted;
  final Value<String> createdAt;
  final Value<int> rowid;
  const InstallmentsCompanion({
    this.id = const Value.absent(),
    this.expenseId = const Value.absent(),
    this.productName = const Value.absent(),
    this.totalPrice = const Value.absent(),
    this.downpayment = const Value.absent(),
    this.remainingBalance = const Value.absent(),
    this.monthlyPayment = const Value.absent(),
    this.startDate = const Value.absent(),
    this.endDate = const Value.absent(),
    this.paymentsMade = const Value.absent(),
    this.totalPayments = const Value.absent(),
    this.isCompleted = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  InstallmentsCompanion.insert({
    required String id,
    required String expenseId,
    required String productName,
    required double totalPrice,
    this.downpayment = const Value.absent(),
    required double remainingBalance,
    required double monthlyPayment,
    required String startDate,
    required String endDate,
    this.paymentsMade = const Value.absent(),
    required int totalPayments,
    this.isCompleted = const Value.absent(),
    required String createdAt,
    this.rowid = const Value.absent(),
  })  : id = Value(id),
        expenseId = Value(expenseId),
        productName = Value(productName),
        totalPrice = Value(totalPrice),
        remainingBalance = Value(remainingBalance),
        monthlyPayment = Value(monthlyPayment),
        startDate = Value(startDate),
        endDate = Value(endDate),
        totalPayments = Value(totalPayments),
        createdAt = Value(createdAt);
  static Insertable<Installment> custom({
    Expression<String>? id,
    Expression<String>? expenseId,
    Expression<String>? productName,
    Expression<double>? totalPrice,
    Expression<double>? downpayment,
    Expression<double>? remainingBalance,
    Expression<double>? monthlyPayment,
    Expression<String>? startDate,
    Expression<String>? endDate,
    Expression<int>? paymentsMade,
    Expression<int>? totalPayments,
    Expression<bool>? isCompleted,
    Expression<String>? createdAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (expenseId != null) 'expense_id': expenseId,
      if (productName != null) 'product_name': productName,
      if (totalPrice != null) 'total_price': totalPrice,
      if (downpayment != null) 'downpayment': downpayment,
      if (remainingBalance != null) 'remaining_balance': remainingBalance,
      if (monthlyPayment != null) 'monthly_payment': monthlyPayment,
      if (startDate != null) 'start_date': startDate,
      if (endDate != null) 'end_date': endDate,
      if (paymentsMade != null) 'payments_made': paymentsMade,
      if (totalPayments != null) 'total_payments': totalPayments,
      if (isCompleted != null) 'is_completed': isCompleted,
      if (createdAt != null) 'created_at': createdAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  InstallmentsCompanion copyWith(
      {Value<String>? id,
      Value<String>? expenseId,
      Value<String>? productName,
      Value<double>? totalPrice,
      Value<double>? downpayment,
      Value<double>? remainingBalance,
      Value<double>? monthlyPayment,
      Value<String>? startDate,
      Value<String>? endDate,
      Value<int>? paymentsMade,
      Value<int>? totalPayments,
      Value<bool>? isCompleted,
      Value<String>? createdAt,
      Value<int>? rowid}) {
    return InstallmentsCompanion(
      id: id ?? this.id,
      expenseId: expenseId ?? this.expenseId,
      productName: productName ?? this.productName,
      totalPrice: totalPrice ?? this.totalPrice,
      downpayment: downpayment ?? this.downpayment,
      remainingBalance: remainingBalance ?? this.remainingBalance,
      monthlyPayment: monthlyPayment ?? this.monthlyPayment,
      startDate: startDate ?? this.startDate,
      endDate: endDate ?? this.endDate,
      paymentsMade: paymentsMade ?? this.paymentsMade,
      totalPayments: totalPayments ?? this.totalPayments,
      isCompleted: isCompleted ?? this.isCompleted,
      createdAt: createdAt ?? this.createdAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (expenseId.present) {
      map['expense_id'] = Variable<String>(expenseId.value);
    }
    if (productName.present) {
      map['product_name'] = Variable<String>(productName.value);
    }
    if (totalPrice.present) {
      map['total_price'] = Variable<double>(totalPrice.value);
    }
    if (downpayment.present) {
      map['downpayment'] = Variable<double>(downpayment.value);
    }
    if (remainingBalance.present) {
      map['remaining_balance'] = Variable<double>(remainingBalance.value);
    }
    if (monthlyPayment.present) {
      map['monthly_payment'] = Variable<double>(monthlyPayment.value);
    }
    if (startDate.present) {
      map['start_date'] = Variable<String>(startDate.value);
    }
    if (endDate.present) {
      map['end_date'] = Variable<String>(endDate.value);
    }
    if (paymentsMade.present) {
      map['payments_made'] = Variable<int>(paymentsMade.value);
    }
    if (totalPayments.present) {
      map['total_payments'] = Variable<int>(totalPayments.value);
    }
    if (isCompleted.present) {
      map['is_completed'] = Variable<bool>(isCompleted.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<String>(createdAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('InstallmentsCompanion(')
          ..write('id: $id, ')
          ..write('expenseId: $expenseId, ')
          ..write('productName: $productName, ')
          ..write('totalPrice: $totalPrice, ')
          ..write('downpayment: $downpayment, ')
          ..write('remainingBalance: $remainingBalance, ')
          ..write('monthlyPayment: $monthlyPayment, ')
          ..write('startDate: $startDate, ')
          ..write('endDate: $endDate, ')
          ..write('paymentsMade: $paymentsMade, ')
          ..write('totalPayments: $totalPayments, ')
          ..write('isCompleted: $isCompleted, ')
          ..write('createdAt: $createdAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $UserSettingsTable extends UserSettings
    with TableInfo<$UserSettingsTable, UserSetting> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $UserSettingsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _keyMeta = const VerificationMeta('key');
  @override
  late final GeneratedColumn<String> key = GeneratedColumn<String>(
      'key', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _valueMeta = const VerificationMeta('value');
  @override
  late final GeneratedColumn<String> value = GeneratedColumn<String>(
      'value', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  @override
  List<GeneratedColumn> get $columns => [key, value];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'user_settings';
  @override
  VerificationContext validateIntegrity(Insertable<UserSetting> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('key')) {
      context.handle(
          _keyMeta, key.isAcceptableOrUnknown(data['key']!, _keyMeta));
    } else if (isInserting) {
      context.missing(_keyMeta);
    }
    if (data.containsKey('value')) {
      context.handle(
          _valueMeta, value.isAcceptableOrUnknown(data['value']!, _valueMeta));
    } else if (isInserting) {
      context.missing(_valueMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {key};
  @override
  UserSetting map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return UserSetting(
      key: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}key'])!,
      value: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}value'])!,
    );
  }

  @override
  $UserSettingsTable createAlias(String alias) {
    return $UserSettingsTable(attachedDatabase, alias);
  }
}

class UserSetting extends DataClass implements Insertable<UserSetting> {
  final String key;
  final String value;
  const UserSetting({required this.key, required this.value});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['key'] = Variable<String>(key);
    map['value'] = Variable<String>(value);
    return map;
  }

  UserSettingsCompanion toCompanion(bool nullToAbsent) {
    return UserSettingsCompanion(
      key: Value(key),
      value: Value(value),
    );
  }

  factory UserSetting.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return UserSetting(
      key: serializer.fromJson<String>(json['key']),
      value: serializer.fromJson<String>(json['value']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'key': serializer.toJson<String>(key),
      'value': serializer.toJson<String>(value),
    };
  }

  UserSetting copyWith({String? key, String? value}) => UserSetting(
        key: key ?? this.key,
        value: value ?? this.value,
      );
  UserSetting copyWithCompanion(UserSettingsCompanion data) {
    return UserSetting(
      key: data.key.present ? data.key.value : this.key,
      value: data.value.present ? data.value.value : this.value,
    );
  }

  @override
  String toString() {
    return (StringBuffer('UserSetting(')
          ..write('key: $key, ')
          ..write('value: $value')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(key, value);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is UserSetting &&
          other.key == this.key &&
          other.value == this.value);
}

class UserSettingsCompanion extends UpdateCompanion<UserSetting> {
  final Value<String> key;
  final Value<String> value;
  final Value<int> rowid;
  const UserSettingsCompanion({
    this.key = const Value.absent(),
    this.value = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  UserSettingsCompanion.insert({
    required String key,
    required String value,
    this.rowid = const Value.absent(),
  })  : key = Value(key),
        value = Value(value);
  static Insertable<UserSetting> custom({
    Expression<String>? key,
    Expression<String>? value,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (key != null) 'key': key,
      if (value != null) 'value': value,
      if (rowid != null) 'rowid': rowid,
    });
  }

  UserSettingsCompanion copyWith(
      {Value<String>? key, Value<String>? value, Value<int>? rowid}) {
    return UserSettingsCompanion(
      key: key ?? this.key,
      value: value ?? this.value,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (key.present) {
      map['key'] = Variable<String>(key.value);
    }
    if (value.present) {
      map['value'] = Variable<String>(value.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('UserSettingsCompanion(')
          ..write('key: $key, ')
          ..write('value: $value, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $TransfersTable extends Transfers
    with TableInfo<$TransfersTable, Transfer> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $TransfersTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _transferTypeMeta =
      const VerificationMeta('transferType');
  @override
  late final GeneratedColumn<String> transferType = GeneratedColumn<String>(
      'transfer_type', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _fromIdMeta = const VerificationMeta('fromId');
  @override
  late final GeneratedColumn<String> fromId = GeneratedColumn<String>(
      'from_id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _toIdMeta = const VerificationMeta('toId');
  @override
  late final GeneratedColumn<String> toId = GeneratedColumn<String>(
      'to_id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _fromNameMeta =
      const VerificationMeta('fromName');
  @override
  late final GeneratedColumn<String> fromName = GeneratedColumn<String>(
      'from_name', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _toNameMeta = const VerificationMeta('toName');
  @override
  late final GeneratedColumn<String> toName = GeneratedColumn<String>(
      'to_name', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _amountMeta = const VerificationMeta('amount');
  @override
  late final GeneratedColumn<double> amount = GeneratedColumn<double>(
      'amount', aliasedName, false,
      type: DriftSqlType.double, requiredDuringInsert: true);
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  @override
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
      'notes', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _transferDateMeta =
      const VerificationMeta('transferDate');
  @override
  late final GeneratedColumn<String> transferDate = GeneratedColumn<String>(
      'transfer_date', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _createdAtMeta =
      const VerificationMeta('createdAt');
  @override
  late final GeneratedColumn<String> createdAt = GeneratedColumn<String>(
      'created_at', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  @override
  List<GeneratedColumn> get $columns => [
        id,
        transferType,
        fromId,
        toId,
        fromName,
        toName,
        amount,
        notes,
        transferDate,
        createdAt
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'transfers';
  @override
  VerificationContext validateIntegrity(Insertable<Transfer> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('transfer_type')) {
      context.handle(
          _transferTypeMeta,
          transferType.isAcceptableOrUnknown(
              data['transfer_type']!, _transferTypeMeta));
    } else if (isInserting) {
      context.missing(_transferTypeMeta);
    }
    if (data.containsKey('from_id')) {
      context.handle(_fromIdMeta,
          fromId.isAcceptableOrUnknown(data['from_id']!, _fromIdMeta));
    } else if (isInserting) {
      context.missing(_fromIdMeta);
    }
    if (data.containsKey('to_id')) {
      context.handle(
          _toIdMeta, toId.isAcceptableOrUnknown(data['to_id']!, _toIdMeta));
    } else if (isInserting) {
      context.missing(_toIdMeta);
    }
    if (data.containsKey('from_name')) {
      context.handle(_fromNameMeta,
          fromName.isAcceptableOrUnknown(data['from_name']!, _fromNameMeta));
    } else if (isInserting) {
      context.missing(_fromNameMeta);
    }
    if (data.containsKey('to_name')) {
      context.handle(_toNameMeta,
          toName.isAcceptableOrUnknown(data['to_name']!, _toNameMeta));
    } else if (isInserting) {
      context.missing(_toNameMeta);
    }
    if (data.containsKey('amount')) {
      context.handle(_amountMeta,
          amount.isAcceptableOrUnknown(data['amount']!, _amountMeta));
    } else if (isInserting) {
      context.missing(_amountMeta);
    }
    if (data.containsKey('notes')) {
      context.handle(
          _notesMeta, notes.isAcceptableOrUnknown(data['notes']!, _notesMeta));
    }
    if (data.containsKey('transfer_date')) {
      context.handle(
          _transferDateMeta,
          transferDate.isAcceptableOrUnknown(
              data['transfer_date']!, _transferDateMeta));
    } else if (isInserting) {
      context.missing(_transferDateMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(_createdAtMeta,
          createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta));
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Transfer map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Transfer(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      transferType: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}transfer_type'])!,
      fromId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}from_id'])!,
      toId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}to_id'])!,
      fromName: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}from_name'])!,
      toName: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}to_name'])!,
      amount: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}amount'])!,
      notes: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}notes']),
      transferDate: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}transfer_date'])!,
      createdAt: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}created_at'])!,
    );
  }

  @override
  $TransfersTable createAlias(String alias) {
    return $TransfersTable(attachedDatabase, alias);
  }
}

class Transfer extends DataClass implements Insertable<Transfer> {
  final String id;
  final String transferType;
  final String fromId;
  final String toId;
  final String fromName;
  final String toName;
  final double amount;
  final String? notes;
  final String transferDate;
  final String createdAt;
  const Transfer(
      {required this.id,
      required this.transferType,
      required this.fromId,
      required this.toId,
      required this.fromName,
      required this.toName,
      required this.amount,
      this.notes,
      required this.transferDate,
      required this.createdAt});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['transfer_type'] = Variable<String>(transferType);
    map['from_id'] = Variable<String>(fromId);
    map['to_id'] = Variable<String>(toId);
    map['from_name'] = Variable<String>(fromName);
    map['to_name'] = Variable<String>(toName);
    map['amount'] = Variable<double>(amount);
    if (!nullToAbsent || notes != null) {
      map['notes'] = Variable<String>(notes);
    }
    map['transfer_date'] = Variable<String>(transferDate);
    map['created_at'] = Variable<String>(createdAt);
    return map;
  }

  TransfersCompanion toCompanion(bool nullToAbsent) {
    return TransfersCompanion(
      id: Value(id),
      transferType: Value(transferType),
      fromId: Value(fromId),
      toId: Value(toId),
      fromName: Value(fromName),
      toName: Value(toName),
      amount: Value(amount),
      notes:
          notes == null && nullToAbsent ? const Value.absent() : Value(notes),
      transferDate: Value(transferDate),
      createdAt: Value(createdAt),
    );
  }

  factory Transfer.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Transfer(
      id: serializer.fromJson<String>(json['id']),
      transferType: serializer.fromJson<String>(json['transferType']),
      fromId: serializer.fromJson<String>(json['fromId']),
      toId: serializer.fromJson<String>(json['toId']),
      fromName: serializer.fromJson<String>(json['fromName']),
      toName: serializer.fromJson<String>(json['toName']),
      amount: serializer.fromJson<double>(json['amount']),
      notes: serializer.fromJson<String?>(json['notes']),
      transferDate: serializer.fromJson<String>(json['transferDate']),
      createdAt: serializer.fromJson<String>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'transferType': serializer.toJson<String>(transferType),
      'fromId': serializer.toJson<String>(fromId),
      'toId': serializer.toJson<String>(toId),
      'fromName': serializer.toJson<String>(fromName),
      'toName': serializer.toJson<String>(toName),
      'amount': serializer.toJson<double>(amount),
      'notes': serializer.toJson<String?>(notes),
      'transferDate': serializer.toJson<String>(transferDate),
      'createdAt': serializer.toJson<String>(createdAt),
    };
  }

  Transfer copyWith(
          {String? id,
          String? transferType,
          String? fromId,
          String? toId,
          String? fromName,
          String? toName,
          double? amount,
          Value<String?> notes = const Value.absent(),
          String? transferDate,
          String? createdAt}) =>
      Transfer(
        id: id ?? this.id,
        transferType: transferType ?? this.transferType,
        fromId: fromId ?? this.fromId,
        toId: toId ?? this.toId,
        fromName: fromName ?? this.fromName,
        toName: toName ?? this.toName,
        amount: amount ?? this.amount,
        notes: notes.present ? notes.value : this.notes,
        transferDate: transferDate ?? this.transferDate,
        createdAt: createdAt ?? this.createdAt,
      );
  Transfer copyWithCompanion(TransfersCompanion data) {
    return Transfer(
      id: data.id.present ? data.id.value : this.id,
      transferType: data.transferType.present
          ? data.transferType.value
          : this.transferType,
      fromId: data.fromId.present ? data.fromId.value : this.fromId,
      toId: data.toId.present ? data.toId.value : this.toId,
      fromName: data.fromName.present ? data.fromName.value : this.fromName,
      toName: data.toName.present ? data.toName.value : this.toName,
      amount: data.amount.present ? data.amount.value : this.amount,
      notes: data.notes.present ? data.notes.value : this.notes,
      transferDate: data.transferDate.present
          ? data.transferDate.value
          : this.transferDate,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Transfer(')
          ..write('id: $id, ')
          ..write('transferType: $transferType, ')
          ..write('fromId: $fromId, ')
          ..write('toId: $toId, ')
          ..write('fromName: $fromName, ')
          ..write('toName: $toName, ')
          ..write('amount: $amount, ')
          ..write('notes: $notes, ')
          ..write('transferDate: $transferDate, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, transferType, fromId, toId, fromName,
      toName, amount, notes, transferDate, createdAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Transfer &&
          other.id == this.id &&
          other.transferType == this.transferType &&
          other.fromId == this.fromId &&
          other.toId == this.toId &&
          other.fromName == this.fromName &&
          other.toName == this.toName &&
          other.amount == this.amount &&
          other.notes == this.notes &&
          other.transferDate == this.transferDate &&
          other.createdAt == this.createdAt);
}

class TransfersCompanion extends UpdateCompanion<Transfer> {
  final Value<String> id;
  final Value<String> transferType;
  final Value<String> fromId;
  final Value<String> toId;
  final Value<String> fromName;
  final Value<String> toName;
  final Value<double> amount;
  final Value<String?> notes;
  final Value<String> transferDate;
  final Value<String> createdAt;
  final Value<int> rowid;
  const TransfersCompanion({
    this.id = const Value.absent(),
    this.transferType = const Value.absent(),
    this.fromId = const Value.absent(),
    this.toId = const Value.absent(),
    this.fromName = const Value.absent(),
    this.toName = const Value.absent(),
    this.amount = const Value.absent(),
    this.notes = const Value.absent(),
    this.transferDate = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  TransfersCompanion.insert({
    required String id,
    required String transferType,
    required String fromId,
    required String toId,
    required String fromName,
    required String toName,
    required double amount,
    this.notes = const Value.absent(),
    required String transferDate,
    required String createdAt,
    this.rowid = const Value.absent(),
  })  : id = Value(id),
        transferType = Value(transferType),
        fromId = Value(fromId),
        toId = Value(toId),
        fromName = Value(fromName),
        toName = Value(toName),
        amount = Value(amount),
        transferDate = Value(transferDate),
        createdAt = Value(createdAt);
  static Insertable<Transfer> custom({
    Expression<String>? id,
    Expression<String>? transferType,
    Expression<String>? fromId,
    Expression<String>? toId,
    Expression<String>? fromName,
    Expression<String>? toName,
    Expression<double>? amount,
    Expression<String>? notes,
    Expression<String>? transferDate,
    Expression<String>? createdAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (transferType != null) 'transfer_type': transferType,
      if (fromId != null) 'from_id': fromId,
      if (toId != null) 'to_id': toId,
      if (fromName != null) 'from_name': fromName,
      if (toName != null) 'to_name': toName,
      if (amount != null) 'amount': amount,
      if (notes != null) 'notes': notes,
      if (transferDate != null) 'transfer_date': transferDate,
      if (createdAt != null) 'created_at': createdAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  TransfersCompanion copyWith(
      {Value<String>? id,
      Value<String>? transferType,
      Value<String>? fromId,
      Value<String>? toId,
      Value<String>? fromName,
      Value<String>? toName,
      Value<double>? amount,
      Value<String?>? notes,
      Value<String>? transferDate,
      Value<String>? createdAt,
      Value<int>? rowid}) {
    return TransfersCompanion(
      id: id ?? this.id,
      transferType: transferType ?? this.transferType,
      fromId: fromId ?? this.fromId,
      toId: toId ?? this.toId,
      fromName: fromName ?? this.fromName,
      toName: toName ?? this.toName,
      amount: amount ?? this.amount,
      notes: notes ?? this.notes,
      transferDate: transferDate ?? this.transferDate,
      createdAt: createdAt ?? this.createdAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (transferType.present) {
      map['transfer_type'] = Variable<String>(transferType.value);
    }
    if (fromId.present) {
      map['from_id'] = Variable<String>(fromId.value);
    }
    if (toId.present) {
      map['to_id'] = Variable<String>(toId.value);
    }
    if (fromName.present) {
      map['from_name'] = Variable<String>(fromName.value);
    }
    if (toName.present) {
      map['to_name'] = Variable<String>(toName.value);
    }
    if (amount.present) {
      map['amount'] = Variable<double>(amount.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    if (transferDate.present) {
      map['transfer_date'] = Variable<String>(transferDate.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<String>(createdAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('TransfersCompanion(')
          ..write('id: $id, ')
          ..write('transferType: $transferType, ')
          ..write('fromId: $fromId, ')
          ..write('toId: $toId, ')
          ..write('fromName: $fromName, ')
          ..write('toName: $toName, ')
          ..write('amount: $amount, ')
          ..write('notes: $notes, ')
          ..write('transferDate: $transferDate, ')
          ..write('createdAt: $createdAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $DebtsTable extends Debts with TableInfo<$DebtsTable, Debt> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $DebtsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _personNameMeta =
      const VerificationMeta('personName');
  @override
  late final GeneratedColumn<String> personName = GeneratedColumn<String>(
      'person_name', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _amountMeta = const VerificationMeta('amount');
  @override
  late final GeneratedColumn<double> amount = GeneratedColumn<double>(
      'amount', aliasedName, false,
      type: DriftSqlType.double, requiredDuringInsert: true);
  static const VerificationMeta _descriptionMeta =
      const VerificationMeta('description');
  @override
  late final GeneratedColumn<String> description = GeneratedColumn<String>(
      'description', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _isOwedByMeMeta =
      const VerificationMeta('isOwedByMe');
  @override
  late final GeneratedColumn<bool> isOwedByMe = GeneratedColumn<bool>(
      'is_owed_by_me', aliasedName, false,
      type: DriftSqlType.bool,
      requiredDuringInsert: true,
      defaultConstraints: GeneratedColumn.constraintIsAlways(
          'CHECK ("is_owed_by_me" IN (0, 1))'));
  static const VerificationMeta _isSettledMeta =
      const VerificationMeta('isSettled');
  @override
  late final GeneratedColumn<bool> isSettled = GeneratedColumn<bool>(
      'is_settled', aliasedName, false,
      type: DriftSqlType.bool,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('CHECK ("is_settled" IN (0, 1))'),
      defaultValue: const Constant(false));
  static const VerificationMeta _dueDateMeta =
      const VerificationMeta('dueDate');
  @override
  late final GeneratedColumn<String> dueDate = GeneratedColumn<String>(
      'due_date', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _isFromBankAccountMeta =
      const VerificationMeta('isFromBankAccount');
  @override
  late final GeneratedColumn<bool> isFromBankAccount = GeneratedColumn<bool>(
      'is_from_bank_account', aliasedName, false,
      type: DriftSqlType.bool,
      requiredDuringInsert: false,
      defaultConstraints: GeneratedColumn.constraintIsAlways(
          'CHECK ("is_from_bank_account" IN (0, 1))'),
      defaultValue: const Constant(false));
  static const VerificationMeta _bankAccountIdMeta =
      const VerificationMeta('bankAccountId');
  @override
  late final GeneratedColumn<String> bankAccountId = GeneratedColumn<String>(
      'bank_account_id', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _createdAtMeta =
      const VerificationMeta('createdAt');
  @override
  late final GeneratedColumn<String> createdAt = GeneratedColumn<String>(
      'created_at', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _updatedAtMeta =
      const VerificationMeta('updatedAt');
  @override
  late final GeneratedColumn<String> updatedAt = GeneratedColumn<String>(
      'updated_at', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  @override
  List<GeneratedColumn> get $columns => [
        id,
        personName,
        amount,
        description,
        isOwedByMe,
        isSettled,
        dueDate,
        isFromBankAccount,
        bankAccountId,
        createdAt,
        updatedAt
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'debts';
  @override
  VerificationContext validateIntegrity(Insertable<Debt> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('person_name')) {
      context.handle(
          _personNameMeta,
          personName.isAcceptableOrUnknown(
              data['person_name']!, _personNameMeta));
    } else if (isInserting) {
      context.missing(_personNameMeta);
    }
    if (data.containsKey('amount')) {
      context.handle(_amountMeta,
          amount.isAcceptableOrUnknown(data['amount']!, _amountMeta));
    } else if (isInserting) {
      context.missing(_amountMeta);
    }
    if (data.containsKey('description')) {
      context.handle(
          _descriptionMeta,
          description.isAcceptableOrUnknown(
              data['description']!, _descriptionMeta));
    }
    if (data.containsKey('is_owed_by_me')) {
      context.handle(
          _isOwedByMeMeta,
          isOwedByMe.isAcceptableOrUnknown(
              data['is_owed_by_me']!, _isOwedByMeMeta));
    } else if (isInserting) {
      context.missing(_isOwedByMeMeta);
    }
    if (data.containsKey('is_settled')) {
      context.handle(_isSettledMeta,
          isSettled.isAcceptableOrUnknown(data['is_settled']!, _isSettledMeta));
    }
    if (data.containsKey('due_date')) {
      context.handle(_dueDateMeta,
          dueDate.isAcceptableOrUnknown(data['due_date']!, _dueDateMeta));
    }
    if (data.containsKey('is_from_bank_account')) {
      context.handle(
          _isFromBankAccountMeta,
          isFromBankAccount.isAcceptableOrUnknown(
              data['is_from_bank_account']!, _isFromBankAccountMeta));
    }
    if (data.containsKey('bank_account_id')) {
      context.handle(
          _bankAccountIdMeta,
          bankAccountId.isAcceptableOrUnknown(
              data['bank_account_id']!, _bankAccountIdMeta));
    }
    if (data.containsKey('created_at')) {
      context.handle(_createdAtMeta,
          createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta));
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(_updatedAtMeta,
          updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta));
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Debt map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Debt(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      personName: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}person_name'])!,
      amount: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}amount'])!,
      description: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}description']),
      isOwedByMe: attachedDatabase.typeMapping
          .read(DriftSqlType.bool, data['${effectivePrefix}is_owed_by_me'])!,
      isSettled: attachedDatabase.typeMapping
          .read(DriftSqlType.bool, data['${effectivePrefix}is_settled'])!,
      dueDate: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}due_date']),
      isFromBankAccount: attachedDatabase.typeMapping.read(
          DriftSqlType.bool, data['${effectivePrefix}is_from_bank_account'])!,
      bankAccountId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}bank_account_id']),
      createdAt: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}created_at'])!,
      updatedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}updated_at'])!,
    );
  }

  @override
  $DebtsTable createAlias(String alias) {
    return $DebtsTable(attachedDatabase, alias);
  }
}

class Debt extends DataClass implements Insertable<Debt> {
  final String id;
  final String personName;
  final double amount;
  final String? description;
  final bool isOwedByMe;
  final bool isSettled;
  final String? dueDate;
  final bool isFromBankAccount;
  final String? bankAccountId;
  final String createdAt;
  final String updatedAt;
  const Debt(
      {required this.id,
      required this.personName,
      required this.amount,
      this.description,
      required this.isOwedByMe,
      required this.isSettled,
      this.dueDate,
      required this.isFromBankAccount,
      this.bankAccountId,
      required this.createdAt,
      required this.updatedAt});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['person_name'] = Variable<String>(personName);
    map['amount'] = Variable<double>(amount);
    if (!nullToAbsent || description != null) {
      map['description'] = Variable<String>(description);
    }
    map['is_owed_by_me'] = Variable<bool>(isOwedByMe);
    map['is_settled'] = Variable<bool>(isSettled);
    if (!nullToAbsent || dueDate != null) {
      map['due_date'] = Variable<String>(dueDate);
    }
    map['is_from_bank_account'] = Variable<bool>(isFromBankAccount);
    if (!nullToAbsent || bankAccountId != null) {
      map['bank_account_id'] = Variable<String>(bankAccountId);
    }
    map['created_at'] = Variable<String>(createdAt);
    map['updated_at'] = Variable<String>(updatedAt);
    return map;
  }

  DebtsCompanion toCompanion(bool nullToAbsent) {
    return DebtsCompanion(
      id: Value(id),
      personName: Value(personName),
      amount: Value(amount),
      description: description == null && nullToAbsent
          ? const Value.absent()
          : Value(description),
      isOwedByMe: Value(isOwedByMe),
      isSettled: Value(isSettled),
      dueDate: dueDate == null && nullToAbsent
          ? const Value.absent()
          : Value(dueDate),
      isFromBankAccount: Value(isFromBankAccount),
      bankAccountId: bankAccountId == null && nullToAbsent
          ? const Value.absent()
          : Value(bankAccountId),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory Debt.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Debt(
      id: serializer.fromJson<String>(json['id']),
      personName: serializer.fromJson<String>(json['personName']),
      amount: serializer.fromJson<double>(json['amount']),
      description: serializer.fromJson<String?>(json['description']),
      isOwedByMe: serializer.fromJson<bool>(json['isOwedByMe']),
      isSettled: serializer.fromJson<bool>(json['isSettled']),
      dueDate: serializer.fromJson<String?>(json['dueDate']),
      isFromBankAccount: serializer.fromJson<bool>(json['isFromBankAccount']),
      bankAccountId: serializer.fromJson<String?>(json['bankAccountId']),
      createdAt: serializer.fromJson<String>(json['createdAt']),
      updatedAt: serializer.fromJson<String>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'personName': serializer.toJson<String>(personName),
      'amount': serializer.toJson<double>(amount),
      'description': serializer.toJson<String?>(description),
      'isOwedByMe': serializer.toJson<bool>(isOwedByMe),
      'isSettled': serializer.toJson<bool>(isSettled),
      'dueDate': serializer.toJson<String?>(dueDate),
      'isFromBankAccount': serializer.toJson<bool>(isFromBankAccount),
      'bankAccountId': serializer.toJson<String?>(bankAccountId),
      'createdAt': serializer.toJson<String>(createdAt),
      'updatedAt': serializer.toJson<String>(updatedAt),
    };
  }

  Debt copyWith(
          {String? id,
          String? personName,
          double? amount,
          Value<String?> description = const Value.absent(),
          bool? isOwedByMe,
          bool? isSettled,
          Value<String?> dueDate = const Value.absent(),
          bool? isFromBankAccount,
          Value<String?> bankAccountId = const Value.absent(),
          String? createdAt,
          String? updatedAt}) =>
      Debt(
        id: id ?? this.id,
        personName: personName ?? this.personName,
        amount: amount ?? this.amount,
        description: description.present ? description.value : this.description,
        isOwedByMe: isOwedByMe ?? this.isOwedByMe,
        isSettled: isSettled ?? this.isSettled,
        dueDate: dueDate.present ? dueDate.value : this.dueDate,
        isFromBankAccount: isFromBankAccount ?? this.isFromBankAccount,
        bankAccountId:
            bankAccountId.present ? bankAccountId.value : this.bankAccountId,
        createdAt: createdAt ?? this.createdAt,
        updatedAt: updatedAt ?? this.updatedAt,
      );
  Debt copyWithCompanion(DebtsCompanion data) {
    return Debt(
      id: data.id.present ? data.id.value : this.id,
      personName:
          data.personName.present ? data.personName.value : this.personName,
      amount: data.amount.present ? data.amount.value : this.amount,
      description:
          data.description.present ? data.description.value : this.description,
      isOwedByMe:
          data.isOwedByMe.present ? data.isOwedByMe.value : this.isOwedByMe,
      isSettled: data.isSettled.present ? data.isSettled.value : this.isSettled,
      dueDate: data.dueDate.present ? data.dueDate.value : this.dueDate,
      isFromBankAccount: data.isFromBankAccount.present
          ? data.isFromBankAccount.value
          : this.isFromBankAccount,
      bankAccountId: data.bankAccountId.present
          ? data.bankAccountId.value
          : this.bankAccountId,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Debt(')
          ..write('id: $id, ')
          ..write('personName: $personName, ')
          ..write('amount: $amount, ')
          ..write('description: $description, ')
          ..write('isOwedByMe: $isOwedByMe, ')
          ..write('isSettled: $isSettled, ')
          ..write('dueDate: $dueDate, ')
          ..write('isFromBankAccount: $isFromBankAccount, ')
          ..write('bankAccountId: $bankAccountId, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
      id,
      personName,
      amount,
      description,
      isOwedByMe,
      isSettled,
      dueDate,
      isFromBankAccount,
      bankAccountId,
      createdAt,
      updatedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Debt &&
          other.id == this.id &&
          other.personName == this.personName &&
          other.amount == this.amount &&
          other.description == this.description &&
          other.isOwedByMe == this.isOwedByMe &&
          other.isSettled == this.isSettled &&
          other.dueDate == this.dueDate &&
          other.isFromBankAccount == this.isFromBankAccount &&
          other.bankAccountId == this.bankAccountId &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class DebtsCompanion extends UpdateCompanion<Debt> {
  final Value<String> id;
  final Value<String> personName;
  final Value<double> amount;
  final Value<String?> description;
  final Value<bool> isOwedByMe;
  final Value<bool> isSettled;
  final Value<String?> dueDate;
  final Value<bool> isFromBankAccount;
  final Value<String?> bankAccountId;
  final Value<String> createdAt;
  final Value<String> updatedAt;
  final Value<int> rowid;
  const DebtsCompanion({
    this.id = const Value.absent(),
    this.personName = const Value.absent(),
    this.amount = const Value.absent(),
    this.description = const Value.absent(),
    this.isOwedByMe = const Value.absent(),
    this.isSettled = const Value.absent(),
    this.dueDate = const Value.absent(),
    this.isFromBankAccount = const Value.absent(),
    this.bankAccountId = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  DebtsCompanion.insert({
    required String id,
    required String personName,
    required double amount,
    this.description = const Value.absent(),
    required bool isOwedByMe,
    this.isSettled = const Value.absent(),
    this.dueDate = const Value.absent(),
    this.isFromBankAccount = const Value.absent(),
    this.bankAccountId = const Value.absent(),
    required String createdAt,
    required String updatedAt,
    this.rowid = const Value.absent(),
  })  : id = Value(id),
        personName = Value(personName),
        amount = Value(amount),
        isOwedByMe = Value(isOwedByMe),
        createdAt = Value(createdAt),
        updatedAt = Value(updatedAt);
  static Insertable<Debt> custom({
    Expression<String>? id,
    Expression<String>? personName,
    Expression<double>? amount,
    Expression<String>? description,
    Expression<bool>? isOwedByMe,
    Expression<bool>? isSettled,
    Expression<String>? dueDate,
    Expression<bool>? isFromBankAccount,
    Expression<String>? bankAccountId,
    Expression<String>? createdAt,
    Expression<String>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (personName != null) 'person_name': personName,
      if (amount != null) 'amount': amount,
      if (description != null) 'description': description,
      if (isOwedByMe != null) 'is_owed_by_me': isOwedByMe,
      if (isSettled != null) 'is_settled': isSettled,
      if (dueDate != null) 'due_date': dueDate,
      if (isFromBankAccount != null) 'is_from_bank_account': isFromBankAccount,
      if (bankAccountId != null) 'bank_account_id': bankAccountId,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  DebtsCompanion copyWith(
      {Value<String>? id,
      Value<String>? personName,
      Value<double>? amount,
      Value<String?>? description,
      Value<bool>? isOwedByMe,
      Value<bool>? isSettled,
      Value<String?>? dueDate,
      Value<bool>? isFromBankAccount,
      Value<String?>? bankAccountId,
      Value<String>? createdAt,
      Value<String>? updatedAt,
      Value<int>? rowid}) {
    return DebtsCompanion(
      id: id ?? this.id,
      personName: personName ?? this.personName,
      amount: amount ?? this.amount,
      description: description ?? this.description,
      isOwedByMe: isOwedByMe ?? this.isOwedByMe,
      isSettled: isSettled ?? this.isSettled,
      dueDate: dueDate ?? this.dueDate,
      isFromBankAccount: isFromBankAccount ?? this.isFromBankAccount,
      bankAccountId: bankAccountId ?? this.bankAccountId,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (personName.present) {
      map['person_name'] = Variable<String>(personName.value);
    }
    if (amount.present) {
      map['amount'] = Variable<double>(amount.value);
    }
    if (description.present) {
      map['description'] = Variable<String>(description.value);
    }
    if (isOwedByMe.present) {
      map['is_owed_by_me'] = Variable<bool>(isOwedByMe.value);
    }
    if (isSettled.present) {
      map['is_settled'] = Variable<bool>(isSettled.value);
    }
    if (dueDate.present) {
      map['due_date'] = Variable<String>(dueDate.value);
    }
    if (isFromBankAccount.present) {
      map['is_from_bank_account'] = Variable<bool>(isFromBankAccount.value);
    }
    if (bankAccountId.present) {
      map['bank_account_id'] = Variable<String>(bankAccountId.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<String>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<String>(updatedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('DebtsCompanion(')
          ..write('id: $id, ')
          ..write('personName: $personName, ')
          ..write('amount: $amount, ')
          ..write('description: $description, ')
          ..write('isOwedByMe: $isOwedByMe, ')
          ..write('isSettled: $isSettled, ')
          ..write('dueDate: $dueDate, ')
          ..write('isFromBankAccount: $isFromBankAccount, ')
          ..write('bankAccountId: $bankAccountId, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $SavingsGoalsTable extends SavingsGoals
    with TableInfo<$SavingsGoalsTable, SavingsGoal> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SavingsGoalsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _titleMeta = const VerificationMeta('title');
  @override
  late final GeneratedColumn<String> title = GeneratedColumn<String>(
      'title', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _targetAmountMeta =
      const VerificationMeta('targetAmount');
  @override
  late final GeneratedColumn<double> targetAmount = GeneratedColumn<double>(
      'target_amount', aliasedName, false,
      type: DriftSqlType.double, requiredDuringInsert: true);
  static const VerificationMeta _currentAmountMeta =
      const VerificationMeta('currentAmount');
  @override
  late final GeneratedColumn<double> currentAmount = GeneratedColumn<double>(
      'current_amount', aliasedName, false,
      type: DriftSqlType.double,
      requiredDuringInsert: false,
      defaultValue: const Constant(0));
  static const VerificationMeta _targetDateMeta =
      const VerificationMeta('targetDate');
  @override
  late final GeneratedColumn<String> targetDate = GeneratedColumn<String>(
      'target_date', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _isCompletedMeta =
      const VerificationMeta('isCompleted');
  @override
  late final GeneratedColumn<bool> isCompleted = GeneratedColumn<bool>(
      'is_completed', aliasedName, false,
      type: DriftSqlType.bool,
      requiredDuringInsert: false,
      defaultConstraints: GeneratedColumn.constraintIsAlways(
          'CHECK ("is_completed" IN (0, 1))'),
      defaultValue: const Constant(false));
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  @override
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
      'notes', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _createdAtMeta =
      const VerificationMeta('createdAt');
  @override
  late final GeneratedColumn<String> createdAt = GeneratedColumn<String>(
      'created_at', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _updatedAtMeta =
      const VerificationMeta('updatedAt');
  @override
  late final GeneratedColumn<String> updatedAt = GeneratedColumn<String>(
      'updated_at', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  @override
  List<GeneratedColumn> get $columns => [
        id,
        title,
        targetAmount,
        currentAmount,
        targetDate,
        isCompleted,
        notes,
        createdAt,
        updatedAt
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'savings_goals';
  @override
  VerificationContext validateIntegrity(Insertable<SavingsGoal> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('title')) {
      context.handle(
          _titleMeta, title.isAcceptableOrUnknown(data['title']!, _titleMeta));
    } else if (isInserting) {
      context.missing(_titleMeta);
    }
    if (data.containsKey('target_amount')) {
      context.handle(
          _targetAmountMeta,
          targetAmount.isAcceptableOrUnknown(
              data['target_amount']!, _targetAmountMeta));
    } else if (isInserting) {
      context.missing(_targetAmountMeta);
    }
    if (data.containsKey('current_amount')) {
      context.handle(
          _currentAmountMeta,
          currentAmount.isAcceptableOrUnknown(
              data['current_amount']!, _currentAmountMeta));
    }
    if (data.containsKey('target_date')) {
      context.handle(
          _targetDateMeta,
          targetDate.isAcceptableOrUnknown(
              data['target_date']!, _targetDateMeta));
    }
    if (data.containsKey('is_completed')) {
      context.handle(
          _isCompletedMeta,
          isCompleted.isAcceptableOrUnknown(
              data['is_completed']!, _isCompletedMeta));
    }
    if (data.containsKey('notes')) {
      context.handle(
          _notesMeta, notes.isAcceptableOrUnknown(data['notes']!, _notesMeta));
    }
    if (data.containsKey('created_at')) {
      context.handle(_createdAtMeta,
          createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta));
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(_updatedAtMeta,
          updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta));
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  SavingsGoal map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SavingsGoal(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      title: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}title'])!,
      targetAmount: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}target_amount'])!,
      currentAmount: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}current_amount'])!,
      targetDate: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}target_date']),
      isCompleted: attachedDatabase.typeMapping
          .read(DriftSqlType.bool, data['${effectivePrefix}is_completed'])!,
      notes: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}notes']),
      createdAt: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}created_at'])!,
      updatedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}updated_at'])!,
    );
  }

  @override
  $SavingsGoalsTable createAlias(String alias) {
    return $SavingsGoalsTable(attachedDatabase, alias);
  }
}

class SavingsGoal extends DataClass implements Insertable<SavingsGoal> {
  final String id;
  final String title;
  final double targetAmount;
  final double currentAmount;
  final String? targetDate;
  final bool isCompleted;
  final String? notes;
  final String createdAt;
  final String updatedAt;
  const SavingsGoal(
      {required this.id,
      required this.title,
      required this.targetAmount,
      required this.currentAmount,
      this.targetDate,
      required this.isCompleted,
      this.notes,
      required this.createdAt,
      required this.updatedAt});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['title'] = Variable<String>(title);
    map['target_amount'] = Variable<double>(targetAmount);
    map['current_amount'] = Variable<double>(currentAmount);
    if (!nullToAbsent || targetDate != null) {
      map['target_date'] = Variable<String>(targetDate);
    }
    map['is_completed'] = Variable<bool>(isCompleted);
    if (!nullToAbsent || notes != null) {
      map['notes'] = Variable<String>(notes);
    }
    map['created_at'] = Variable<String>(createdAt);
    map['updated_at'] = Variable<String>(updatedAt);
    return map;
  }

  SavingsGoalsCompanion toCompanion(bool nullToAbsent) {
    return SavingsGoalsCompanion(
      id: Value(id),
      title: Value(title),
      targetAmount: Value(targetAmount),
      currentAmount: Value(currentAmount),
      targetDate: targetDate == null && nullToAbsent
          ? const Value.absent()
          : Value(targetDate),
      isCompleted: Value(isCompleted),
      notes:
          notes == null && nullToAbsent ? const Value.absent() : Value(notes),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory SavingsGoal.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SavingsGoal(
      id: serializer.fromJson<String>(json['id']),
      title: serializer.fromJson<String>(json['title']),
      targetAmount: serializer.fromJson<double>(json['targetAmount']),
      currentAmount: serializer.fromJson<double>(json['currentAmount']),
      targetDate: serializer.fromJson<String?>(json['targetDate']),
      isCompleted: serializer.fromJson<bool>(json['isCompleted']),
      notes: serializer.fromJson<String?>(json['notes']),
      createdAt: serializer.fromJson<String>(json['createdAt']),
      updatedAt: serializer.fromJson<String>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'title': serializer.toJson<String>(title),
      'targetAmount': serializer.toJson<double>(targetAmount),
      'currentAmount': serializer.toJson<double>(currentAmount),
      'targetDate': serializer.toJson<String?>(targetDate),
      'isCompleted': serializer.toJson<bool>(isCompleted),
      'notes': serializer.toJson<String?>(notes),
      'createdAt': serializer.toJson<String>(createdAt),
      'updatedAt': serializer.toJson<String>(updatedAt),
    };
  }

  SavingsGoal copyWith(
          {String? id,
          String? title,
          double? targetAmount,
          double? currentAmount,
          Value<String?> targetDate = const Value.absent(),
          bool? isCompleted,
          Value<String?> notes = const Value.absent(),
          String? createdAt,
          String? updatedAt}) =>
      SavingsGoal(
        id: id ?? this.id,
        title: title ?? this.title,
        targetAmount: targetAmount ?? this.targetAmount,
        currentAmount: currentAmount ?? this.currentAmount,
        targetDate: targetDate.present ? targetDate.value : this.targetDate,
        isCompleted: isCompleted ?? this.isCompleted,
        notes: notes.present ? notes.value : this.notes,
        createdAt: createdAt ?? this.createdAt,
        updatedAt: updatedAt ?? this.updatedAt,
      );
  SavingsGoal copyWithCompanion(SavingsGoalsCompanion data) {
    return SavingsGoal(
      id: data.id.present ? data.id.value : this.id,
      title: data.title.present ? data.title.value : this.title,
      targetAmount: data.targetAmount.present
          ? data.targetAmount.value
          : this.targetAmount,
      currentAmount: data.currentAmount.present
          ? data.currentAmount.value
          : this.currentAmount,
      targetDate:
          data.targetDate.present ? data.targetDate.value : this.targetDate,
      isCompleted:
          data.isCompleted.present ? data.isCompleted.value : this.isCompleted,
      notes: data.notes.present ? data.notes.value : this.notes,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SavingsGoal(')
          ..write('id: $id, ')
          ..write('title: $title, ')
          ..write('targetAmount: $targetAmount, ')
          ..write('currentAmount: $currentAmount, ')
          ..write('targetDate: $targetDate, ')
          ..write('isCompleted: $isCompleted, ')
          ..write('notes: $notes, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, title, targetAmount, currentAmount,
      targetDate, isCompleted, notes, createdAt, updatedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SavingsGoal &&
          other.id == this.id &&
          other.title == this.title &&
          other.targetAmount == this.targetAmount &&
          other.currentAmount == this.currentAmount &&
          other.targetDate == this.targetDate &&
          other.isCompleted == this.isCompleted &&
          other.notes == this.notes &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class SavingsGoalsCompanion extends UpdateCompanion<SavingsGoal> {
  final Value<String> id;
  final Value<String> title;
  final Value<double> targetAmount;
  final Value<double> currentAmount;
  final Value<String?> targetDate;
  final Value<bool> isCompleted;
  final Value<String?> notes;
  final Value<String> createdAt;
  final Value<String> updatedAt;
  final Value<int> rowid;
  const SavingsGoalsCompanion({
    this.id = const Value.absent(),
    this.title = const Value.absent(),
    this.targetAmount = const Value.absent(),
    this.currentAmount = const Value.absent(),
    this.targetDate = const Value.absent(),
    this.isCompleted = const Value.absent(),
    this.notes = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  SavingsGoalsCompanion.insert({
    required String id,
    required String title,
    required double targetAmount,
    this.currentAmount = const Value.absent(),
    this.targetDate = const Value.absent(),
    this.isCompleted = const Value.absent(),
    this.notes = const Value.absent(),
    required String createdAt,
    required String updatedAt,
    this.rowid = const Value.absent(),
  })  : id = Value(id),
        title = Value(title),
        targetAmount = Value(targetAmount),
        createdAt = Value(createdAt),
        updatedAt = Value(updatedAt);
  static Insertable<SavingsGoal> custom({
    Expression<String>? id,
    Expression<String>? title,
    Expression<double>? targetAmount,
    Expression<double>? currentAmount,
    Expression<String>? targetDate,
    Expression<bool>? isCompleted,
    Expression<String>? notes,
    Expression<String>? createdAt,
    Expression<String>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (title != null) 'title': title,
      if (targetAmount != null) 'target_amount': targetAmount,
      if (currentAmount != null) 'current_amount': currentAmount,
      if (targetDate != null) 'target_date': targetDate,
      if (isCompleted != null) 'is_completed': isCompleted,
      if (notes != null) 'notes': notes,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  SavingsGoalsCompanion copyWith(
      {Value<String>? id,
      Value<String>? title,
      Value<double>? targetAmount,
      Value<double>? currentAmount,
      Value<String?>? targetDate,
      Value<bool>? isCompleted,
      Value<String?>? notes,
      Value<String>? createdAt,
      Value<String>? updatedAt,
      Value<int>? rowid}) {
    return SavingsGoalsCompanion(
      id: id ?? this.id,
      title: title ?? this.title,
      targetAmount: targetAmount ?? this.targetAmount,
      currentAmount: currentAmount ?? this.currentAmount,
      targetDate: targetDate ?? this.targetDate,
      isCompleted: isCompleted ?? this.isCompleted,
      notes: notes ?? this.notes,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (targetAmount.present) {
      map['target_amount'] = Variable<double>(targetAmount.value);
    }
    if (currentAmount.present) {
      map['current_amount'] = Variable<double>(currentAmount.value);
    }
    if (targetDate.present) {
      map['target_date'] = Variable<String>(targetDate.value);
    }
    if (isCompleted.present) {
      map['is_completed'] = Variable<bool>(isCompleted.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<String>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<String>(updatedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SavingsGoalsCompanion(')
          ..write('id: $id, ')
          ..write('title: $title, ')
          ..write('targetAmount: $targetAmount, ')
          ..write('currentAmount: $currentAmount, ')
          ..write('targetDate: $targetDate, ')
          ..write('isCompleted: $isCompleted, ')
          ..write('notes: $notes, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $InvestmentsTable extends Investments
    with TableInfo<$InvestmentsTable, Investment> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $InvestmentsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
      'name', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _platformMeta =
      const VerificationMeta('platform');
  @override
  late final GeneratedColumn<String> platform = GeneratedColumn<String>(
      'platform', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _amountInvestedMeta =
      const VerificationMeta('amountInvested');
  @override
  late final GeneratedColumn<double> amountInvested = GeneratedColumn<double>(
      'amount_invested', aliasedName, false,
      type: DriftSqlType.double, requiredDuringInsert: true);
  static const VerificationMeta _profitEarnedMeta =
      const VerificationMeta('profitEarned');
  @override
  late final GeneratedColumn<double> profitEarned = GeneratedColumn<double>(
      'profit_earned', aliasedName, false,
      type: DriftSqlType.double,
      requiredDuringInsert: false,
      defaultValue: const Constant(0));
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  @override
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
      'notes', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _startDateMeta =
      const VerificationMeta('startDate');
  @override
  late final GeneratedColumn<String> startDate = GeneratedColumn<String>(
      'start_date', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _createdAtMeta =
      const VerificationMeta('createdAt');
  @override
  late final GeneratedColumn<String> createdAt = GeneratedColumn<String>(
      'created_at', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _updatedAtMeta =
      const VerificationMeta('updatedAt');
  @override
  late final GeneratedColumn<String> updatedAt = GeneratedColumn<String>(
      'updated_at', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  @override
  List<GeneratedColumn> get $columns => [
        id,
        name,
        platform,
        amountInvested,
        profitEarned,
        notes,
        startDate,
        createdAt,
        updatedAt
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'investments';
  @override
  VerificationContext validateIntegrity(Insertable<Investment> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
          _nameMeta, name.isAcceptableOrUnknown(data['name']!, _nameMeta));
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('platform')) {
      context.handle(_platformMeta,
          platform.isAcceptableOrUnknown(data['platform']!, _platformMeta));
    }
    if (data.containsKey('amount_invested')) {
      context.handle(
          _amountInvestedMeta,
          amountInvested.isAcceptableOrUnknown(
              data['amount_invested']!, _amountInvestedMeta));
    } else if (isInserting) {
      context.missing(_amountInvestedMeta);
    }
    if (data.containsKey('profit_earned')) {
      context.handle(
          _profitEarnedMeta,
          profitEarned.isAcceptableOrUnknown(
              data['profit_earned']!, _profitEarnedMeta));
    }
    if (data.containsKey('notes')) {
      context.handle(
          _notesMeta, notes.isAcceptableOrUnknown(data['notes']!, _notesMeta));
    }
    if (data.containsKey('start_date')) {
      context.handle(_startDateMeta,
          startDate.isAcceptableOrUnknown(data['start_date']!, _startDateMeta));
    } else if (isInserting) {
      context.missing(_startDateMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(_createdAtMeta,
          createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta));
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(_updatedAtMeta,
          updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta));
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Investment map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Investment(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      name: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}name'])!,
      platform: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}platform']),
      amountInvested: attachedDatabase.typeMapping.read(
          DriftSqlType.double, data['${effectivePrefix}amount_invested'])!,
      profitEarned: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}profit_earned'])!,
      notes: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}notes']),
      startDate: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}start_date'])!,
      createdAt: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}created_at'])!,
      updatedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}updated_at'])!,
    );
  }

  @override
  $InvestmentsTable createAlias(String alias) {
    return $InvestmentsTable(attachedDatabase, alias);
  }
}

class Investment extends DataClass implements Insertable<Investment> {
  final String id;
  final String name;
  final String? platform;
  final double amountInvested;
  final double profitEarned;
  final String? notes;
  final String startDate;
  final String createdAt;
  final String updatedAt;
  const Investment(
      {required this.id,
      required this.name,
      this.platform,
      required this.amountInvested,
      required this.profitEarned,
      this.notes,
      required this.startDate,
      required this.createdAt,
      required this.updatedAt});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['name'] = Variable<String>(name);
    if (!nullToAbsent || platform != null) {
      map['platform'] = Variable<String>(platform);
    }
    map['amount_invested'] = Variable<double>(amountInvested);
    map['profit_earned'] = Variable<double>(profitEarned);
    if (!nullToAbsent || notes != null) {
      map['notes'] = Variable<String>(notes);
    }
    map['start_date'] = Variable<String>(startDate);
    map['created_at'] = Variable<String>(createdAt);
    map['updated_at'] = Variable<String>(updatedAt);
    return map;
  }

  InvestmentsCompanion toCompanion(bool nullToAbsent) {
    return InvestmentsCompanion(
      id: Value(id),
      name: Value(name),
      platform: platform == null && nullToAbsent
          ? const Value.absent()
          : Value(platform),
      amountInvested: Value(amountInvested),
      profitEarned: Value(profitEarned),
      notes:
          notes == null && nullToAbsent ? const Value.absent() : Value(notes),
      startDate: Value(startDate),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory Investment.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Investment(
      id: serializer.fromJson<String>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      platform: serializer.fromJson<String?>(json['platform']),
      amountInvested: serializer.fromJson<double>(json['amountInvested']),
      profitEarned: serializer.fromJson<double>(json['profitEarned']),
      notes: serializer.fromJson<String?>(json['notes']),
      startDate: serializer.fromJson<String>(json['startDate']),
      createdAt: serializer.fromJson<String>(json['createdAt']),
      updatedAt: serializer.fromJson<String>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'name': serializer.toJson<String>(name),
      'platform': serializer.toJson<String?>(platform),
      'amountInvested': serializer.toJson<double>(amountInvested),
      'profitEarned': serializer.toJson<double>(profitEarned),
      'notes': serializer.toJson<String?>(notes),
      'startDate': serializer.toJson<String>(startDate),
      'createdAt': serializer.toJson<String>(createdAt),
      'updatedAt': serializer.toJson<String>(updatedAt),
    };
  }

  Investment copyWith(
          {String? id,
          String? name,
          Value<String?> platform = const Value.absent(),
          double? amountInvested,
          double? profitEarned,
          Value<String?> notes = const Value.absent(),
          String? startDate,
          String? createdAt,
          String? updatedAt}) =>
      Investment(
        id: id ?? this.id,
        name: name ?? this.name,
        platform: platform.present ? platform.value : this.platform,
        amountInvested: amountInvested ?? this.amountInvested,
        profitEarned: profitEarned ?? this.profitEarned,
        notes: notes.present ? notes.value : this.notes,
        startDate: startDate ?? this.startDate,
        createdAt: createdAt ?? this.createdAt,
        updatedAt: updatedAt ?? this.updatedAt,
      );
  Investment copyWithCompanion(InvestmentsCompanion data) {
    return Investment(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      platform: data.platform.present ? data.platform.value : this.platform,
      amountInvested: data.amountInvested.present
          ? data.amountInvested.value
          : this.amountInvested,
      profitEarned: data.profitEarned.present
          ? data.profitEarned.value
          : this.profitEarned,
      notes: data.notes.present ? data.notes.value : this.notes,
      startDate: data.startDate.present ? data.startDate.value : this.startDate,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Investment(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('platform: $platform, ')
          ..write('amountInvested: $amountInvested, ')
          ..write('profitEarned: $profitEarned, ')
          ..write('notes: $notes, ')
          ..write('startDate: $startDate, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, name, platform, amountInvested,
      profitEarned, notes, startDate, createdAt, updatedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Investment &&
          other.id == this.id &&
          other.name == this.name &&
          other.platform == this.platform &&
          other.amountInvested == this.amountInvested &&
          other.profitEarned == this.profitEarned &&
          other.notes == this.notes &&
          other.startDate == this.startDate &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class InvestmentsCompanion extends UpdateCompanion<Investment> {
  final Value<String> id;
  final Value<String> name;
  final Value<String?> platform;
  final Value<double> amountInvested;
  final Value<double> profitEarned;
  final Value<String?> notes;
  final Value<String> startDate;
  final Value<String> createdAt;
  final Value<String> updatedAt;
  final Value<int> rowid;
  const InvestmentsCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.platform = const Value.absent(),
    this.amountInvested = const Value.absent(),
    this.profitEarned = const Value.absent(),
    this.notes = const Value.absent(),
    this.startDate = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  InvestmentsCompanion.insert({
    required String id,
    required String name,
    this.platform = const Value.absent(),
    required double amountInvested,
    this.profitEarned = const Value.absent(),
    this.notes = const Value.absent(),
    required String startDate,
    required String createdAt,
    required String updatedAt,
    this.rowid = const Value.absent(),
  })  : id = Value(id),
        name = Value(name),
        amountInvested = Value(amountInvested),
        startDate = Value(startDate),
        createdAt = Value(createdAt),
        updatedAt = Value(updatedAt);
  static Insertable<Investment> custom({
    Expression<String>? id,
    Expression<String>? name,
    Expression<String>? platform,
    Expression<double>? amountInvested,
    Expression<double>? profitEarned,
    Expression<String>? notes,
    Expression<String>? startDate,
    Expression<String>? createdAt,
    Expression<String>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (platform != null) 'platform': platform,
      if (amountInvested != null) 'amount_invested': amountInvested,
      if (profitEarned != null) 'profit_earned': profitEarned,
      if (notes != null) 'notes': notes,
      if (startDate != null) 'start_date': startDate,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  InvestmentsCompanion copyWith(
      {Value<String>? id,
      Value<String>? name,
      Value<String?>? platform,
      Value<double>? amountInvested,
      Value<double>? profitEarned,
      Value<String?>? notes,
      Value<String>? startDate,
      Value<String>? createdAt,
      Value<String>? updatedAt,
      Value<int>? rowid}) {
    return InvestmentsCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      platform: platform ?? this.platform,
      amountInvested: amountInvested ?? this.amountInvested,
      profitEarned: profitEarned ?? this.profitEarned,
      notes: notes ?? this.notes,
      startDate: startDate ?? this.startDate,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (platform.present) {
      map['platform'] = Variable<String>(platform.value);
    }
    if (amountInvested.present) {
      map['amount_invested'] = Variable<double>(amountInvested.value);
    }
    if (profitEarned.present) {
      map['profit_earned'] = Variable<double>(profitEarned.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    if (startDate.present) {
      map['start_date'] = Variable<String>(startDate.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<String>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<String>(updatedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('InvestmentsCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('platform: $platform, ')
          ..write('amountInvested: $amountInvested, ')
          ..write('profitEarned: $profitEarned, ')
          ..write('notes: $notes, ')
          ..write('startDate: $startDate, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $CustomColorPresetsTable extends CustomColorPresets
    with TableInfo<$CustomColorPresetsTable, CustomColorPreset> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CustomColorPresetsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
      'name', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _lightPrimaryMeta =
      const VerificationMeta('lightPrimary');
  @override
  late final GeneratedColumn<int> lightPrimary = GeneratedColumn<int>(
      'light_primary', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _lightSecondaryMeta =
      const VerificationMeta('lightSecondary');
  @override
  late final GeneratedColumn<int> lightSecondary = GeneratedColumn<int>(
      'light_secondary', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _lightAccentMeta =
      const VerificationMeta('lightAccent');
  @override
  late final GeneratedColumn<int> lightAccent = GeneratedColumn<int>(
      'light_accent', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _lightScaffoldMeta =
      const VerificationMeta('lightScaffold');
  @override
  late final GeneratedColumn<int> lightScaffold = GeneratedColumn<int>(
      'light_scaffold', aliasedName, true,
      type: DriftSqlType.int, requiredDuringInsert: false);
  static const VerificationMeta _lightSurfaceMeta =
      const VerificationMeta('lightSurface');
  @override
  late final GeneratedColumn<int> lightSurface = GeneratedColumn<int>(
      'light_surface', aliasedName, true,
      type: DriftSqlType.int, requiredDuringInsert: false);
  static const VerificationMeta _darkPrimaryMeta =
      const VerificationMeta('darkPrimary');
  @override
  late final GeneratedColumn<int> darkPrimary = GeneratedColumn<int>(
      'dark_primary', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _darkSecondaryMeta =
      const VerificationMeta('darkSecondary');
  @override
  late final GeneratedColumn<int> darkSecondary = GeneratedColumn<int>(
      'dark_secondary', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _darkAccentMeta =
      const VerificationMeta('darkAccent');
  @override
  late final GeneratedColumn<int> darkAccent = GeneratedColumn<int>(
      'dark_accent', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _darkScaffoldMeta =
      const VerificationMeta('darkScaffold');
  @override
  late final GeneratedColumn<int> darkScaffold = GeneratedColumn<int>(
      'dark_scaffold', aliasedName, true,
      type: DriftSqlType.int, requiredDuringInsert: false);
  static const VerificationMeta _darkSurfaceMeta =
      const VerificationMeta('darkSurface');
  @override
  late final GeneratedColumn<int> darkSurface = GeneratedColumn<int>(
      'dark_surface', aliasedName, true,
      type: DriftSqlType.int, requiredDuringInsert: false);
  static const VerificationMeta _createdAtMeta =
      const VerificationMeta('createdAt');
  @override
  late final GeneratedColumn<String> createdAt = GeneratedColumn<String>(
      'created_at', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  @override
  List<GeneratedColumn> get $columns => [
        id,
        name,
        lightPrimary,
        lightSecondary,
        lightAccent,
        lightScaffold,
        lightSurface,
        darkPrimary,
        darkSecondary,
        darkAccent,
        darkScaffold,
        darkSurface,
        createdAt
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'custom_color_presets';
  @override
  VerificationContext validateIntegrity(Insertable<CustomColorPreset> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
          _nameMeta, name.isAcceptableOrUnknown(data['name']!, _nameMeta));
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('light_primary')) {
      context.handle(
          _lightPrimaryMeta,
          lightPrimary.isAcceptableOrUnknown(
              data['light_primary']!, _lightPrimaryMeta));
    } else if (isInserting) {
      context.missing(_lightPrimaryMeta);
    }
    if (data.containsKey('light_secondary')) {
      context.handle(
          _lightSecondaryMeta,
          lightSecondary.isAcceptableOrUnknown(
              data['light_secondary']!, _lightSecondaryMeta));
    } else if (isInserting) {
      context.missing(_lightSecondaryMeta);
    }
    if (data.containsKey('light_accent')) {
      context.handle(
          _lightAccentMeta,
          lightAccent.isAcceptableOrUnknown(
              data['light_accent']!, _lightAccentMeta));
    } else if (isInserting) {
      context.missing(_lightAccentMeta);
    }
    if (data.containsKey('light_scaffold')) {
      context.handle(
          _lightScaffoldMeta,
          lightScaffold.isAcceptableOrUnknown(
              data['light_scaffold']!, _lightScaffoldMeta));
    }
    if (data.containsKey('light_surface')) {
      context.handle(
          _lightSurfaceMeta,
          lightSurface.isAcceptableOrUnknown(
              data['light_surface']!, _lightSurfaceMeta));
    }
    if (data.containsKey('dark_primary')) {
      context.handle(
          _darkPrimaryMeta,
          darkPrimary.isAcceptableOrUnknown(
              data['dark_primary']!, _darkPrimaryMeta));
    } else if (isInserting) {
      context.missing(_darkPrimaryMeta);
    }
    if (data.containsKey('dark_secondary')) {
      context.handle(
          _darkSecondaryMeta,
          darkSecondary.isAcceptableOrUnknown(
              data['dark_secondary']!, _darkSecondaryMeta));
    } else if (isInserting) {
      context.missing(_darkSecondaryMeta);
    }
    if (data.containsKey('dark_accent')) {
      context.handle(
          _darkAccentMeta,
          darkAccent.isAcceptableOrUnknown(
              data['dark_accent']!, _darkAccentMeta));
    } else if (isInserting) {
      context.missing(_darkAccentMeta);
    }
    if (data.containsKey('dark_scaffold')) {
      context.handle(
          _darkScaffoldMeta,
          darkScaffold.isAcceptableOrUnknown(
              data['dark_scaffold']!, _darkScaffoldMeta));
    }
    if (data.containsKey('dark_surface')) {
      context.handle(
          _darkSurfaceMeta,
          darkSurface.isAcceptableOrUnknown(
              data['dark_surface']!, _darkSurfaceMeta));
    }
    if (data.containsKey('created_at')) {
      context.handle(_createdAtMeta,
          createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta));
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  CustomColorPreset map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return CustomColorPreset(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      name: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}name'])!,
      lightPrimary: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}light_primary'])!,
      lightSecondary: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}light_secondary'])!,
      lightAccent: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}light_accent'])!,
      lightScaffold: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}light_scaffold']),
      lightSurface: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}light_surface']),
      darkPrimary: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}dark_primary'])!,
      darkSecondary: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}dark_secondary'])!,
      darkAccent: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}dark_accent'])!,
      darkScaffold: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}dark_scaffold']),
      darkSurface: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}dark_surface']),
      createdAt: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}created_at'])!,
    );
  }

  @override
  $CustomColorPresetsTable createAlias(String alias) {
    return $CustomColorPresetsTable(attachedDatabase, alias);
  }
}

class CustomColorPreset extends DataClass
    implements Insertable<CustomColorPreset> {
  final String id;
  final String name;
  final int lightPrimary;
  final int lightSecondary;
  final int lightAccent;
  final int? lightScaffold;
  final int? lightSurface;
  final int darkPrimary;
  final int darkSecondary;
  final int darkAccent;
  final int? darkScaffold;
  final int? darkSurface;
  final String createdAt;
  const CustomColorPreset(
      {required this.id,
      required this.name,
      required this.lightPrimary,
      required this.lightSecondary,
      required this.lightAccent,
      this.lightScaffold,
      this.lightSurface,
      required this.darkPrimary,
      required this.darkSecondary,
      required this.darkAccent,
      this.darkScaffold,
      this.darkSurface,
      required this.createdAt});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['name'] = Variable<String>(name);
    map['light_primary'] = Variable<int>(lightPrimary);
    map['light_secondary'] = Variable<int>(lightSecondary);
    map['light_accent'] = Variable<int>(lightAccent);
    if (!nullToAbsent || lightScaffold != null) {
      map['light_scaffold'] = Variable<int>(lightScaffold);
    }
    if (!nullToAbsent || lightSurface != null) {
      map['light_surface'] = Variable<int>(lightSurface);
    }
    map['dark_primary'] = Variable<int>(darkPrimary);
    map['dark_secondary'] = Variable<int>(darkSecondary);
    map['dark_accent'] = Variable<int>(darkAccent);
    if (!nullToAbsent || darkScaffold != null) {
      map['dark_scaffold'] = Variable<int>(darkScaffold);
    }
    if (!nullToAbsent || darkSurface != null) {
      map['dark_surface'] = Variable<int>(darkSurface);
    }
    map['created_at'] = Variable<String>(createdAt);
    return map;
  }

  CustomColorPresetsCompanion toCompanion(bool nullToAbsent) {
    return CustomColorPresetsCompanion(
      id: Value(id),
      name: Value(name),
      lightPrimary: Value(lightPrimary),
      lightSecondary: Value(lightSecondary),
      lightAccent: Value(lightAccent),
      lightScaffold: lightScaffold == null && nullToAbsent
          ? const Value.absent()
          : Value(lightScaffold),
      lightSurface: lightSurface == null && nullToAbsent
          ? const Value.absent()
          : Value(lightSurface),
      darkPrimary: Value(darkPrimary),
      darkSecondary: Value(darkSecondary),
      darkAccent: Value(darkAccent),
      darkScaffold: darkScaffold == null && nullToAbsent
          ? const Value.absent()
          : Value(darkScaffold),
      darkSurface: darkSurface == null && nullToAbsent
          ? const Value.absent()
          : Value(darkSurface),
      createdAt: Value(createdAt),
    );
  }

  factory CustomColorPreset.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return CustomColorPreset(
      id: serializer.fromJson<String>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      lightPrimary: serializer.fromJson<int>(json['lightPrimary']),
      lightSecondary: serializer.fromJson<int>(json['lightSecondary']),
      lightAccent: serializer.fromJson<int>(json['lightAccent']),
      lightScaffold: serializer.fromJson<int?>(json['lightScaffold']),
      lightSurface: serializer.fromJson<int?>(json['lightSurface']),
      darkPrimary: serializer.fromJson<int>(json['darkPrimary']),
      darkSecondary: serializer.fromJson<int>(json['darkSecondary']),
      darkAccent: serializer.fromJson<int>(json['darkAccent']),
      darkScaffold: serializer.fromJson<int?>(json['darkScaffold']),
      darkSurface: serializer.fromJson<int?>(json['darkSurface']),
      createdAt: serializer.fromJson<String>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'name': serializer.toJson<String>(name),
      'lightPrimary': serializer.toJson<int>(lightPrimary),
      'lightSecondary': serializer.toJson<int>(lightSecondary),
      'lightAccent': serializer.toJson<int>(lightAccent),
      'lightScaffold': serializer.toJson<int?>(lightScaffold),
      'lightSurface': serializer.toJson<int?>(lightSurface),
      'darkPrimary': serializer.toJson<int>(darkPrimary),
      'darkSecondary': serializer.toJson<int>(darkSecondary),
      'darkAccent': serializer.toJson<int>(darkAccent),
      'darkScaffold': serializer.toJson<int?>(darkScaffold),
      'darkSurface': serializer.toJson<int?>(darkSurface),
      'createdAt': serializer.toJson<String>(createdAt),
    };
  }

  CustomColorPreset copyWith(
          {String? id,
          String? name,
          int? lightPrimary,
          int? lightSecondary,
          int? lightAccent,
          Value<int?> lightScaffold = const Value.absent(),
          Value<int?> lightSurface = const Value.absent(),
          int? darkPrimary,
          int? darkSecondary,
          int? darkAccent,
          Value<int?> darkScaffold = const Value.absent(),
          Value<int?> darkSurface = const Value.absent(),
          String? createdAt}) =>
      CustomColorPreset(
        id: id ?? this.id,
        name: name ?? this.name,
        lightPrimary: lightPrimary ?? this.lightPrimary,
        lightSecondary: lightSecondary ?? this.lightSecondary,
        lightAccent: lightAccent ?? this.lightAccent,
        lightScaffold:
            lightScaffold.present ? lightScaffold.value : this.lightScaffold,
        lightSurface:
            lightSurface.present ? lightSurface.value : this.lightSurface,
        darkPrimary: darkPrimary ?? this.darkPrimary,
        darkSecondary: darkSecondary ?? this.darkSecondary,
        darkAccent: darkAccent ?? this.darkAccent,
        darkScaffold:
            darkScaffold.present ? darkScaffold.value : this.darkScaffold,
        darkSurface: darkSurface.present ? darkSurface.value : this.darkSurface,
        createdAt: createdAt ?? this.createdAt,
      );
  CustomColorPreset copyWithCompanion(CustomColorPresetsCompanion data) {
    return CustomColorPreset(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      lightPrimary: data.lightPrimary.present
          ? data.lightPrimary.value
          : this.lightPrimary,
      lightSecondary: data.lightSecondary.present
          ? data.lightSecondary.value
          : this.lightSecondary,
      lightAccent:
          data.lightAccent.present ? data.lightAccent.value : this.lightAccent,
      lightScaffold: data.lightScaffold.present
          ? data.lightScaffold.value
          : this.lightScaffold,
      lightSurface: data.lightSurface.present
          ? data.lightSurface.value
          : this.lightSurface,
      darkPrimary:
          data.darkPrimary.present ? data.darkPrimary.value : this.darkPrimary,
      darkSecondary: data.darkSecondary.present
          ? data.darkSecondary.value
          : this.darkSecondary,
      darkAccent:
          data.darkAccent.present ? data.darkAccent.value : this.darkAccent,
      darkScaffold: data.darkScaffold.present
          ? data.darkScaffold.value
          : this.darkScaffold,
      darkSurface:
          data.darkSurface.present ? data.darkSurface.value : this.darkSurface,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('CustomColorPreset(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('lightPrimary: $lightPrimary, ')
          ..write('lightSecondary: $lightSecondary, ')
          ..write('lightAccent: $lightAccent, ')
          ..write('lightScaffold: $lightScaffold, ')
          ..write('lightSurface: $lightSurface, ')
          ..write('darkPrimary: $darkPrimary, ')
          ..write('darkSecondary: $darkSecondary, ')
          ..write('darkAccent: $darkAccent, ')
          ..write('darkScaffold: $darkScaffold, ')
          ..write('darkSurface: $darkSurface, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
      id,
      name,
      lightPrimary,
      lightSecondary,
      lightAccent,
      lightScaffold,
      lightSurface,
      darkPrimary,
      darkSecondary,
      darkAccent,
      darkScaffold,
      darkSurface,
      createdAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is CustomColorPreset &&
          other.id == this.id &&
          other.name == this.name &&
          other.lightPrimary == this.lightPrimary &&
          other.lightSecondary == this.lightSecondary &&
          other.lightAccent == this.lightAccent &&
          other.lightScaffold == this.lightScaffold &&
          other.lightSurface == this.lightSurface &&
          other.darkPrimary == this.darkPrimary &&
          other.darkSecondary == this.darkSecondary &&
          other.darkAccent == this.darkAccent &&
          other.darkScaffold == this.darkScaffold &&
          other.darkSurface == this.darkSurface &&
          other.createdAt == this.createdAt);
}

class CustomColorPresetsCompanion extends UpdateCompanion<CustomColorPreset> {
  final Value<String> id;
  final Value<String> name;
  final Value<int> lightPrimary;
  final Value<int> lightSecondary;
  final Value<int> lightAccent;
  final Value<int?> lightScaffold;
  final Value<int?> lightSurface;
  final Value<int> darkPrimary;
  final Value<int> darkSecondary;
  final Value<int> darkAccent;
  final Value<int?> darkScaffold;
  final Value<int?> darkSurface;
  final Value<String> createdAt;
  final Value<int> rowid;
  const CustomColorPresetsCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.lightPrimary = const Value.absent(),
    this.lightSecondary = const Value.absent(),
    this.lightAccent = const Value.absent(),
    this.lightScaffold = const Value.absent(),
    this.lightSurface = const Value.absent(),
    this.darkPrimary = const Value.absent(),
    this.darkSecondary = const Value.absent(),
    this.darkAccent = const Value.absent(),
    this.darkScaffold = const Value.absent(),
    this.darkSurface = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  CustomColorPresetsCompanion.insert({
    required String id,
    required String name,
    required int lightPrimary,
    required int lightSecondary,
    required int lightAccent,
    this.lightScaffold = const Value.absent(),
    this.lightSurface = const Value.absent(),
    required int darkPrimary,
    required int darkSecondary,
    required int darkAccent,
    this.darkScaffold = const Value.absent(),
    this.darkSurface = const Value.absent(),
    required String createdAt,
    this.rowid = const Value.absent(),
  })  : id = Value(id),
        name = Value(name),
        lightPrimary = Value(lightPrimary),
        lightSecondary = Value(lightSecondary),
        lightAccent = Value(lightAccent),
        darkPrimary = Value(darkPrimary),
        darkSecondary = Value(darkSecondary),
        darkAccent = Value(darkAccent),
        createdAt = Value(createdAt);
  static Insertable<CustomColorPreset> custom({
    Expression<String>? id,
    Expression<String>? name,
    Expression<int>? lightPrimary,
    Expression<int>? lightSecondary,
    Expression<int>? lightAccent,
    Expression<int>? lightScaffold,
    Expression<int>? lightSurface,
    Expression<int>? darkPrimary,
    Expression<int>? darkSecondary,
    Expression<int>? darkAccent,
    Expression<int>? darkScaffold,
    Expression<int>? darkSurface,
    Expression<String>? createdAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (lightPrimary != null) 'light_primary': lightPrimary,
      if (lightSecondary != null) 'light_secondary': lightSecondary,
      if (lightAccent != null) 'light_accent': lightAccent,
      if (lightScaffold != null) 'light_scaffold': lightScaffold,
      if (lightSurface != null) 'light_surface': lightSurface,
      if (darkPrimary != null) 'dark_primary': darkPrimary,
      if (darkSecondary != null) 'dark_secondary': darkSecondary,
      if (darkAccent != null) 'dark_accent': darkAccent,
      if (darkScaffold != null) 'dark_scaffold': darkScaffold,
      if (darkSurface != null) 'dark_surface': darkSurface,
      if (createdAt != null) 'created_at': createdAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  CustomColorPresetsCompanion copyWith(
      {Value<String>? id,
      Value<String>? name,
      Value<int>? lightPrimary,
      Value<int>? lightSecondary,
      Value<int>? lightAccent,
      Value<int?>? lightScaffold,
      Value<int?>? lightSurface,
      Value<int>? darkPrimary,
      Value<int>? darkSecondary,
      Value<int>? darkAccent,
      Value<int?>? darkScaffold,
      Value<int?>? darkSurface,
      Value<String>? createdAt,
      Value<int>? rowid}) {
    return CustomColorPresetsCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      lightPrimary: lightPrimary ?? this.lightPrimary,
      lightSecondary: lightSecondary ?? this.lightSecondary,
      lightAccent: lightAccent ?? this.lightAccent,
      lightScaffold: lightScaffold ?? this.lightScaffold,
      lightSurface: lightSurface ?? this.lightSurface,
      darkPrimary: darkPrimary ?? this.darkPrimary,
      darkSecondary: darkSecondary ?? this.darkSecondary,
      darkAccent: darkAccent ?? this.darkAccent,
      darkScaffold: darkScaffold ?? this.darkScaffold,
      darkSurface: darkSurface ?? this.darkSurface,
      createdAt: createdAt ?? this.createdAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (lightPrimary.present) {
      map['light_primary'] = Variable<int>(lightPrimary.value);
    }
    if (lightSecondary.present) {
      map['light_secondary'] = Variable<int>(lightSecondary.value);
    }
    if (lightAccent.present) {
      map['light_accent'] = Variable<int>(lightAccent.value);
    }
    if (lightScaffold.present) {
      map['light_scaffold'] = Variable<int>(lightScaffold.value);
    }
    if (lightSurface.present) {
      map['light_surface'] = Variable<int>(lightSurface.value);
    }
    if (darkPrimary.present) {
      map['dark_primary'] = Variable<int>(darkPrimary.value);
    }
    if (darkSecondary.present) {
      map['dark_secondary'] = Variable<int>(darkSecondary.value);
    }
    if (darkAccent.present) {
      map['dark_accent'] = Variable<int>(darkAccent.value);
    }
    if (darkScaffold.present) {
      map['dark_scaffold'] = Variable<int>(darkScaffold.value);
    }
    if (darkSurface.present) {
      map['dark_surface'] = Variable<int>(darkSurface.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<String>(createdAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('CustomColorPresetsCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('lightPrimary: $lightPrimary, ')
          ..write('lightSecondary: $lightSecondary, ')
          ..write('lightAccent: $lightAccent, ')
          ..write('lightScaffold: $lightScaffold, ')
          ..write('lightSurface: $lightSurface, ')
          ..write('darkPrimary: $darkPrimary, ')
          ..write('darkSecondary: $darkSecondary, ')
          ..write('darkAccent: $darkAccent, ')
          ..write('darkScaffold: $darkScaffold, ')
          ..write('darkSurface: $darkSurface, ')
          ..write('createdAt: $createdAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $BankAccountsTable bankAccounts = $BankAccountsTable(this);
  late final $FundingSourceTypesTable fundingSourceTypes =
      $FundingSourceTypesTable(this);
  late final $SpendingCategoriesTable spendingCategories =
      $SpendingCategoriesTable(this);
  late final $SpendingTagsTable spendingTags = $SpendingTagsTable(this);
  late final $FundingPeriodsTable fundingPeriods = $FundingPeriodsTable(this);
  late final $AccountAllocationsTable accountAllocations =
      $AccountAllocationsTable(this);
  late final $SpendingPlansTable spendingPlans = $SpendingPlansTable(this);
  late final $CategoryFundingSourcesTable categoryFundingSources =
      $CategoryFundingSourcesTable(this);
  late final $ExpensesTable expenses = $ExpensesTable(this);
  late final $ExpenseTagsTable expenseTags = $ExpenseTagsTable(this);
  late final $InstallmentsTable installments = $InstallmentsTable(this);
  late final $UserSettingsTable userSettings = $UserSettingsTable(this);
  late final $TransfersTable transfers = $TransfersTable(this);
  late final $DebtsTable debts = $DebtsTable(this);
  late final $SavingsGoalsTable savingsGoals = $SavingsGoalsTable(this);
  late final $InvestmentsTable investments = $InvestmentsTable(this);
  late final $CustomColorPresetsTable customColorPresets =
      $CustomColorPresetsTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
        bankAccounts,
        fundingSourceTypes,
        spendingCategories,
        spendingTags,
        fundingPeriods,
        accountAllocations,
        spendingPlans,
        categoryFundingSources,
        expenses,
        expenseTags,
        installments,
        userSettings,
        transfers,
        debts,
        savingsGoals,
        investments,
        customColorPresets
      ];
}

typedef $$BankAccountsTableCreateCompanionBuilder = BankAccountsCompanion
    Function({
  required String id,
  required String name,
  Value<String?> icon,
  Value<String?> color,
  Value<double> currentBalance,
  Value<String?> notes,
  Value<bool> isArchived,
  Value<bool> isSavingsAccount,
  Value<int> sortOrder,
  required String createdAt,
  required String updatedAt,
  Value<int> rowid,
});
typedef $$BankAccountsTableUpdateCompanionBuilder = BankAccountsCompanion
    Function({
  Value<String> id,
  Value<String> name,
  Value<String?> icon,
  Value<String?> color,
  Value<double> currentBalance,
  Value<String?> notes,
  Value<bool> isArchived,
  Value<bool> isSavingsAccount,
  Value<int> sortOrder,
  Value<String> createdAt,
  Value<String> updatedAt,
  Value<int> rowid,
});

final class $$BankAccountsTableReferences
    extends BaseReferences<_$AppDatabase, $BankAccountsTable, BankAccount> {
  $$BankAccountsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$AccountAllocationsTable, List<AccountAllocation>>
      _accountAllocationsRefsTable(_$AppDatabase db) =>
          MultiTypedResultKey.fromTable(db.accountAllocations,
              aliasName: $_aliasNameGenerator(
                  db.bankAccounts.id, db.accountAllocations.accountId));

  $$AccountAllocationsTableProcessedTableManager get accountAllocationsRefs {
    final manager =
        $$AccountAllocationsTableTableManager($_db, $_db.accountAllocations)
            .filter((f) => f.accountId.id($_item.id));

    final cache =
        $_typedResult.readTableOrNull(_accountAllocationsRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }

  static MultiTypedResultKey<$CategoryFundingSourcesTable,
      List<CategoryFundingSource>> _categoryFundingSourcesRefsTable(
          _$AppDatabase db) =>
      MultiTypedResultKey.fromTable(db.categoryFundingSources,
          aliasName: $_aliasNameGenerator(
              db.bankAccounts.id, db.categoryFundingSources.accountId));

  $$CategoryFundingSourcesTableProcessedTableManager
      get categoryFundingSourcesRefs {
    final manager = $$CategoryFundingSourcesTableTableManager(
            $_db, $_db.categoryFundingSources)
        .filter((f) => f.accountId.id($_item.id));

    final cache =
        $_typedResult.readTableOrNull(_categoryFundingSourcesRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }

  static MultiTypedResultKey<$ExpensesTable, List<Expense>> _expensesRefsTable(
          _$AppDatabase db) =>
      MultiTypedResultKey.fromTable(db.expenses,
          aliasName:
              $_aliasNameGenerator(db.bankAccounts.id, db.expenses.accountId));

  $$ExpensesTableProcessedTableManager get expensesRefs {
    final manager = $$ExpensesTableTableManager($_db, $_db.expenses)
        .filter((f) => f.accountId.id($_item.id));

    final cache = $_typedResult.readTableOrNull(_expensesRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }
}

class $$BankAccountsTableFilterComposer
    extends Composer<_$AppDatabase, $BankAccountsTable> {
  $$BankAccountsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get name => $composableBuilder(
      column: $table.name, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get icon => $composableBuilder(
      column: $table.icon, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get color => $composableBuilder(
      column: $table.color, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get currentBalance => $composableBuilder(
      column: $table.currentBalance,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get notes => $composableBuilder(
      column: $table.notes, builder: (column) => ColumnFilters(column));

  ColumnFilters<bool> get isArchived => $composableBuilder(
      column: $table.isArchived, builder: (column) => ColumnFilters(column));

  ColumnFilters<bool> get isSavingsAccount => $composableBuilder(
      column: $table.isSavingsAccount,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get sortOrder => $composableBuilder(
      column: $table.sortOrder, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get updatedAt => $composableBuilder(
      column: $table.updatedAt, builder: (column) => ColumnFilters(column));

  Expression<bool> accountAllocationsRefs(
      Expression<bool> Function($$AccountAllocationsTableFilterComposer f) f) {
    final $$AccountAllocationsTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.accountAllocations,
        getReferencedColumn: (t) => t.accountId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$AccountAllocationsTableFilterComposer(
              $db: $db,
              $table: $db.accountAllocations,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }

  Expression<bool> categoryFundingSourcesRefs(
      Expression<bool> Function($$CategoryFundingSourcesTableFilterComposer f)
          f) {
    final $$CategoryFundingSourcesTableFilterComposer composer =
        $composerBuilder(
            composer: this,
            getCurrentColumn: (t) => t.id,
            referencedTable: $db.categoryFundingSources,
            getReferencedColumn: (t) => t.accountId,
            builder: (joinBuilder,
                    {$addJoinBuilderToRootComposer,
                    $removeJoinBuilderFromRootComposer}) =>
                $$CategoryFundingSourcesTableFilterComposer(
                  $db: $db,
                  $table: $db.categoryFundingSources,
                  $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                  joinBuilder: joinBuilder,
                  $removeJoinBuilderFromRootComposer:
                      $removeJoinBuilderFromRootComposer,
                ));
    return f(composer);
  }

  Expression<bool> expensesRefs(
      Expression<bool> Function($$ExpensesTableFilterComposer f) f) {
    final $$ExpensesTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.expenses,
        getReferencedColumn: (t) => t.accountId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$ExpensesTableFilterComposer(
              $db: $db,
              $table: $db.expenses,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }
}

class $$BankAccountsTableOrderingComposer
    extends Composer<_$AppDatabase, $BankAccountsTable> {
  $$BankAccountsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get name => $composableBuilder(
      column: $table.name, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get icon => $composableBuilder(
      column: $table.icon, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get color => $composableBuilder(
      column: $table.color, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get currentBalance => $composableBuilder(
      column: $table.currentBalance,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get notes => $composableBuilder(
      column: $table.notes, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<bool> get isArchived => $composableBuilder(
      column: $table.isArchived, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<bool> get isSavingsAccount => $composableBuilder(
      column: $table.isSavingsAccount,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get sortOrder => $composableBuilder(
      column: $table.sortOrder, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get updatedAt => $composableBuilder(
      column: $table.updatedAt, builder: (column) => ColumnOrderings(column));
}

class $$BankAccountsTableAnnotationComposer
    extends Composer<_$AppDatabase, $BankAccountsTable> {
  $$BankAccountsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get icon =>
      $composableBuilder(column: $table.icon, builder: (column) => column);

  GeneratedColumn<String> get color =>
      $composableBuilder(column: $table.color, builder: (column) => column);

  GeneratedColumn<double> get currentBalance => $composableBuilder(
      column: $table.currentBalance, builder: (column) => column);

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);

  GeneratedColumn<bool> get isArchived => $composableBuilder(
      column: $table.isArchived, builder: (column) => column);

  GeneratedColumn<bool> get isSavingsAccount => $composableBuilder(
      column: $table.isSavingsAccount, builder: (column) => column);

  GeneratedColumn<int> get sortOrder =>
      $composableBuilder(column: $table.sortOrder, builder: (column) => column);

  GeneratedColumn<String> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<String> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  Expression<T> accountAllocationsRefs<T extends Object>(
      Expression<T> Function($$AccountAllocationsTableAnnotationComposer a) f) {
    final $$AccountAllocationsTableAnnotationComposer composer =
        $composerBuilder(
            composer: this,
            getCurrentColumn: (t) => t.id,
            referencedTable: $db.accountAllocations,
            getReferencedColumn: (t) => t.accountId,
            builder: (joinBuilder,
                    {$addJoinBuilderToRootComposer,
                    $removeJoinBuilderFromRootComposer}) =>
                $$AccountAllocationsTableAnnotationComposer(
                  $db: $db,
                  $table: $db.accountAllocations,
                  $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                  joinBuilder: joinBuilder,
                  $removeJoinBuilderFromRootComposer:
                      $removeJoinBuilderFromRootComposer,
                ));
    return f(composer);
  }

  Expression<T> categoryFundingSourcesRefs<T extends Object>(
      Expression<T> Function($$CategoryFundingSourcesTableAnnotationComposer a)
          f) {
    final $$CategoryFundingSourcesTableAnnotationComposer composer =
        $composerBuilder(
            composer: this,
            getCurrentColumn: (t) => t.id,
            referencedTable: $db.categoryFundingSources,
            getReferencedColumn: (t) => t.accountId,
            builder: (joinBuilder,
                    {$addJoinBuilderToRootComposer,
                    $removeJoinBuilderFromRootComposer}) =>
                $$CategoryFundingSourcesTableAnnotationComposer(
                  $db: $db,
                  $table: $db.categoryFundingSources,
                  $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                  joinBuilder: joinBuilder,
                  $removeJoinBuilderFromRootComposer:
                      $removeJoinBuilderFromRootComposer,
                ));
    return f(composer);
  }

  Expression<T> expensesRefs<T extends Object>(
      Expression<T> Function($$ExpensesTableAnnotationComposer a) f) {
    final $$ExpensesTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.expenses,
        getReferencedColumn: (t) => t.accountId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$ExpensesTableAnnotationComposer(
              $db: $db,
              $table: $db.expenses,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }
}

class $$BankAccountsTableTableManager extends RootTableManager<
    _$AppDatabase,
    $BankAccountsTable,
    BankAccount,
    $$BankAccountsTableFilterComposer,
    $$BankAccountsTableOrderingComposer,
    $$BankAccountsTableAnnotationComposer,
    $$BankAccountsTableCreateCompanionBuilder,
    $$BankAccountsTableUpdateCompanionBuilder,
    (BankAccount, $$BankAccountsTableReferences),
    BankAccount,
    PrefetchHooks Function(
        {bool accountAllocationsRefs,
        bool categoryFundingSourcesRefs,
        bool expensesRefs})> {
  $$BankAccountsTableTableManager(_$AppDatabase db, $BankAccountsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$BankAccountsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$BankAccountsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$BankAccountsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<String> name = const Value.absent(),
            Value<String?> icon = const Value.absent(),
            Value<String?> color = const Value.absent(),
            Value<double> currentBalance = const Value.absent(),
            Value<String?> notes = const Value.absent(),
            Value<bool> isArchived = const Value.absent(),
            Value<bool> isSavingsAccount = const Value.absent(),
            Value<int> sortOrder = const Value.absent(),
            Value<String> createdAt = const Value.absent(),
            Value<String> updatedAt = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              BankAccountsCompanion(
            id: id,
            name: name,
            icon: icon,
            color: color,
            currentBalance: currentBalance,
            notes: notes,
            isArchived: isArchived,
            isSavingsAccount: isSavingsAccount,
            sortOrder: sortOrder,
            createdAt: createdAt,
            updatedAt: updatedAt,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String id,
            required String name,
            Value<String?> icon = const Value.absent(),
            Value<String?> color = const Value.absent(),
            Value<double> currentBalance = const Value.absent(),
            Value<String?> notes = const Value.absent(),
            Value<bool> isArchived = const Value.absent(),
            Value<bool> isSavingsAccount = const Value.absent(),
            Value<int> sortOrder = const Value.absent(),
            required String createdAt,
            required String updatedAt,
            Value<int> rowid = const Value.absent(),
          }) =>
              BankAccountsCompanion.insert(
            id: id,
            name: name,
            icon: icon,
            color: color,
            currentBalance: currentBalance,
            notes: notes,
            isArchived: isArchived,
            isSavingsAccount: isSavingsAccount,
            sortOrder: sortOrder,
            createdAt: createdAt,
            updatedAt: updatedAt,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable(table),
                    $$BankAccountsTableReferences(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: (
              {accountAllocationsRefs = false,
              categoryFundingSourcesRefs = false,
              expensesRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [
                if (accountAllocationsRefs) db.accountAllocations,
                if (categoryFundingSourcesRefs) db.categoryFundingSources,
                if (expensesRefs) db.expenses
              ],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (accountAllocationsRefs)
                    await $_getPrefetchedData(
                        currentTable: table,
                        referencedTable: $$BankAccountsTableReferences
                            ._accountAllocationsRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$BankAccountsTableReferences(db, table, p0)
                                .accountAllocationsRefs,
                        referencedItemsForCurrentItem:
                            (item, referencedItems) => referencedItems
                                .where((e) => e.accountId == item.id),
                        typedResults: items),
                  if (categoryFundingSourcesRefs)
                    await $_getPrefetchedData(
                        currentTable: table,
                        referencedTable: $$BankAccountsTableReferences
                            ._categoryFundingSourcesRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$BankAccountsTableReferences(db, table, p0)
                                .categoryFundingSourcesRefs,
                        referencedItemsForCurrentItem:
                            (item, referencedItems) => referencedItems
                                .where((e) => e.accountId == item.id),
                        typedResults: items),
                  if (expensesRefs)
                    await $_getPrefetchedData(
                        currentTable: table,
                        referencedTable: $$BankAccountsTableReferences
                            ._expensesRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$BankAccountsTableReferences(db, table, p0)
                                .expensesRefs,
                        referencedItemsForCurrentItem:
                            (item, referencedItems) => referencedItems
                                .where((e) => e.accountId == item.id),
                        typedResults: items)
                ];
              },
            );
          },
        ));
}

typedef $$BankAccountsTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $BankAccountsTable,
    BankAccount,
    $$BankAccountsTableFilterComposer,
    $$BankAccountsTableOrderingComposer,
    $$BankAccountsTableAnnotationComposer,
    $$BankAccountsTableCreateCompanionBuilder,
    $$BankAccountsTableUpdateCompanionBuilder,
    (BankAccount, $$BankAccountsTableReferences),
    BankAccount,
    PrefetchHooks Function(
        {bool accountAllocationsRefs,
        bool categoryFundingSourcesRefs,
        bool expensesRefs})>;
typedef $$FundingSourceTypesTableCreateCompanionBuilder
    = FundingSourceTypesCompanion Function({
  required String id,
  required String name,
  Value<bool> isArchived,
  required String createdAt,
  Value<int> rowid,
});
typedef $$FundingSourceTypesTableUpdateCompanionBuilder
    = FundingSourceTypesCompanion Function({
  Value<String> id,
  Value<String> name,
  Value<bool> isArchived,
  Value<String> createdAt,
  Value<int> rowid,
});

final class $$FundingSourceTypesTableReferences extends BaseReferences<
    _$AppDatabase, $FundingSourceTypesTable, FundingSourceType> {
  $$FundingSourceTypesTableReferences(
      super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$ExpensesTable, List<Expense>> _expensesRefsTable(
          _$AppDatabase db) =>
      MultiTypedResultKey.fromTable(db.expenses,
          aliasName: $_aliasNameGenerator(
              db.fundingSourceTypes.id, db.expenses.fundingSourceTypeId));

  $$ExpensesTableProcessedTableManager get expensesRefs {
    final manager = $$ExpensesTableTableManager($_db, $_db.expenses)
        .filter((f) => f.fundingSourceTypeId.id($_item.id));

    final cache = $_typedResult.readTableOrNull(_expensesRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }
}

class $$FundingSourceTypesTableFilterComposer
    extends Composer<_$AppDatabase, $FundingSourceTypesTable> {
  $$FundingSourceTypesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get name => $composableBuilder(
      column: $table.name, builder: (column) => ColumnFilters(column));

  ColumnFilters<bool> get isArchived => $composableBuilder(
      column: $table.isArchived, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnFilters(column));

  Expression<bool> expensesRefs(
      Expression<bool> Function($$ExpensesTableFilterComposer f) f) {
    final $$ExpensesTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.expenses,
        getReferencedColumn: (t) => t.fundingSourceTypeId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$ExpensesTableFilterComposer(
              $db: $db,
              $table: $db.expenses,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }
}

class $$FundingSourceTypesTableOrderingComposer
    extends Composer<_$AppDatabase, $FundingSourceTypesTable> {
  $$FundingSourceTypesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get name => $composableBuilder(
      column: $table.name, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<bool> get isArchived => $composableBuilder(
      column: $table.isArchived, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnOrderings(column));
}

class $$FundingSourceTypesTableAnnotationComposer
    extends Composer<_$AppDatabase, $FundingSourceTypesTable> {
  $$FundingSourceTypesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<bool> get isArchived => $composableBuilder(
      column: $table.isArchived, builder: (column) => column);

  GeneratedColumn<String> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  Expression<T> expensesRefs<T extends Object>(
      Expression<T> Function($$ExpensesTableAnnotationComposer a) f) {
    final $$ExpensesTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.expenses,
        getReferencedColumn: (t) => t.fundingSourceTypeId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$ExpensesTableAnnotationComposer(
              $db: $db,
              $table: $db.expenses,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }
}

class $$FundingSourceTypesTableTableManager extends RootTableManager<
    _$AppDatabase,
    $FundingSourceTypesTable,
    FundingSourceType,
    $$FundingSourceTypesTableFilterComposer,
    $$FundingSourceTypesTableOrderingComposer,
    $$FundingSourceTypesTableAnnotationComposer,
    $$FundingSourceTypesTableCreateCompanionBuilder,
    $$FundingSourceTypesTableUpdateCompanionBuilder,
    (FundingSourceType, $$FundingSourceTypesTableReferences),
    FundingSourceType,
    PrefetchHooks Function({bool expensesRefs})> {
  $$FundingSourceTypesTableTableManager(
      _$AppDatabase db, $FundingSourceTypesTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$FundingSourceTypesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$FundingSourceTypesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$FundingSourceTypesTableAnnotationComposer(
                  $db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<String> name = const Value.absent(),
            Value<bool> isArchived = const Value.absent(),
            Value<String> createdAt = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              FundingSourceTypesCompanion(
            id: id,
            name: name,
            isArchived: isArchived,
            createdAt: createdAt,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String id,
            required String name,
            Value<bool> isArchived = const Value.absent(),
            required String createdAt,
            Value<int> rowid = const Value.absent(),
          }) =>
              FundingSourceTypesCompanion.insert(
            id: id,
            name: name,
            isArchived: isArchived,
            createdAt: createdAt,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable(table),
                    $$FundingSourceTypesTableReferences(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: ({expensesRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [if (expensesRefs) db.expenses],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (expensesRefs)
                    await $_getPrefetchedData(
                        currentTable: table,
                        referencedTable: $$FundingSourceTypesTableReferences
                            ._expensesRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$FundingSourceTypesTableReferences(db, table, p0)
                                .expensesRefs,
                        referencedItemsForCurrentItem:
                            (item, referencedItems) => referencedItems
                                .where((e) => e.fundingSourceTypeId == item.id),
                        typedResults: items)
                ];
              },
            );
          },
        ));
}

typedef $$FundingSourceTypesTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $FundingSourceTypesTable,
    FundingSourceType,
    $$FundingSourceTypesTableFilterComposer,
    $$FundingSourceTypesTableOrderingComposer,
    $$FundingSourceTypesTableAnnotationComposer,
    $$FundingSourceTypesTableCreateCompanionBuilder,
    $$FundingSourceTypesTableUpdateCompanionBuilder,
    (FundingSourceType, $$FundingSourceTypesTableReferences),
    FundingSourceType,
    PrefetchHooks Function({bool expensesRefs})>;
typedef $$SpendingCategoriesTableCreateCompanionBuilder
    = SpendingCategoriesCompanion Function({
  required String id,
  required String name,
  Value<String?> icon,
  Value<String?> color,
  Value<bool> isArchived,
  Value<bool> isCustom,
  required String createdAt,
  Value<int> rowid,
});
typedef $$SpendingCategoriesTableUpdateCompanionBuilder
    = SpendingCategoriesCompanion Function({
  Value<String> id,
  Value<String> name,
  Value<String?> icon,
  Value<String?> color,
  Value<bool> isArchived,
  Value<bool> isCustom,
  Value<String> createdAt,
  Value<int> rowid,
});

final class $$SpendingCategoriesTableReferences extends BaseReferences<
    _$AppDatabase, $SpendingCategoriesTable, SpendingCategory> {
  $$SpendingCategoriesTableReferences(
      super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$SpendingPlansTable, List<SpendingPlan>>
      _spendingPlansRefsTable(_$AppDatabase db) =>
          MultiTypedResultKey.fromTable(db.spendingPlans,
              aliasName: $_aliasNameGenerator(
                  db.spendingCategories.id, db.spendingPlans.categoryId));

  $$SpendingPlansTableProcessedTableManager get spendingPlansRefs {
    final manager = $$SpendingPlansTableTableManager($_db, $_db.spendingPlans)
        .filter((f) => f.categoryId.id($_item.id));

    final cache = $_typedResult.readTableOrNull(_spendingPlansRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }

  static MultiTypedResultKey<$ExpensesTable, List<Expense>> _expensesRefsTable(
          _$AppDatabase db) =>
      MultiTypedResultKey.fromTable(db.expenses,
          aliasName: $_aliasNameGenerator(
              db.spendingCategories.id, db.expenses.categoryId));

  $$ExpensesTableProcessedTableManager get expensesRefs {
    final manager = $$ExpensesTableTableManager($_db, $_db.expenses)
        .filter((f) => f.categoryId.id($_item.id));

    final cache = $_typedResult.readTableOrNull(_expensesRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }
}

class $$SpendingCategoriesTableFilterComposer
    extends Composer<_$AppDatabase, $SpendingCategoriesTable> {
  $$SpendingCategoriesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get name => $composableBuilder(
      column: $table.name, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get icon => $composableBuilder(
      column: $table.icon, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get color => $composableBuilder(
      column: $table.color, builder: (column) => ColumnFilters(column));

  ColumnFilters<bool> get isArchived => $composableBuilder(
      column: $table.isArchived, builder: (column) => ColumnFilters(column));

  ColumnFilters<bool> get isCustom => $composableBuilder(
      column: $table.isCustom, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnFilters(column));

  Expression<bool> spendingPlansRefs(
      Expression<bool> Function($$SpendingPlansTableFilterComposer f) f) {
    final $$SpendingPlansTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.spendingPlans,
        getReferencedColumn: (t) => t.categoryId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$SpendingPlansTableFilterComposer(
              $db: $db,
              $table: $db.spendingPlans,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }

  Expression<bool> expensesRefs(
      Expression<bool> Function($$ExpensesTableFilterComposer f) f) {
    final $$ExpensesTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.expenses,
        getReferencedColumn: (t) => t.categoryId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$ExpensesTableFilterComposer(
              $db: $db,
              $table: $db.expenses,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }
}

class $$SpendingCategoriesTableOrderingComposer
    extends Composer<_$AppDatabase, $SpendingCategoriesTable> {
  $$SpendingCategoriesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get name => $composableBuilder(
      column: $table.name, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get icon => $composableBuilder(
      column: $table.icon, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get color => $composableBuilder(
      column: $table.color, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<bool> get isArchived => $composableBuilder(
      column: $table.isArchived, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<bool> get isCustom => $composableBuilder(
      column: $table.isCustom, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnOrderings(column));
}

class $$SpendingCategoriesTableAnnotationComposer
    extends Composer<_$AppDatabase, $SpendingCategoriesTable> {
  $$SpendingCategoriesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get icon =>
      $composableBuilder(column: $table.icon, builder: (column) => column);

  GeneratedColumn<String> get color =>
      $composableBuilder(column: $table.color, builder: (column) => column);

  GeneratedColumn<bool> get isArchived => $composableBuilder(
      column: $table.isArchived, builder: (column) => column);

  GeneratedColumn<bool> get isCustom =>
      $composableBuilder(column: $table.isCustom, builder: (column) => column);

  GeneratedColumn<String> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  Expression<T> spendingPlansRefs<T extends Object>(
      Expression<T> Function($$SpendingPlansTableAnnotationComposer a) f) {
    final $$SpendingPlansTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.spendingPlans,
        getReferencedColumn: (t) => t.categoryId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$SpendingPlansTableAnnotationComposer(
              $db: $db,
              $table: $db.spendingPlans,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }

  Expression<T> expensesRefs<T extends Object>(
      Expression<T> Function($$ExpensesTableAnnotationComposer a) f) {
    final $$ExpensesTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.expenses,
        getReferencedColumn: (t) => t.categoryId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$ExpensesTableAnnotationComposer(
              $db: $db,
              $table: $db.expenses,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }
}

class $$SpendingCategoriesTableTableManager extends RootTableManager<
    _$AppDatabase,
    $SpendingCategoriesTable,
    SpendingCategory,
    $$SpendingCategoriesTableFilterComposer,
    $$SpendingCategoriesTableOrderingComposer,
    $$SpendingCategoriesTableAnnotationComposer,
    $$SpendingCategoriesTableCreateCompanionBuilder,
    $$SpendingCategoriesTableUpdateCompanionBuilder,
    (SpendingCategory, $$SpendingCategoriesTableReferences),
    SpendingCategory,
    PrefetchHooks Function({bool spendingPlansRefs, bool expensesRefs})> {
  $$SpendingCategoriesTableTableManager(
      _$AppDatabase db, $SpendingCategoriesTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SpendingCategoriesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SpendingCategoriesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SpendingCategoriesTableAnnotationComposer(
                  $db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<String> name = const Value.absent(),
            Value<String?> icon = const Value.absent(),
            Value<String?> color = const Value.absent(),
            Value<bool> isArchived = const Value.absent(),
            Value<bool> isCustom = const Value.absent(),
            Value<String> createdAt = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              SpendingCategoriesCompanion(
            id: id,
            name: name,
            icon: icon,
            color: color,
            isArchived: isArchived,
            isCustom: isCustom,
            createdAt: createdAt,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String id,
            required String name,
            Value<String?> icon = const Value.absent(),
            Value<String?> color = const Value.absent(),
            Value<bool> isArchived = const Value.absent(),
            Value<bool> isCustom = const Value.absent(),
            required String createdAt,
            Value<int> rowid = const Value.absent(),
          }) =>
              SpendingCategoriesCompanion.insert(
            id: id,
            name: name,
            icon: icon,
            color: color,
            isArchived: isArchived,
            isCustom: isCustom,
            createdAt: createdAt,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable(table),
                    $$SpendingCategoriesTableReferences(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: (
              {spendingPlansRefs = false, expensesRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [
                if (spendingPlansRefs) db.spendingPlans,
                if (expensesRefs) db.expenses
              ],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (spendingPlansRefs)
                    await $_getPrefetchedData(
                        currentTable: table,
                        referencedTable: $$SpendingCategoriesTableReferences
                            ._spendingPlansRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$SpendingCategoriesTableReferences(db, table, p0)
                                .spendingPlansRefs,
                        referencedItemsForCurrentItem:
                            (item, referencedItems) => referencedItems
                                .where((e) => e.categoryId == item.id),
                        typedResults: items),
                  if (expensesRefs)
                    await $_getPrefetchedData(
                        currentTable: table,
                        referencedTable: $$SpendingCategoriesTableReferences
                            ._expensesRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$SpendingCategoriesTableReferences(db, table, p0)
                                .expensesRefs,
                        referencedItemsForCurrentItem:
                            (item, referencedItems) => referencedItems
                                .where((e) => e.categoryId == item.id),
                        typedResults: items)
                ];
              },
            );
          },
        ));
}

typedef $$SpendingCategoriesTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $SpendingCategoriesTable,
    SpendingCategory,
    $$SpendingCategoriesTableFilterComposer,
    $$SpendingCategoriesTableOrderingComposer,
    $$SpendingCategoriesTableAnnotationComposer,
    $$SpendingCategoriesTableCreateCompanionBuilder,
    $$SpendingCategoriesTableUpdateCompanionBuilder,
    (SpendingCategory, $$SpendingCategoriesTableReferences),
    SpendingCategory,
    PrefetchHooks Function({bool spendingPlansRefs, bool expensesRefs})>;
typedef $$SpendingTagsTableCreateCompanionBuilder = SpendingTagsCompanion
    Function({
  required String id,
  required String name,
  Value<String?> color,
  Value<bool> isArchived,
  required String createdAt,
  Value<int> rowid,
});
typedef $$SpendingTagsTableUpdateCompanionBuilder = SpendingTagsCompanion
    Function({
  Value<String> id,
  Value<String> name,
  Value<String?> color,
  Value<bool> isArchived,
  Value<String> createdAt,
  Value<int> rowid,
});

final class $$SpendingTagsTableReferences
    extends BaseReferences<_$AppDatabase, $SpendingTagsTable, SpendingTag> {
  $$SpendingTagsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$ExpenseTagsTable, List<ExpenseTag>>
      _expenseTagsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
          db.expenseTags,
          aliasName:
              $_aliasNameGenerator(db.spendingTags.id, db.expenseTags.tagId));

  $$ExpenseTagsTableProcessedTableManager get expenseTagsRefs {
    final manager = $$ExpenseTagsTableTableManager($_db, $_db.expenseTags)
        .filter((f) => f.tagId.id($_item.id));

    final cache = $_typedResult.readTableOrNull(_expenseTagsRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }
}

class $$SpendingTagsTableFilterComposer
    extends Composer<_$AppDatabase, $SpendingTagsTable> {
  $$SpendingTagsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get name => $composableBuilder(
      column: $table.name, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get color => $composableBuilder(
      column: $table.color, builder: (column) => ColumnFilters(column));

  ColumnFilters<bool> get isArchived => $composableBuilder(
      column: $table.isArchived, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnFilters(column));

  Expression<bool> expenseTagsRefs(
      Expression<bool> Function($$ExpenseTagsTableFilterComposer f) f) {
    final $$ExpenseTagsTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.expenseTags,
        getReferencedColumn: (t) => t.tagId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$ExpenseTagsTableFilterComposer(
              $db: $db,
              $table: $db.expenseTags,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }
}

class $$SpendingTagsTableOrderingComposer
    extends Composer<_$AppDatabase, $SpendingTagsTable> {
  $$SpendingTagsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get name => $composableBuilder(
      column: $table.name, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get color => $composableBuilder(
      column: $table.color, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<bool> get isArchived => $composableBuilder(
      column: $table.isArchived, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnOrderings(column));
}

class $$SpendingTagsTableAnnotationComposer
    extends Composer<_$AppDatabase, $SpendingTagsTable> {
  $$SpendingTagsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get color =>
      $composableBuilder(column: $table.color, builder: (column) => column);

  GeneratedColumn<bool> get isArchived => $composableBuilder(
      column: $table.isArchived, builder: (column) => column);

  GeneratedColumn<String> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  Expression<T> expenseTagsRefs<T extends Object>(
      Expression<T> Function($$ExpenseTagsTableAnnotationComposer a) f) {
    final $$ExpenseTagsTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.expenseTags,
        getReferencedColumn: (t) => t.tagId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$ExpenseTagsTableAnnotationComposer(
              $db: $db,
              $table: $db.expenseTags,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }
}

class $$SpendingTagsTableTableManager extends RootTableManager<
    _$AppDatabase,
    $SpendingTagsTable,
    SpendingTag,
    $$SpendingTagsTableFilterComposer,
    $$SpendingTagsTableOrderingComposer,
    $$SpendingTagsTableAnnotationComposer,
    $$SpendingTagsTableCreateCompanionBuilder,
    $$SpendingTagsTableUpdateCompanionBuilder,
    (SpendingTag, $$SpendingTagsTableReferences),
    SpendingTag,
    PrefetchHooks Function({bool expenseTagsRefs})> {
  $$SpendingTagsTableTableManager(_$AppDatabase db, $SpendingTagsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SpendingTagsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SpendingTagsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SpendingTagsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<String> name = const Value.absent(),
            Value<String?> color = const Value.absent(),
            Value<bool> isArchived = const Value.absent(),
            Value<String> createdAt = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              SpendingTagsCompanion(
            id: id,
            name: name,
            color: color,
            isArchived: isArchived,
            createdAt: createdAt,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String id,
            required String name,
            Value<String?> color = const Value.absent(),
            Value<bool> isArchived = const Value.absent(),
            required String createdAt,
            Value<int> rowid = const Value.absent(),
          }) =>
              SpendingTagsCompanion.insert(
            id: id,
            name: name,
            color: color,
            isArchived: isArchived,
            createdAt: createdAt,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable(table),
                    $$SpendingTagsTableReferences(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: ({expenseTagsRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [if (expenseTagsRefs) db.expenseTags],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (expenseTagsRefs)
                    await $_getPrefetchedData(
                        currentTable: table,
                        referencedTable: $$SpendingTagsTableReferences
                            ._expenseTagsRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$SpendingTagsTableReferences(db, table, p0)
                                .expenseTagsRefs,
                        referencedItemsForCurrentItem: (item,
                                referencedItems) =>
                            referencedItems.where((e) => e.tagId == item.id),
                        typedResults: items)
                ];
              },
            );
          },
        ));
}

typedef $$SpendingTagsTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $SpendingTagsTable,
    SpendingTag,
    $$SpendingTagsTableFilterComposer,
    $$SpendingTagsTableOrderingComposer,
    $$SpendingTagsTableAnnotationComposer,
    $$SpendingTagsTableCreateCompanionBuilder,
    $$SpendingTagsTableUpdateCompanionBuilder,
    (SpendingTag, $$SpendingTagsTableReferences),
    SpendingTag,
    PrefetchHooks Function({bool expenseTagsRefs})>;
typedef $$FundingPeriodsTableCreateCompanionBuilder = FundingPeriodsCompanion
    Function({
  required String id,
  required String title,
  required String startDate,
  required String endDate,
  required double totalBudget,
  Value<String?> notes,
  Value<String?> sourceAccountId,
  required String createdAt,
  required String updatedAt,
  Value<int> rowid,
});
typedef $$FundingPeriodsTableUpdateCompanionBuilder = FundingPeriodsCompanion
    Function({
  Value<String> id,
  Value<String> title,
  Value<String> startDate,
  Value<String> endDate,
  Value<double> totalBudget,
  Value<String?> notes,
  Value<String?> sourceAccountId,
  Value<String> createdAt,
  Value<String> updatedAt,
  Value<int> rowid,
});

final class $$FundingPeriodsTableReferences
    extends BaseReferences<_$AppDatabase, $FundingPeriodsTable, FundingPeriod> {
  $$FundingPeriodsTableReferences(
      super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$AccountAllocationsTable, List<AccountAllocation>>
      _accountAllocationsRefsTable(_$AppDatabase db) =>
          MultiTypedResultKey.fromTable(db.accountAllocations,
              aliasName: $_aliasNameGenerator(
                  db.fundingPeriods.id, db.accountAllocations.fundingPeriodId));

  $$AccountAllocationsTableProcessedTableManager get accountAllocationsRefs {
    final manager =
        $$AccountAllocationsTableTableManager($_db, $_db.accountAllocations)
            .filter((f) => f.fundingPeriodId.id($_item.id));

    final cache =
        $_typedResult.readTableOrNull(_accountAllocationsRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }

  static MultiTypedResultKey<$SpendingPlansTable, List<SpendingPlan>>
      _spendingPlansRefsTable(_$AppDatabase db) =>
          MultiTypedResultKey.fromTable(db.spendingPlans,
              aliasName: $_aliasNameGenerator(
                  db.fundingPeriods.id, db.spendingPlans.fundingPeriodId));

  $$SpendingPlansTableProcessedTableManager get spendingPlansRefs {
    final manager = $$SpendingPlansTableTableManager($_db, $_db.spendingPlans)
        .filter((f) => f.fundingPeriodId.id($_item.id));

    final cache = $_typedResult.readTableOrNull(_spendingPlansRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }

  static MultiTypedResultKey<$ExpensesTable, List<Expense>> _expensesRefsTable(
          _$AppDatabase db) =>
      MultiTypedResultKey.fromTable(db.expenses,
          aliasName: $_aliasNameGenerator(
              db.fundingPeriods.id, db.expenses.fundingPeriodId));

  $$ExpensesTableProcessedTableManager get expensesRefs {
    final manager = $$ExpensesTableTableManager($_db, $_db.expenses)
        .filter((f) => f.fundingPeriodId.id($_item.id));

    final cache = $_typedResult.readTableOrNull(_expensesRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }
}

class $$FundingPeriodsTableFilterComposer
    extends Composer<_$AppDatabase, $FundingPeriodsTable> {
  $$FundingPeriodsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get title => $composableBuilder(
      column: $table.title, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get startDate => $composableBuilder(
      column: $table.startDate, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get endDate => $composableBuilder(
      column: $table.endDate, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get totalBudget => $composableBuilder(
      column: $table.totalBudget, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get notes => $composableBuilder(
      column: $table.notes, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get sourceAccountId => $composableBuilder(
      column: $table.sourceAccountId,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get updatedAt => $composableBuilder(
      column: $table.updatedAt, builder: (column) => ColumnFilters(column));

  Expression<bool> accountAllocationsRefs(
      Expression<bool> Function($$AccountAllocationsTableFilterComposer f) f) {
    final $$AccountAllocationsTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.accountAllocations,
        getReferencedColumn: (t) => t.fundingPeriodId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$AccountAllocationsTableFilterComposer(
              $db: $db,
              $table: $db.accountAllocations,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }

  Expression<bool> spendingPlansRefs(
      Expression<bool> Function($$SpendingPlansTableFilterComposer f) f) {
    final $$SpendingPlansTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.spendingPlans,
        getReferencedColumn: (t) => t.fundingPeriodId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$SpendingPlansTableFilterComposer(
              $db: $db,
              $table: $db.spendingPlans,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }

  Expression<bool> expensesRefs(
      Expression<bool> Function($$ExpensesTableFilterComposer f) f) {
    final $$ExpensesTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.expenses,
        getReferencedColumn: (t) => t.fundingPeriodId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$ExpensesTableFilterComposer(
              $db: $db,
              $table: $db.expenses,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }
}

class $$FundingPeriodsTableOrderingComposer
    extends Composer<_$AppDatabase, $FundingPeriodsTable> {
  $$FundingPeriodsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get title => $composableBuilder(
      column: $table.title, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get startDate => $composableBuilder(
      column: $table.startDate, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get endDate => $composableBuilder(
      column: $table.endDate, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get totalBudget => $composableBuilder(
      column: $table.totalBudget, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get notes => $composableBuilder(
      column: $table.notes, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get sourceAccountId => $composableBuilder(
      column: $table.sourceAccountId,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get updatedAt => $composableBuilder(
      column: $table.updatedAt, builder: (column) => ColumnOrderings(column));
}

class $$FundingPeriodsTableAnnotationComposer
    extends Composer<_$AppDatabase, $FundingPeriodsTable> {
  $$FundingPeriodsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => column);

  GeneratedColumn<String> get startDate =>
      $composableBuilder(column: $table.startDate, builder: (column) => column);

  GeneratedColumn<String> get endDate =>
      $composableBuilder(column: $table.endDate, builder: (column) => column);

  GeneratedColumn<double> get totalBudget => $composableBuilder(
      column: $table.totalBudget, builder: (column) => column);

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);

  GeneratedColumn<String> get sourceAccountId => $composableBuilder(
      column: $table.sourceAccountId, builder: (column) => column);

  GeneratedColumn<String> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<String> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  Expression<T> accountAllocationsRefs<T extends Object>(
      Expression<T> Function($$AccountAllocationsTableAnnotationComposer a) f) {
    final $$AccountAllocationsTableAnnotationComposer composer =
        $composerBuilder(
            composer: this,
            getCurrentColumn: (t) => t.id,
            referencedTable: $db.accountAllocations,
            getReferencedColumn: (t) => t.fundingPeriodId,
            builder: (joinBuilder,
                    {$addJoinBuilderToRootComposer,
                    $removeJoinBuilderFromRootComposer}) =>
                $$AccountAllocationsTableAnnotationComposer(
                  $db: $db,
                  $table: $db.accountAllocations,
                  $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                  joinBuilder: joinBuilder,
                  $removeJoinBuilderFromRootComposer:
                      $removeJoinBuilderFromRootComposer,
                ));
    return f(composer);
  }

  Expression<T> spendingPlansRefs<T extends Object>(
      Expression<T> Function($$SpendingPlansTableAnnotationComposer a) f) {
    final $$SpendingPlansTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.spendingPlans,
        getReferencedColumn: (t) => t.fundingPeriodId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$SpendingPlansTableAnnotationComposer(
              $db: $db,
              $table: $db.spendingPlans,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }

  Expression<T> expensesRefs<T extends Object>(
      Expression<T> Function($$ExpensesTableAnnotationComposer a) f) {
    final $$ExpensesTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.expenses,
        getReferencedColumn: (t) => t.fundingPeriodId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$ExpensesTableAnnotationComposer(
              $db: $db,
              $table: $db.expenses,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }
}

class $$FundingPeriodsTableTableManager extends RootTableManager<
    _$AppDatabase,
    $FundingPeriodsTable,
    FundingPeriod,
    $$FundingPeriodsTableFilterComposer,
    $$FundingPeriodsTableOrderingComposer,
    $$FundingPeriodsTableAnnotationComposer,
    $$FundingPeriodsTableCreateCompanionBuilder,
    $$FundingPeriodsTableUpdateCompanionBuilder,
    (FundingPeriod, $$FundingPeriodsTableReferences),
    FundingPeriod,
    PrefetchHooks Function(
        {bool accountAllocationsRefs,
        bool spendingPlansRefs,
        bool expensesRefs})> {
  $$FundingPeriodsTableTableManager(
      _$AppDatabase db, $FundingPeriodsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$FundingPeriodsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$FundingPeriodsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$FundingPeriodsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<String> title = const Value.absent(),
            Value<String> startDate = const Value.absent(),
            Value<String> endDate = const Value.absent(),
            Value<double> totalBudget = const Value.absent(),
            Value<String?> notes = const Value.absent(),
            Value<String?> sourceAccountId = const Value.absent(),
            Value<String> createdAt = const Value.absent(),
            Value<String> updatedAt = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              FundingPeriodsCompanion(
            id: id,
            title: title,
            startDate: startDate,
            endDate: endDate,
            totalBudget: totalBudget,
            notes: notes,
            sourceAccountId: sourceAccountId,
            createdAt: createdAt,
            updatedAt: updatedAt,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String id,
            required String title,
            required String startDate,
            required String endDate,
            required double totalBudget,
            Value<String?> notes = const Value.absent(),
            Value<String?> sourceAccountId = const Value.absent(),
            required String createdAt,
            required String updatedAt,
            Value<int> rowid = const Value.absent(),
          }) =>
              FundingPeriodsCompanion.insert(
            id: id,
            title: title,
            startDate: startDate,
            endDate: endDate,
            totalBudget: totalBudget,
            notes: notes,
            sourceAccountId: sourceAccountId,
            createdAt: createdAt,
            updatedAt: updatedAt,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable(table),
                    $$FundingPeriodsTableReferences(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: (
              {accountAllocationsRefs = false,
              spendingPlansRefs = false,
              expensesRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [
                if (accountAllocationsRefs) db.accountAllocations,
                if (spendingPlansRefs) db.spendingPlans,
                if (expensesRefs) db.expenses
              ],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (accountAllocationsRefs)
                    await $_getPrefetchedData(
                        currentTable: table,
                        referencedTable: $$FundingPeriodsTableReferences
                            ._accountAllocationsRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$FundingPeriodsTableReferences(db, table, p0)
                                .accountAllocationsRefs,
                        referencedItemsForCurrentItem:
                            (item, referencedItems) => referencedItems
                                .where((e) => e.fundingPeriodId == item.id),
                        typedResults: items),
                  if (spendingPlansRefs)
                    await $_getPrefetchedData(
                        currentTable: table,
                        referencedTable: $$FundingPeriodsTableReferences
                            ._spendingPlansRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$FundingPeriodsTableReferences(db, table, p0)
                                .spendingPlansRefs,
                        referencedItemsForCurrentItem:
                            (item, referencedItems) => referencedItems
                                .where((e) => e.fundingPeriodId == item.id),
                        typedResults: items),
                  if (expensesRefs)
                    await $_getPrefetchedData(
                        currentTable: table,
                        referencedTable: $$FundingPeriodsTableReferences
                            ._expensesRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$FundingPeriodsTableReferences(db, table, p0)
                                .expensesRefs,
                        referencedItemsForCurrentItem:
                            (item, referencedItems) => referencedItems
                                .where((e) => e.fundingPeriodId == item.id),
                        typedResults: items)
                ];
              },
            );
          },
        ));
}

typedef $$FundingPeriodsTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $FundingPeriodsTable,
    FundingPeriod,
    $$FundingPeriodsTableFilterComposer,
    $$FundingPeriodsTableOrderingComposer,
    $$FundingPeriodsTableAnnotationComposer,
    $$FundingPeriodsTableCreateCompanionBuilder,
    $$FundingPeriodsTableUpdateCompanionBuilder,
    (FundingPeriod, $$FundingPeriodsTableReferences),
    FundingPeriod,
    PrefetchHooks Function(
        {bool accountAllocationsRefs,
        bool spendingPlansRefs,
        bool expensesRefs})>;
typedef $$AccountAllocationsTableCreateCompanionBuilder
    = AccountAllocationsCompanion Function({
  required String id,
  required String fundingPeriodId,
  required String accountId,
  required double amount,
  Value<bool> isBalanceCarryover,
  Value<bool> isTransferred,
  Value<String?> transferId,
  required String createdAt,
  Value<int> rowid,
});
typedef $$AccountAllocationsTableUpdateCompanionBuilder
    = AccountAllocationsCompanion Function({
  Value<String> id,
  Value<String> fundingPeriodId,
  Value<String> accountId,
  Value<double> amount,
  Value<bool> isBalanceCarryover,
  Value<bool> isTransferred,
  Value<String?> transferId,
  Value<String> createdAt,
  Value<int> rowid,
});

final class $$AccountAllocationsTableReferences extends BaseReferences<
    _$AppDatabase, $AccountAllocationsTable, AccountAllocation> {
  $$AccountAllocationsTableReferences(
      super.$_db, super.$_table, super.$_typedResult);

  static $FundingPeriodsTable _fundingPeriodIdTable(_$AppDatabase db) =>
      db.fundingPeriods.createAlias($_aliasNameGenerator(
          db.accountAllocations.fundingPeriodId, db.fundingPeriods.id));

  $$FundingPeriodsTableProcessedTableManager? get fundingPeriodId {
    if ($_item.fundingPeriodId == null) return null;
    final manager = $$FundingPeriodsTableTableManager($_db, $_db.fundingPeriods)
        .filter((f) => f.id($_item.fundingPeriodId!));
    final item = $_typedResult.readTableOrNull(_fundingPeriodIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }

  static $BankAccountsTable _accountIdTable(_$AppDatabase db) =>
      db.bankAccounts.createAlias($_aliasNameGenerator(
          db.accountAllocations.accountId, db.bankAccounts.id));

  $$BankAccountsTableProcessedTableManager? get accountId {
    if ($_item.accountId == null) return null;
    final manager = $$BankAccountsTableTableManager($_db, $_db.bankAccounts)
        .filter((f) => f.id($_item.accountId!));
    final item = $_typedResult.readTableOrNull(_accountIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }
}

class $$AccountAllocationsTableFilterComposer
    extends Composer<_$AppDatabase, $AccountAllocationsTable> {
  $$AccountAllocationsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get amount => $composableBuilder(
      column: $table.amount, builder: (column) => ColumnFilters(column));

  ColumnFilters<bool> get isBalanceCarryover => $composableBuilder(
      column: $table.isBalanceCarryover,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<bool> get isTransferred => $composableBuilder(
      column: $table.isTransferred, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get transferId => $composableBuilder(
      column: $table.transferId, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnFilters(column));

  $$FundingPeriodsTableFilterComposer get fundingPeriodId {
    final $$FundingPeriodsTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.fundingPeriodId,
        referencedTable: $db.fundingPeriods,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$FundingPeriodsTableFilterComposer(
              $db: $db,
              $table: $db.fundingPeriods,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $$BankAccountsTableFilterComposer get accountId {
    final $$BankAccountsTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.accountId,
        referencedTable: $db.bankAccounts,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$BankAccountsTableFilterComposer(
              $db: $db,
              $table: $db.bankAccounts,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$AccountAllocationsTableOrderingComposer
    extends Composer<_$AppDatabase, $AccountAllocationsTable> {
  $$AccountAllocationsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get amount => $composableBuilder(
      column: $table.amount, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<bool> get isBalanceCarryover => $composableBuilder(
      column: $table.isBalanceCarryover,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<bool> get isTransferred => $composableBuilder(
      column: $table.isTransferred,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get transferId => $composableBuilder(
      column: $table.transferId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnOrderings(column));

  $$FundingPeriodsTableOrderingComposer get fundingPeriodId {
    final $$FundingPeriodsTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.fundingPeriodId,
        referencedTable: $db.fundingPeriods,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$FundingPeriodsTableOrderingComposer(
              $db: $db,
              $table: $db.fundingPeriods,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $$BankAccountsTableOrderingComposer get accountId {
    final $$BankAccountsTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.accountId,
        referencedTable: $db.bankAccounts,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$BankAccountsTableOrderingComposer(
              $db: $db,
              $table: $db.bankAccounts,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$AccountAllocationsTableAnnotationComposer
    extends Composer<_$AppDatabase, $AccountAllocationsTable> {
  $$AccountAllocationsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<double> get amount =>
      $composableBuilder(column: $table.amount, builder: (column) => column);

  GeneratedColumn<bool> get isBalanceCarryover => $composableBuilder(
      column: $table.isBalanceCarryover, builder: (column) => column);

  GeneratedColumn<bool> get isTransferred => $composableBuilder(
      column: $table.isTransferred, builder: (column) => column);

  GeneratedColumn<String> get transferId => $composableBuilder(
      column: $table.transferId, builder: (column) => column);

  GeneratedColumn<String> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  $$FundingPeriodsTableAnnotationComposer get fundingPeriodId {
    final $$FundingPeriodsTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.fundingPeriodId,
        referencedTable: $db.fundingPeriods,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$FundingPeriodsTableAnnotationComposer(
              $db: $db,
              $table: $db.fundingPeriods,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $$BankAccountsTableAnnotationComposer get accountId {
    final $$BankAccountsTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.accountId,
        referencedTable: $db.bankAccounts,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$BankAccountsTableAnnotationComposer(
              $db: $db,
              $table: $db.bankAccounts,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$AccountAllocationsTableTableManager extends RootTableManager<
    _$AppDatabase,
    $AccountAllocationsTable,
    AccountAllocation,
    $$AccountAllocationsTableFilterComposer,
    $$AccountAllocationsTableOrderingComposer,
    $$AccountAllocationsTableAnnotationComposer,
    $$AccountAllocationsTableCreateCompanionBuilder,
    $$AccountAllocationsTableUpdateCompanionBuilder,
    (AccountAllocation, $$AccountAllocationsTableReferences),
    AccountAllocation,
    PrefetchHooks Function({bool fundingPeriodId, bool accountId})> {
  $$AccountAllocationsTableTableManager(
      _$AppDatabase db, $AccountAllocationsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$AccountAllocationsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$AccountAllocationsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$AccountAllocationsTableAnnotationComposer(
                  $db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<String> fundingPeriodId = const Value.absent(),
            Value<String> accountId = const Value.absent(),
            Value<double> amount = const Value.absent(),
            Value<bool> isBalanceCarryover = const Value.absent(),
            Value<bool> isTransferred = const Value.absent(),
            Value<String?> transferId = const Value.absent(),
            Value<String> createdAt = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              AccountAllocationsCompanion(
            id: id,
            fundingPeriodId: fundingPeriodId,
            accountId: accountId,
            amount: amount,
            isBalanceCarryover: isBalanceCarryover,
            isTransferred: isTransferred,
            transferId: transferId,
            createdAt: createdAt,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String id,
            required String fundingPeriodId,
            required String accountId,
            required double amount,
            Value<bool> isBalanceCarryover = const Value.absent(),
            Value<bool> isTransferred = const Value.absent(),
            Value<String?> transferId = const Value.absent(),
            required String createdAt,
            Value<int> rowid = const Value.absent(),
          }) =>
              AccountAllocationsCompanion.insert(
            id: id,
            fundingPeriodId: fundingPeriodId,
            accountId: accountId,
            amount: amount,
            isBalanceCarryover: isBalanceCarryover,
            isTransferred: isTransferred,
            transferId: transferId,
            createdAt: createdAt,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable(table),
                    $$AccountAllocationsTableReferences(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: (
              {fundingPeriodId = false, accountId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins: <
                  T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic>>(state) {
                if (fundingPeriodId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.fundingPeriodId,
                    referencedTable: $$AccountAllocationsTableReferences
                        ._fundingPeriodIdTable(db),
                    referencedColumn: $$AccountAllocationsTableReferences
                        ._fundingPeriodIdTable(db)
                        .id,
                  ) as T;
                }
                if (accountId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.accountId,
                    referencedTable:
                        $$AccountAllocationsTableReferences._accountIdTable(db),
                    referencedColumn: $$AccountAllocationsTableReferences
                        ._accountIdTable(db)
                        .id,
                  ) as T;
                }

                return state;
              },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ));
}

typedef $$AccountAllocationsTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $AccountAllocationsTable,
    AccountAllocation,
    $$AccountAllocationsTableFilterComposer,
    $$AccountAllocationsTableOrderingComposer,
    $$AccountAllocationsTableAnnotationComposer,
    $$AccountAllocationsTableCreateCompanionBuilder,
    $$AccountAllocationsTableUpdateCompanionBuilder,
    (AccountAllocation, $$AccountAllocationsTableReferences),
    AccountAllocation,
    PrefetchHooks Function({bool fundingPeriodId, bool accountId})>;
typedef $$SpendingPlansTableCreateCompanionBuilder = SpendingPlansCompanion
    Function({
  required String id,
  required String fundingPeriodId,
  required String categoryId,
  required double plannedAmount,
  required String createdAt,
  required String updatedAt,
  Value<int> rowid,
});
typedef $$SpendingPlansTableUpdateCompanionBuilder = SpendingPlansCompanion
    Function({
  Value<String> id,
  Value<String> fundingPeriodId,
  Value<String> categoryId,
  Value<double> plannedAmount,
  Value<String> createdAt,
  Value<String> updatedAt,
  Value<int> rowid,
});

final class $$SpendingPlansTableReferences
    extends BaseReferences<_$AppDatabase, $SpendingPlansTable, SpendingPlan> {
  $$SpendingPlansTableReferences(
      super.$_db, super.$_table, super.$_typedResult);

  static $FundingPeriodsTable _fundingPeriodIdTable(_$AppDatabase db) =>
      db.fundingPeriods.createAlias($_aliasNameGenerator(
          db.spendingPlans.fundingPeriodId, db.fundingPeriods.id));

  $$FundingPeriodsTableProcessedTableManager? get fundingPeriodId {
    if ($_item.fundingPeriodId == null) return null;
    final manager = $$FundingPeriodsTableTableManager($_db, $_db.fundingPeriods)
        .filter((f) => f.id($_item.fundingPeriodId!));
    final item = $_typedResult.readTableOrNull(_fundingPeriodIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }

  static $SpendingCategoriesTable _categoryIdTable(_$AppDatabase db) =>
      db.spendingCategories.createAlias($_aliasNameGenerator(
          db.spendingPlans.categoryId, db.spendingCategories.id));

  $$SpendingCategoriesTableProcessedTableManager? get categoryId {
    if ($_item.categoryId == null) return null;
    final manager =
        $$SpendingCategoriesTableTableManager($_db, $_db.spendingCategories)
            .filter((f) => f.id($_item.categoryId!));
    final item = $_typedResult.readTableOrNull(_categoryIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }

  static MultiTypedResultKey<$CategoryFundingSourcesTable,
      List<CategoryFundingSource>> _categoryFundingSourcesRefsTable(
          _$AppDatabase db) =>
      MultiTypedResultKey.fromTable(db.categoryFundingSources,
          aliasName: $_aliasNameGenerator(
              db.spendingPlans.id, db.categoryFundingSources.spendingPlanId));

  $$CategoryFundingSourcesTableProcessedTableManager
      get categoryFundingSourcesRefs {
    final manager = $$CategoryFundingSourcesTableTableManager(
            $_db, $_db.categoryFundingSources)
        .filter((f) => f.spendingPlanId.id($_item.id));

    final cache =
        $_typedResult.readTableOrNull(_categoryFundingSourcesRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }
}

class $$SpendingPlansTableFilterComposer
    extends Composer<_$AppDatabase, $SpendingPlansTable> {
  $$SpendingPlansTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get plannedAmount => $composableBuilder(
      column: $table.plannedAmount, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get updatedAt => $composableBuilder(
      column: $table.updatedAt, builder: (column) => ColumnFilters(column));

  $$FundingPeriodsTableFilterComposer get fundingPeriodId {
    final $$FundingPeriodsTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.fundingPeriodId,
        referencedTable: $db.fundingPeriods,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$FundingPeriodsTableFilterComposer(
              $db: $db,
              $table: $db.fundingPeriods,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $$SpendingCategoriesTableFilterComposer get categoryId {
    final $$SpendingCategoriesTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.categoryId,
        referencedTable: $db.spendingCategories,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$SpendingCategoriesTableFilterComposer(
              $db: $db,
              $table: $db.spendingCategories,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  Expression<bool> categoryFundingSourcesRefs(
      Expression<bool> Function($$CategoryFundingSourcesTableFilterComposer f)
          f) {
    final $$CategoryFundingSourcesTableFilterComposer composer =
        $composerBuilder(
            composer: this,
            getCurrentColumn: (t) => t.id,
            referencedTable: $db.categoryFundingSources,
            getReferencedColumn: (t) => t.spendingPlanId,
            builder: (joinBuilder,
                    {$addJoinBuilderToRootComposer,
                    $removeJoinBuilderFromRootComposer}) =>
                $$CategoryFundingSourcesTableFilterComposer(
                  $db: $db,
                  $table: $db.categoryFundingSources,
                  $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                  joinBuilder: joinBuilder,
                  $removeJoinBuilderFromRootComposer:
                      $removeJoinBuilderFromRootComposer,
                ));
    return f(composer);
  }
}

class $$SpendingPlansTableOrderingComposer
    extends Composer<_$AppDatabase, $SpendingPlansTable> {
  $$SpendingPlansTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get plannedAmount => $composableBuilder(
      column: $table.plannedAmount,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get updatedAt => $composableBuilder(
      column: $table.updatedAt, builder: (column) => ColumnOrderings(column));

  $$FundingPeriodsTableOrderingComposer get fundingPeriodId {
    final $$FundingPeriodsTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.fundingPeriodId,
        referencedTable: $db.fundingPeriods,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$FundingPeriodsTableOrderingComposer(
              $db: $db,
              $table: $db.fundingPeriods,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $$SpendingCategoriesTableOrderingComposer get categoryId {
    final $$SpendingCategoriesTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.categoryId,
        referencedTable: $db.spendingCategories,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$SpendingCategoriesTableOrderingComposer(
              $db: $db,
              $table: $db.spendingCategories,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$SpendingPlansTableAnnotationComposer
    extends Composer<_$AppDatabase, $SpendingPlansTable> {
  $$SpendingPlansTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<double> get plannedAmount => $composableBuilder(
      column: $table.plannedAmount, builder: (column) => column);

  GeneratedColumn<String> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<String> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  $$FundingPeriodsTableAnnotationComposer get fundingPeriodId {
    final $$FundingPeriodsTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.fundingPeriodId,
        referencedTable: $db.fundingPeriods,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$FundingPeriodsTableAnnotationComposer(
              $db: $db,
              $table: $db.fundingPeriods,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $$SpendingCategoriesTableAnnotationComposer get categoryId {
    final $$SpendingCategoriesTableAnnotationComposer composer =
        $composerBuilder(
            composer: this,
            getCurrentColumn: (t) => t.categoryId,
            referencedTable: $db.spendingCategories,
            getReferencedColumn: (t) => t.id,
            builder: (joinBuilder,
                    {$addJoinBuilderToRootComposer,
                    $removeJoinBuilderFromRootComposer}) =>
                $$SpendingCategoriesTableAnnotationComposer(
                  $db: $db,
                  $table: $db.spendingCategories,
                  $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                  joinBuilder: joinBuilder,
                  $removeJoinBuilderFromRootComposer:
                      $removeJoinBuilderFromRootComposer,
                ));
    return composer;
  }

  Expression<T> categoryFundingSourcesRefs<T extends Object>(
      Expression<T> Function($$CategoryFundingSourcesTableAnnotationComposer a)
          f) {
    final $$CategoryFundingSourcesTableAnnotationComposer composer =
        $composerBuilder(
            composer: this,
            getCurrentColumn: (t) => t.id,
            referencedTable: $db.categoryFundingSources,
            getReferencedColumn: (t) => t.spendingPlanId,
            builder: (joinBuilder,
                    {$addJoinBuilderToRootComposer,
                    $removeJoinBuilderFromRootComposer}) =>
                $$CategoryFundingSourcesTableAnnotationComposer(
                  $db: $db,
                  $table: $db.categoryFundingSources,
                  $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                  joinBuilder: joinBuilder,
                  $removeJoinBuilderFromRootComposer:
                      $removeJoinBuilderFromRootComposer,
                ));
    return f(composer);
  }
}

class $$SpendingPlansTableTableManager extends RootTableManager<
    _$AppDatabase,
    $SpendingPlansTable,
    SpendingPlan,
    $$SpendingPlansTableFilterComposer,
    $$SpendingPlansTableOrderingComposer,
    $$SpendingPlansTableAnnotationComposer,
    $$SpendingPlansTableCreateCompanionBuilder,
    $$SpendingPlansTableUpdateCompanionBuilder,
    (SpendingPlan, $$SpendingPlansTableReferences),
    SpendingPlan,
    PrefetchHooks Function(
        {bool fundingPeriodId,
        bool categoryId,
        bool categoryFundingSourcesRefs})> {
  $$SpendingPlansTableTableManager(_$AppDatabase db, $SpendingPlansTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SpendingPlansTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SpendingPlansTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SpendingPlansTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<String> fundingPeriodId = const Value.absent(),
            Value<String> categoryId = const Value.absent(),
            Value<double> plannedAmount = const Value.absent(),
            Value<String> createdAt = const Value.absent(),
            Value<String> updatedAt = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              SpendingPlansCompanion(
            id: id,
            fundingPeriodId: fundingPeriodId,
            categoryId: categoryId,
            plannedAmount: plannedAmount,
            createdAt: createdAt,
            updatedAt: updatedAt,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String id,
            required String fundingPeriodId,
            required String categoryId,
            required double plannedAmount,
            required String createdAt,
            required String updatedAt,
            Value<int> rowid = const Value.absent(),
          }) =>
              SpendingPlansCompanion.insert(
            id: id,
            fundingPeriodId: fundingPeriodId,
            categoryId: categoryId,
            plannedAmount: plannedAmount,
            createdAt: createdAt,
            updatedAt: updatedAt,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable(table),
                    $$SpendingPlansTableReferences(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: (
              {fundingPeriodId = false,
              categoryId = false,
              categoryFundingSourcesRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [
                if (categoryFundingSourcesRefs) db.categoryFundingSources
              ],
              addJoins: <
                  T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic>>(state) {
                if (fundingPeriodId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.fundingPeriodId,
                    referencedTable: $$SpendingPlansTableReferences
                        ._fundingPeriodIdTable(db),
                    referencedColumn: $$SpendingPlansTableReferences
                        ._fundingPeriodIdTable(db)
                        .id,
                  ) as T;
                }
                if (categoryId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.categoryId,
                    referencedTable:
                        $$SpendingPlansTableReferences._categoryIdTable(db),
                    referencedColumn:
                        $$SpendingPlansTableReferences._categoryIdTable(db).id,
                  ) as T;
                }

                return state;
              },
              getPrefetchedDataCallback: (items) async {
                return [
                  if (categoryFundingSourcesRefs)
                    await $_getPrefetchedData(
                        currentTable: table,
                        referencedTable: $$SpendingPlansTableReferences
                            ._categoryFundingSourcesRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$SpendingPlansTableReferences(db, table, p0)
                                .categoryFundingSourcesRefs,
                        referencedItemsForCurrentItem:
                            (item, referencedItems) => referencedItems
                                .where((e) => e.spendingPlanId == item.id),
                        typedResults: items)
                ];
              },
            );
          },
        ));
}

typedef $$SpendingPlansTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $SpendingPlansTable,
    SpendingPlan,
    $$SpendingPlansTableFilterComposer,
    $$SpendingPlansTableOrderingComposer,
    $$SpendingPlansTableAnnotationComposer,
    $$SpendingPlansTableCreateCompanionBuilder,
    $$SpendingPlansTableUpdateCompanionBuilder,
    (SpendingPlan, $$SpendingPlansTableReferences),
    SpendingPlan,
    PrefetchHooks Function(
        {bool fundingPeriodId,
        bool categoryId,
        bool categoryFundingSourcesRefs})>;
typedef $$CategoryFundingSourcesTableCreateCompanionBuilder
    = CategoryFundingSourcesCompanion Function({
  required String id,
  required String spendingPlanId,
  required String accountId,
  required double amount,
  Value<int> rowid,
});
typedef $$CategoryFundingSourcesTableUpdateCompanionBuilder
    = CategoryFundingSourcesCompanion Function({
  Value<String> id,
  Value<String> spendingPlanId,
  Value<String> accountId,
  Value<double> amount,
  Value<int> rowid,
});

final class $$CategoryFundingSourcesTableReferences extends BaseReferences<
    _$AppDatabase, $CategoryFundingSourcesTable, CategoryFundingSource> {
  $$CategoryFundingSourcesTableReferences(
      super.$_db, super.$_table, super.$_typedResult);

  static $SpendingPlansTable _spendingPlanIdTable(_$AppDatabase db) =>
      db.spendingPlans.createAlias($_aliasNameGenerator(
          db.categoryFundingSources.spendingPlanId, db.spendingPlans.id));

  $$SpendingPlansTableProcessedTableManager? get spendingPlanId {
    if ($_item.spendingPlanId == null) return null;
    final manager = $$SpendingPlansTableTableManager($_db, $_db.spendingPlans)
        .filter((f) => f.id($_item.spendingPlanId!));
    final item = $_typedResult.readTableOrNull(_spendingPlanIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }

  static $BankAccountsTable _accountIdTable(_$AppDatabase db) =>
      db.bankAccounts.createAlias($_aliasNameGenerator(
          db.categoryFundingSources.accountId, db.bankAccounts.id));

  $$BankAccountsTableProcessedTableManager? get accountId {
    if ($_item.accountId == null) return null;
    final manager = $$BankAccountsTableTableManager($_db, $_db.bankAccounts)
        .filter((f) => f.id($_item.accountId!));
    final item = $_typedResult.readTableOrNull(_accountIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }
}

class $$CategoryFundingSourcesTableFilterComposer
    extends Composer<_$AppDatabase, $CategoryFundingSourcesTable> {
  $$CategoryFundingSourcesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get amount => $composableBuilder(
      column: $table.amount, builder: (column) => ColumnFilters(column));

  $$SpendingPlansTableFilterComposer get spendingPlanId {
    final $$SpendingPlansTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.spendingPlanId,
        referencedTable: $db.spendingPlans,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$SpendingPlansTableFilterComposer(
              $db: $db,
              $table: $db.spendingPlans,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $$BankAccountsTableFilterComposer get accountId {
    final $$BankAccountsTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.accountId,
        referencedTable: $db.bankAccounts,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$BankAccountsTableFilterComposer(
              $db: $db,
              $table: $db.bankAccounts,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$CategoryFundingSourcesTableOrderingComposer
    extends Composer<_$AppDatabase, $CategoryFundingSourcesTable> {
  $$CategoryFundingSourcesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get amount => $composableBuilder(
      column: $table.amount, builder: (column) => ColumnOrderings(column));

  $$SpendingPlansTableOrderingComposer get spendingPlanId {
    final $$SpendingPlansTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.spendingPlanId,
        referencedTable: $db.spendingPlans,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$SpendingPlansTableOrderingComposer(
              $db: $db,
              $table: $db.spendingPlans,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $$BankAccountsTableOrderingComposer get accountId {
    final $$BankAccountsTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.accountId,
        referencedTable: $db.bankAccounts,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$BankAccountsTableOrderingComposer(
              $db: $db,
              $table: $db.bankAccounts,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$CategoryFundingSourcesTableAnnotationComposer
    extends Composer<_$AppDatabase, $CategoryFundingSourcesTable> {
  $$CategoryFundingSourcesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<double> get amount =>
      $composableBuilder(column: $table.amount, builder: (column) => column);

  $$SpendingPlansTableAnnotationComposer get spendingPlanId {
    final $$SpendingPlansTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.spendingPlanId,
        referencedTable: $db.spendingPlans,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$SpendingPlansTableAnnotationComposer(
              $db: $db,
              $table: $db.spendingPlans,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $$BankAccountsTableAnnotationComposer get accountId {
    final $$BankAccountsTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.accountId,
        referencedTable: $db.bankAccounts,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$BankAccountsTableAnnotationComposer(
              $db: $db,
              $table: $db.bankAccounts,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$CategoryFundingSourcesTableTableManager extends RootTableManager<
    _$AppDatabase,
    $CategoryFundingSourcesTable,
    CategoryFundingSource,
    $$CategoryFundingSourcesTableFilterComposer,
    $$CategoryFundingSourcesTableOrderingComposer,
    $$CategoryFundingSourcesTableAnnotationComposer,
    $$CategoryFundingSourcesTableCreateCompanionBuilder,
    $$CategoryFundingSourcesTableUpdateCompanionBuilder,
    (CategoryFundingSource, $$CategoryFundingSourcesTableReferences),
    CategoryFundingSource,
    PrefetchHooks Function({bool spendingPlanId, bool accountId})> {
  $$CategoryFundingSourcesTableTableManager(
      _$AppDatabase db, $CategoryFundingSourcesTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$CategoryFundingSourcesTableFilterComposer(
                  $db: db, $table: table),
          createOrderingComposer: () =>
              $$CategoryFundingSourcesTableOrderingComposer(
                  $db: db, $table: table),
          createComputedFieldComposer: () =>
              $$CategoryFundingSourcesTableAnnotationComposer(
                  $db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<String> spendingPlanId = const Value.absent(),
            Value<String> accountId = const Value.absent(),
            Value<double> amount = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              CategoryFundingSourcesCompanion(
            id: id,
            spendingPlanId: spendingPlanId,
            accountId: accountId,
            amount: amount,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String id,
            required String spendingPlanId,
            required String accountId,
            required double amount,
            Value<int> rowid = const Value.absent(),
          }) =>
              CategoryFundingSourcesCompanion.insert(
            id: id,
            spendingPlanId: spendingPlanId,
            accountId: accountId,
            amount: amount,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable(table),
                    $$CategoryFundingSourcesTableReferences(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: ({spendingPlanId = false, accountId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins: <
                  T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic>>(state) {
                if (spendingPlanId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.spendingPlanId,
                    referencedTable: $$CategoryFundingSourcesTableReferences
                        ._spendingPlanIdTable(db),
                    referencedColumn: $$CategoryFundingSourcesTableReferences
                        ._spendingPlanIdTable(db)
                        .id,
                  ) as T;
                }
                if (accountId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.accountId,
                    referencedTable: $$CategoryFundingSourcesTableReferences
                        ._accountIdTable(db),
                    referencedColumn: $$CategoryFundingSourcesTableReferences
                        ._accountIdTable(db)
                        .id,
                  ) as T;
                }

                return state;
              },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ));
}

typedef $$CategoryFundingSourcesTableProcessedTableManager
    = ProcessedTableManager<
        _$AppDatabase,
        $CategoryFundingSourcesTable,
        CategoryFundingSource,
        $$CategoryFundingSourcesTableFilterComposer,
        $$CategoryFundingSourcesTableOrderingComposer,
        $$CategoryFundingSourcesTableAnnotationComposer,
        $$CategoryFundingSourcesTableCreateCompanionBuilder,
        $$CategoryFundingSourcesTableUpdateCompanionBuilder,
        (CategoryFundingSource, $$CategoryFundingSourcesTableReferences),
        CategoryFundingSource,
        PrefetchHooks Function({bool spendingPlanId, bool accountId})>;
typedef $$ExpensesTableCreateCompanionBuilder = ExpensesCompanion Function({
  required String id,
  required double amount,
  required String categoryId,
  required String accountId,
  Value<String?> fundingPeriodId,
  Value<String?> fundingSourceTypeId,
  Value<String?> merchant,
  Value<String?> notes,
  Value<String?> receiptImagePath,
  required String expenseDate,
  Value<ExpenseType> expenseType,
  Value<String?> savingsTargetAccountId,
  Value<bool> excludeFromBudget,
  required String createdAt,
  required String updatedAt,
  Value<int> rowid,
});
typedef $$ExpensesTableUpdateCompanionBuilder = ExpensesCompanion Function({
  Value<String> id,
  Value<double> amount,
  Value<String> categoryId,
  Value<String> accountId,
  Value<String?> fundingPeriodId,
  Value<String?> fundingSourceTypeId,
  Value<String?> merchant,
  Value<String?> notes,
  Value<String?> receiptImagePath,
  Value<String> expenseDate,
  Value<ExpenseType> expenseType,
  Value<String?> savingsTargetAccountId,
  Value<bool> excludeFromBudget,
  Value<String> createdAt,
  Value<String> updatedAt,
  Value<int> rowid,
});

final class $$ExpensesTableReferences
    extends BaseReferences<_$AppDatabase, $ExpensesTable, Expense> {
  $$ExpensesTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $SpendingCategoriesTable _categoryIdTable(_$AppDatabase db) =>
      db.spendingCategories.createAlias($_aliasNameGenerator(
          db.expenses.categoryId, db.spendingCategories.id));

  $$SpendingCategoriesTableProcessedTableManager? get categoryId {
    if ($_item.categoryId == null) return null;
    final manager =
        $$SpendingCategoriesTableTableManager($_db, $_db.spendingCategories)
            .filter((f) => f.id($_item.categoryId!));
    final item = $_typedResult.readTableOrNull(_categoryIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }

  static $BankAccountsTable _accountIdTable(_$AppDatabase db) =>
      db.bankAccounts.createAlias(
          $_aliasNameGenerator(db.expenses.accountId, db.bankAccounts.id));

  $$BankAccountsTableProcessedTableManager? get accountId {
    if ($_item.accountId == null) return null;
    final manager = $$BankAccountsTableTableManager($_db, $_db.bankAccounts)
        .filter((f) => f.id($_item.accountId!));
    final item = $_typedResult.readTableOrNull(_accountIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }

  static $FundingPeriodsTable _fundingPeriodIdTable(_$AppDatabase db) =>
      db.fundingPeriods.createAlias($_aliasNameGenerator(
          db.expenses.fundingPeriodId, db.fundingPeriods.id));

  $$FundingPeriodsTableProcessedTableManager? get fundingPeriodId {
    if ($_item.fundingPeriodId == null) return null;
    final manager = $$FundingPeriodsTableTableManager($_db, $_db.fundingPeriods)
        .filter((f) => f.id($_item.fundingPeriodId!));
    final item = $_typedResult.readTableOrNull(_fundingPeriodIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }

  static $FundingSourceTypesTable _fundingSourceTypeIdTable(_$AppDatabase db) =>
      db.fundingSourceTypes.createAlias($_aliasNameGenerator(
          db.expenses.fundingSourceTypeId, db.fundingSourceTypes.id));

  $$FundingSourceTypesTableProcessedTableManager? get fundingSourceTypeId {
    if ($_item.fundingSourceTypeId == null) return null;
    final manager =
        $$FundingSourceTypesTableTableManager($_db, $_db.fundingSourceTypes)
            .filter((f) => f.id($_item.fundingSourceTypeId!));
    final item = $_typedResult.readTableOrNull(_fundingSourceTypeIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }

  static MultiTypedResultKey<$ExpenseTagsTable, List<ExpenseTag>>
      _expenseTagsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
          db.expenseTags,
          aliasName:
              $_aliasNameGenerator(db.expenses.id, db.expenseTags.expenseId));

  $$ExpenseTagsTableProcessedTableManager get expenseTagsRefs {
    final manager = $$ExpenseTagsTableTableManager($_db, $_db.expenseTags)
        .filter((f) => f.expenseId.id($_item.id));

    final cache = $_typedResult.readTableOrNull(_expenseTagsRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }

  static MultiTypedResultKey<$InstallmentsTable, List<Installment>>
      _installmentsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
          db.installments,
          aliasName:
              $_aliasNameGenerator(db.expenses.id, db.installments.expenseId));

  $$InstallmentsTableProcessedTableManager get installmentsRefs {
    final manager = $$InstallmentsTableTableManager($_db, $_db.installments)
        .filter((f) => f.expenseId.id($_item.id));

    final cache = $_typedResult.readTableOrNull(_installmentsRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }
}

class $$ExpensesTableFilterComposer
    extends Composer<_$AppDatabase, $ExpensesTable> {
  $$ExpensesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get amount => $composableBuilder(
      column: $table.amount, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get merchant => $composableBuilder(
      column: $table.merchant, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get notes => $composableBuilder(
      column: $table.notes, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get receiptImagePath => $composableBuilder(
      column: $table.receiptImagePath,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get expenseDate => $composableBuilder(
      column: $table.expenseDate, builder: (column) => ColumnFilters(column));

  ColumnWithTypeConverterFilters<ExpenseType, ExpenseType, String>
      get expenseType => $composableBuilder(
          column: $table.expenseType,
          builder: (column) => ColumnWithTypeConverterFilters(column));

  ColumnFilters<String> get savingsTargetAccountId => $composableBuilder(
      column: $table.savingsTargetAccountId,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<bool> get excludeFromBudget => $composableBuilder(
      column: $table.excludeFromBudget,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get updatedAt => $composableBuilder(
      column: $table.updatedAt, builder: (column) => ColumnFilters(column));

  $$SpendingCategoriesTableFilterComposer get categoryId {
    final $$SpendingCategoriesTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.categoryId,
        referencedTable: $db.spendingCategories,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$SpendingCategoriesTableFilterComposer(
              $db: $db,
              $table: $db.spendingCategories,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $$BankAccountsTableFilterComposer get accountId {
    final $$BankAccountsTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.accountId,
        referencedTable: $db.bankAccounts,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$BankAccountsTableFilterComposer(
              $db: $db,
              $table: $db.bankAccounts,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $$FundingPeriodsTableFilterComposer get fundingPeriodId {
    final $$FundingPeriodsTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.fundingPeriodId,
        referencedTable: $db.fundingPeriods,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$FundingPeriodsTableFilterComposer(
              $db: $db,
              $table: $db.fundingPeriods,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $$FundingSourceTypesTableFilterComposer get fundingSourceTypeId {
    final $$FundingSourceTypesTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.fundingSourceTypeId,
        referencedTable: $db.fundingSourceTypes,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$FundingSourceTypesTableFilterComposer(
              $db: $db,
              $table: $db.fundingSourceTypes,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  Expression<bool> expenseTagsRefs(
      Expression<bool> Function($$ExpenseTagsTableFilterComposer f) f) {
    final $$ExpenseTagsTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.expenseTags,
        getReferencedColumn: (t) => t.expenseId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$ExpenseTagsTableFilterComposer(
              $db: $db,
              $table: $db.expenseTags,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }

  Expression<bool> installmentsRefs(
      Expression<bool> Function($$InstallmentsTableFilterComposer f) f) {
    final $$InstallmentsTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.installments,
        getReferencedColumn: (t) => t.expenseId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$InstallmentsTableFilterComposer(
              $db: $db,
              $table: $db.installments,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }
}

class $$ExpensesTableOrderingComposer
    extends Composer<_$AppDatabase, $ExpensesTable> {
  $$ExpensesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get amount => $composableBuilder(
      column: $table.amount, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get merchant => $composableBuilder(
      column: $table.merchant, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get notes => $composableBuilder(
      column: $table.notes, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get receiptImagePath => $composableBuilder(
      column: $table.receiptImagePath,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get expenseDate => $composableBuilder(
      column: $table.expenseDate, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get expenseType => $composableBuilder(
      column: $table.expenseType, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get savingsTargetAccountId => $composableBuilder(
      column: $table.savingsTargetAccountId,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<bool> get excludeFromBudget => $composableBuilder(
      column: $table.excludeFromBudget,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get updatedAt => $composableBuilder(
      column: $table.updatedAt, builder: (column) => ColumnOrderings(column));

  $$SpendingCategoriesTableOrderingComposer get categoryId {
    final $$SpendingCategoriesTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.categoryId,
        referencedTable: $db.spendingCategories,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$SpendingCategoriesTableOrderingComposer(
              $db: $db,
              $table: $db.spendingCategories,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $$BankAccountsTableOrderingComposer get accountId {
    final $$BankAccountsTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.accountId,
        referencedTable: $db.bankAccounts,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$BankAccountsTableOrderingComposer(
              $db: $db,
              $table: $db.bankAccounts,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $$FundingPeriodsTableOrderingComposer get fundingPeriodId {
    final $$FundingPeriodsTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.fundingPeriodId,
        referencedTable: $db.fundingPeriods,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$FundingPeriodsTableOrderingComposer(
              $db: $db,
              $table: $db.fundingPeriods,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $$FundingSourceTypesTableOrderingComposer get fundingSourceTypeId {
    final $$FundingSourceTypesTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.fundingSourceTypeId,
        referencedTable: $db.fundingSourceTypes,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$FundingSourceTypesTableOrderingComposer(
              $db: $db,
              $table: $db.fundingSourceTypes,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$ExpensesTableAnnotationComposer
    extends Composer<_$AppDatabase, $ExpensesTable> {
  $$ExpensesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<double> get amount =>
      $composableBuilder(column: $table.amount, builder: (column) => column);

  GeneratedColumn<String> get merchant =>
      $composableBuilder(column: $table.merchant, builder: (column) => column);

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);

  GeneratedColumn<String> get receiptImagePath => $composableBuilder(
      column: $table.receiptImagePath, builder: (column) => column);

  GeneratedColumn<String> get expenseDate => $composableBuilder(
      column: $table.expenseDate, builder: (column) => column);

  GeneratedColumnWithTypeConverter<ExpenseType, String> get expenseType =>
      $composableBuilder(
          column: $table.expenseType, builder: (column) => column);

  GeneratedColumn<String> get savingsTargetAccountId => $composableBuilder(
      column: $table.savingsTargetAccountId, builder: (column) => column);

  GeneratedColumn<bool> get excludeFromBudget => $composableBuilder(
      column: $table.excludeFromBudget, builder: (column) => column);

  GeneratedColumn<String> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<String> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  $$SpendingCategoriesTableAnnotationComposer get categoryId {
    final $$SpendingCategoriesTableAnnotationComposer composer =
        $composerBuilder(
            composer: this,
            getCurrentColumn: (t) => t.categoryId,
            referencedTable: $db.spendingCategories,
            getReferencedColumn: (t) => t.id,
            builder: (joinBuilder,
                    {$addJoinBuilderToRootComposer,
                    $removeJoinBuilderFromRootComposer}) =>
                $$SpendingCategoriesTableAnnotationComposer(
                  $db: $db,
                  $table: $db.spendingCategories,
                  $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                  joinBuilder: joinBuilder,
                  $removeJoinBuilderFromRootComposer:
                      $removeJoinBuilderFromRootComposer,
                ));
    return composer;
  }

  $$BankAccountsTableAnnotationComposer get accountId {
    final $$BankAccountsTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.accountId,
        referencedTable: $db.bankAccounts,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$BankAccountsTableAnnotationComposer(
              $db: $db,
              $table: $db.bankAccounts,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $$FundingPeriodsTableAnnotationComposer get fundingPeriodId {
    final $$FundingPeriodsTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.fundingPeriodId,
        referencedTable: $db.fundingPeriods,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$FundingPeriodsTableAnnotationComposer(
              $db: $db,
              $table: $db.fundingPeriods,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $$FundingSourceTypesTableAnnotationComposer get fundingSourceTypeId {
    final $$FundingSourceTypesTableAnnotationComposer composer =
        $composerBuilder(
            composer: this,
            getCurrentColumn: (t) => t.fundingSourceTypeId,
            referencedTable: $db.fundingSourceTypes,
            getReferencedColumn: (t) => t.id,
            builder: (joinBuilder,
                    {$addJoinBuilderToRootComposer,
                    $removeJoinBuilderFromRootComposer}) =>
                $$FundingSourceTypesTableAnnotationComposer(
                  $db: $db,
                  $table: $db.fundingSourceTypes,
                  $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                  joinBuilder: joinBuilder,
                  $removeJoinBuilderFromRootComposer:
                      $removeJoinBuilderFromRootComposer,
                ));
    return composer;
  }

  Expression<T> expenseTagsRefs<T extends Object>(
      Expression<T> Function($$ExpenseTagsTableAnnotationComposer a) f) {
    final $$ExpenseTagsTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.expenseTags,
        getReferencedColumn: (t) => t.expenseId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$ExpenseTagsTableAnnotationComposer(
              $db: $db,
              $table: $db.expenseTags,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }

  Expression<T> installmentsRefs<T extends Object>(
      Expression<T> Function($$InstallmentsTableAnnotationComposer a) f) {
    final $$InstallmentsTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.installments,
        getReferencedColumn: (t) => t.expenseId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$InstallmentsTableAnnotationComposer(
              $db: $db,
              $table: $db.installments,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }
}

class $$ExpensesTableTableManager extends RootTableManager<
    _$AppDatabase,
    $ExpensesTable,
    Expense,
    $$ExpensesTableFilterComposer,
    $$ExpensesTableOrderingComposer,
    $$ExpensesTableAnnotationComposer,
    $$ExpensesTableCreateCompanionBuilder,
    $$ExpensesTableUpdateCompanionBuilder,
    (Expense, $$ExpensesTableReferences),
    Expense,
    PrefetchHooks Function(
        {bool categoryId,
        bool accountId,
        bool fundingPeriodId,
        bool fundingSourceTypeId,
        bool expenseTagsRefs,
        bool installmentsRefs})> {
  $$ExpensesTableTableManager(_$AppDatabase db, $ExpensesTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ExpensesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ExpensesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ExpensesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<double> amount = const Value.absent(),
            Value<String> categoryId = const Value.absent(),
            Value<String> accountId = const Value.absent(),
            Value<String?> fundingPeriodId = const Value.absent(),
            Value<String?> fundingSourceTypeId = const Value.absent(),
            Value<String?> merchant = const Value.absent(),
            Value<String?> notes = const Value.absent(),
            Value<String?> receiptImagePath = const Value.absent(),
            Value<String> expenseDate = const Value.absent(),
            Value<ExpenseType> expenseType = const Value.absent(),
            Value<String?> savingsTargetAccountId = const Value.absent(),
            Value<bool> excludeFromBudget = const Value.absent(),
            Value<String> createdAt = const Value.absent(),
            Value<String> updatedAt = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              ExpensesCompanion(
            id: id,
            amount: amount,
            categoryId: categoryId,
            accountId: accountId,
            fundingPeriodId: fundingPeriodId,
            fundingSourceTypeId: fundingSourceTypeId,
            merchant: merchant,
            notes: notes,
            receiptImagePath: receiptImagePath,
            expenseDate: expenseDate,
            expenseType: expenseType,
            savingsTargetAccountId: savingsTargetAccountId,
            excludeFromBudget: excludeFromBudget,
            createdAt: createdAt,
            updatedAt: updatedAt,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String id,
            required double amount,
            required String categoryId,
            required String accountId,
            Value<String?> fundingPeriodId = const Value.absent(),
            Value<String?> fundingSourceTypeId = const Value.absent(),
            Value<String?> merchant = const Value.absent(),
            Value<String?> notes = const Value.absent(),
            Value<String?> receiptImagePath = const Value.absent(),
            required String expenseDate,
            Value<ExpenseType> expenseType = const Value.absent(),
            Value<String?> savingsTargetAccountId = const Value.absent(),
            Value<bool> excludeFromBudget = const Value.absent(),
            required String createdAt,
            required String updatedAt,
            Value<int> rowid = const Value.absent(),
          }) =>
              ExpensesCompanion.insert(
            id: id,
            amount: amount,
            categoryId: categoryId,
            accountId: accountId,
            fundingPeriodId: fundingPeriodId,
            fundingSourceTypeId: fundingSourceTypeId,
            merchant: merchant,
            notes: notes,
            receiptImagePath: receiptImagePath,
            expenseDate: expenseDate,
            expenseType: expenseType,
            savingsTargetAccountId: savingsTargetAccountId,
            excludeFromBudget: excludeFromBudget,
            createdAt: createdAt,
            updatedAt: updatedAt,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) =>
                  (e.readTable(table), $$ExpensesTableReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: (
              {categoryId = false,
              accountId = false,
              fundingPeriodId = false,
              fundingSourceTypeId = false,
              expenseTagsRefs = false,
              installmentsRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [
                if (expenseTagsRefs) db.expenseTags,
                if (installmentsRefs) db.installments
              ],
              addJoins: <
                  T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic>>(state) {
                if (categoryId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.categoryId,
                    referencedTable:
                        $$ExpensesTableReferences._categoryIdTable(db),
                    referencedColumn:
                        $$ExpensesTableReferences._categoryIdTable(db).id,
                  ) as T;
                }
                if (accountId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.accountId,
                    referencedTable:
                        $$ExpensesTableReferences._accountIdTable(db),
                    referencedColumn:
                        $$ExpensesTableReferences._accountIdTable(db).id,
                  ) as T;
                }
                if (fundingPeriodId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.fundingPeriodId,
                    referencedTable:
                        $$ExpensesTableReferences._fundingPeriodIdTable(db),
                    referencedColumn:
                        $$ExpensesTableReferences._fundingPeriodIdTable(db).id,
                  ) as T;
                }
                if (fundingSourceTypeId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.fundingSourceTypeId,
                    referencedTable:
                        $$ExpensesTableReferences._fundingSourceTypeIdTable(db),
                    referencedColumn: $$ExpensesTableReferences
                        ._fundingSourceTypeIdTable(db)
                        .id,
                  ) as T;
                }

                return state;
              },
              getPrefetchedDataCallback: (items) async {
                return [
                  if (expenseTagsRefs)
                    await $_getPrefetchedData(
                        currentTable: table,
                        referencedTable:
                            $$ExpensesTableReferences._expenseTagsRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$ExpensesTableReferences(db, table, p0)
                                .expenseTagsRefs,
                        referencedItemsForCurrentItem:
                            (item, referencedItems) => referencedItems
                                .where((e) => e.expenseId == item.id),
                        typedResults: items),
                  if (installmentsRefs)
                    await $_getPrefetchedData(
                        currentTable: table,
                        referencedTable: $$ExpensesTableReferences
                            ._installmentsRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$ExpensesTableReferences(db, table, p0)
                                .installmentsRefs,
                        referencedItemsForCurrentItem:
                            (item, referencedItems) => referencedItems
                                .where((e) => e.expenseId == item.id),
                        typedResults: items)
                ];
              },
            );
          },
        ));
}

typedef $$ExpensesTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $ExpensesTable,
    Expense,
    $$ExpensesTableFilterComposer,
    $$ExpensesTableOrderingComposer,
    $$ExpensesTableAnnotationComposer,
    $$ExpensesTableCreateCompanionBuilder,
    $$ExpensesTableUpdateCompanionBuilder,
    (Expense, $$ExpensesTableReferences),
    Expense,
    PrefetchHooks Function(
        {bool categoryId,
        bool accountId,
        bool fundingPeriodId,
        bool fundingSourceTypeId,
        bool expenseTagsRefs,
        bool installmentsRefs})>;
typedef $$ExpenseTagsTableCreateCompanionBuilder = ExpenseTagsCompanion
    Function({
  required String expenseId,
  required String tagId,
  Value<int> rowid,
});
typedef $$ExpenseTagsTableUpdateCompanionBuilder = ExpenseTagsCompanion
    Function({
  Value<String> expenseId,
  Value<String> tagId,
  Value<int> rowid,
});

final class $$ExpenseTagsTableReferences
    extends BaseReferences<_$AppDatabase, $ExpenseTagsTable, ExpenseTag> {
  $$ExpenseTagsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $ExpensesTable _expenseIdTable(_$AppDatabase db) =>
      db.expenses.createAlias(
          $_aliasNameGenerator(db.expenseTags.expenseId, db.expenses.id));

  $$ExpensesTableProcessedTableManager? get expenseId {
    if ($_item.expenseId == null) return null;
    final manager = $$ExpensesTableTableManager($_db, $_db.expenses)
        .filter((f) => f.id($_item.expenseId!));
    final item = $_typedResult.readTableOrNull(_expenseIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }

  static $SpendingTagsTable _tagIdTable(_$AppDatabase db) =>
      db.spendingTags.createAlias(
          $_aliasNameGenerator(db.expenseTags.tagId, db.spendingTags.id));

  $$SpendingTagsTableProcessedTableManager? get tagId {
    if ($_item.tagId == null) return null;
    final manager = $$SpendingTagsTableTableManager($_db, $_db.spendingTags)
        .filter((f) => f.id($_item.tagId!));
    final item = $_typedResult.readTableOrNull(_tagIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }
}

class $$ExpenseTagsTableFilterComposer
    extends Composer<_$AppDatabase, $ExpenseTagsTable> {
  $$ExpenseTagsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  $$ExpensesTableFilterComposer get expenseId {
    final $$ExpensesTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.expenseId,
        referencedTable: $db.expenses,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$ExpensesTableFilterComposer(
              $db: $db,
              $table: $db.expenses,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $$SpendingTagsTableFilterComposer get tagId {
    final $$SpendingTagsTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.tagId,
        referencedTable: $db.spendingTags,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$SpendingTagsTableFilterComposer(
              $db: $db,
              $table: $db.spendingTags,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$ExpenseTagsTableOrderingComposer
    extends Composer<_$AppDatabase, $ExpenseTagsTable> {
  $$ExpenseTagsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  $$ExpensesTableOrderingComposer get expenseId {
    final $$ExpensesTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.expenseId,
        referencedTable: $db.expenses,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$ExpensesTableOrderingComposer(
              $db: $db,
              $table: $db.expenses,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $$SpendingTagsTableOrderingComposer get tagId {
    final $$SpendingTagsTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.tagId,
        referencedTable: $db.spendingTags,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$SpendingTagsTableOrderingComposer(
              $db: $db,
              $table: $db.spendingTags,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$ExpenseTagsTableAnnotationComposer
    extends Composer<_$AppDatabase, $ExpenseTagsTable> {
  $$ExpenseTagsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  $$ExpensesTableAnnotationComposer get expenseId {
    final $$ExpensesTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.expenseId,
        referencedTable: $db.expenses,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$ExpensesTableAnnotationComposer(
              $db: $db,
              $table: $db.expenses,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $$SpendingTagsTableAnnotationComposer get tagId {
    final $$SpendingTagsTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.tagId,
        referencedTable: $db.spendingTags,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$SpendingTagsTableAnnotationComposer(
              $db: $db,
              $table: $db.spendingTags,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$ExpenseTagsTableTableManager extends RootTableManager<
    _$AppDatabase,
    $ExpenseTagsTable,
    ExpenseTag,
    $$ExpenseTagsTableFilterComposer,
    $$ExpenseTagsTableOrderingComposer,
    $$ExpenseTagsTableAnnotationComposer,
    $$ExpenseTagsTableCreateCompanionBuilder,
    $$ExpenseTagsTableUpdateCompanionBuilder,
    (ExpenseTag, $$ExpenseTagsTableReferences),
    ExpenseTag,
    PrefetchHooks Function({bool expenseId, bool tagId})> {
  $$ExpenseTagsTableTableManager(_$AppDatabase db, $ExpenseTagsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ExpenseTagsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ExpenseTagsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ExpenseTagsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> expenseId = const Value.absent(),
            Value<String> tagId = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              ExpenseTagsCompanion(
            expenseId: expenseId,
            tagId: tagId,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String expenseId,
            required String tagId,
            Value<int> rowid = const Value.absent(),
          }) =>
              ExpenseTagsCompanion.insert(
            expenseId: expenseId,
            tagId: tagId,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable(table),
                    $$ExpenseTagsTableReferences(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: ({expenseId = false, tagId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins: <
                  T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic>>(state) {
                if (expenseId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.expenseId,
                    referencedTable:
                        $$ExpenseTagsTableReferences._expenseIdTable(db),
                    referencedColumn:
                        $$ExpenseTagsTableReferences._expenseIdTable(db).id,
                  ) as T;
                }
                if (tagId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.tagId,
                    referencedTable:
                        $$ExpenseTagsTableReferences._tagIdTable(db),
                    referencedColumn:
                        $$ExpenseTagsTableReferences._tagIdTable(db).id,
                  ) as T;
                }

                return state;
              },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ));
}

typedef $$ExpenseTagsTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $ExpenseTagsTable,
    ExpenseTag,
    $$ExpenseTagsTableFilterComposer,
    $$ExpenseTagsTableOrderingComposer,
    $$ExpenseTagsTableAnnotationComposer,
    $$ExpenseTagsTableCreateCompanionBuilder,
    $$ExpenseTagsTableUpdateCompanionBuilder,
    (ExpenseTag, $$ExpenseTagsTableReferences),
    ExpenseTag,
    PrefetchHooks Function({bool expenseId, bool tagId})>;
typedef $$InstallmentsTableCreateCompanionBuilder = InstallmentsCompanion
    Function({
  required String id,
  required String expenseId,
  required String productName,
  required double totalPrice,
  Value<double> downpayment,
  required double remainingBalance,
  required double monthlyPayment,
  required String startDate,
  required String endDate,
  Value<int> paymentsMade,
  required int totalPayments,
  Value<bool> isCompleted,
  required String createdAt,
  Value<int> rowid,
});
typedef $$InstallmentsTableUpdateCompanionBuilder = InstallmentsCompanion
    Function({
  Value<String> id,
  Value<String> expenseId,
  Value<String> productName,
  Value<double> totalPrice,
  Value<double> downpayment,
  Value<double> remainingBalance,
  Value<double> monthlyPayment,
  Value<String> startDate,
  Value<String> endDate,
  Value<int> paymentsMade,
  Value<int> totalPayments,
  Value<bool> isCompleted,
  Value<String> createdAt,
  Value<int> rowid,
});

final class $$InstallmentsTableReferences
    extends BaseReferences<_$AppDatabase, $InstallmentsTable, Installment> {
  $$InstallmentsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $ExpensesTable _expenseIdTable(_$AppDatabase db) =>
      db.expenses.createAlias(
          $_aliasNameGenerator(db.installments.expenseId, db.expenses.id));

  $$ExpensesTableProcessedTableManager? get expenseId {
    if ($_item.expenseId == null) return null;
    final manager = $$ExpensesTableTableManager($_db, $_db.expenses)
        .filter((f) => f.id($_item.expenseId!));
    final item = $_typedResult.readTableOrNull(_expenseIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }
}

class $$InstallmentsTableFilterComposer
    extends Composer<_$AppDatabase, $InstallmentsTable> {
  $$InstallmentsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get productName => $composableBuilder(
      column: $table.productName, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get totalPrice => $composableBuilder(
      column: $table.totalPrice, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get downpayment => $composableBuilder(
      column: $table.downpayment, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get remainingBalance => $composableBuilder(
      column: $table.remainingBalance,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get monthlyPayment => $composableBuilder(
      column: $table.monthlyPayment,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get startDate => $composableBuilder(
      column: $table.startDate, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get endDate => $composableBuilder(
      column: $table.endDate, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get paymentsMade => $composableBuilder(
      column: $table.paymentsMade, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get totalPayments => $composableBuilder(
      column: $table.totalPayments, builder: (column) => ColumnFilters(column));

  ColumnFilters<bool> get isCompleted => $composableBuilder(
      column: $table.isCompleted, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnFilters(column));

  $$ExpensesTableFilterComposer get expenseId {
    final $$ExpensesTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.expenseId,
        referencedTable: $db.expenses,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$ExpensesTableFilterComposer(
              $db: $db,
              $table: $db.expenses,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$InstallmentsTableOrderingComposer
    extends Composer<_$AppDatabase, $InstallmentsTable> {
  $$InstallmentsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get productName => $composableBuilder(
      column: $table.productName, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get totalPrice => $composableBuilder(
      column: $table.totalPrice, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get downpayment => $composableBuilder(
      column: $table.downpayment, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get remainingBalance => $composableBuilder(
      column: $table.remainingBalance,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get monthlyPayment => $composableBuilder(
      column: $table.monthlyPayment,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get startDate => $composableBuilder(
      column: $table.startDate, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get endDate => $composableBuilder(
      column: $table.endDate, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get paymentsMade => $composableBuilder(
      column: $table.paymentsMade,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get totalPayments => $composableBuilder(
      column: $table.totalPayments,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<bool> get isCompleted => $composableBuilder(
      column: $table.isCompleted, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnOrderings(column));

  $$ExpensesTableOrderingComposer get expenseId {
    final $$ExpensesTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.expenseId,
        referencedTable: $db.expenses,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$ExpensesTableOrderingComposer(
              $db: $db,
              $table: $db.expenses,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$InstallmentsTableAnnotationComposer
    extends Composer<_$AppDatabase, $InstallmentsTable> {
  $$InstallmentsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get productName => $composableBuilder(
      column: $table.productName, builder: (column) => column);

  GeneratedColumn<double> get totalPrice => $composableBuilder(
      column: $table.totalPrice, builder: (column) => column);

  GeneratedColumn<double> get downpayment => $composableBuilder(
      column: $table.downpayment, builder: (column) => column);

  GeneratedColumn<double> get remainingBalance => $composableBuilder(
      column: $table.remainingBalance, builder: (column) => column);

  GeneratedColumn<double> get monthlyPayment => $composableBuilder(
      column: $table.monthlyPayment, builder: (column) => column);

  GeneratedColumn<String> get startDate =>
      $composableBuilder(column: $table.startDate, builder: (column) => column);

  GeneratedColumn<String> get endDate =>
      $composableBuilder(column: $table.endDate, builder: (column) => column);

  GeneratedColumn<int> get paymentsMade => $composableBuilder(
      column: $table.paymentsMade, builder: (column) => column);

  GeneratedColumn<int> get totalPayments => $composableBuilder(
      column: $table.totalPayments, builder: (column) => column);

  GeneratedColumn<bool> get isCompleted => $composableBuilder(
      column: $table.isCompleted, builder: (column) => column);

  GeneratedColumn<String> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  $$ExpensesTableAnnotationComposer get expenseId {
    final $$ExpensesTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.expenseId,
        referencedTable: $db.expenses,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$ExpensesTableAnnotationComposer(
              $db: $db,
              $table: $db.expenses,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$InstallmentsTableTableManager extends RootTableManager<
    _$AppDatabase,
    $InstallmentsTable,
    Installment,
    $$InstallmentsTableFilterComposer,
    $$InstallmentsTableOrderingComposer,
    $$InstallmentsTableAnnotationComposer,
    $$InstallmentsTableCreateCompanionBuilder,
    $$InstallmentsTableUpdateCompanionBuilder,
    (Installment, $$InstallmentsTableReferences),
    Installment,
    PrefetchHooks Function({bool expenseId})> {
  $$InstallmentsTableTableManager(_$AppDatabase db, $InstallmentsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$InstallmentsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$InstallmentsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$InstallmentsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<String> expenseId = const Value.absent(),
            Value<String> productName = const Value.absent(),
            Value<double> totalPrice = const Value.absent(),
            Value<double> downpayment = const Value.absent(),
            Value<double> remainingBalance = const Value.absent(),
            Value<double> monthlyPayment = const Value.absent(),
            Value<String> startDate = const Value.absent(),
            Value<String> endDate = const Value.absent(),
            Value<int> paymentsMade = const Value.absent(),
            Value<int> totalPayments = const Value.absent(),
            Value<bool> isCompleted = const Value.absent(),
            Value<String> createdAt = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              InstallmentsCompanion(
            id: id,
            expenseId: expenseId,
            productName: productName,
            totalPrice: totalPrice,
            downpayment: downpayment,
            remainingBalance: remainingBalance,
            monthlyPayment: monthlyPayment,
            startDate: startDate,
            endDate: endDate,
            paymentsMade: paymentsMade,
            totalPayments: totalPayments,
            isCompleted: isCompleted,
            createdAt: createdAt,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String id,
            required String expenseId,
            required String productName,
            required double totalPrice,
            Value<double> downpayment = const Value.absent(),
            required double remainingBalance,
            required double monthlyPayment,
            required String startDate,
            required String endDate,
            Value<int> paymentsMade = const Value.absent(),
            required int totalPayments,
            Value<bool> isCompleted = const Value.absent(),
            required String createdAt,
            Value<int> rowid = const Value.absent(),
          }) =>
              InstallmentsCompanion.insert(
            id: id,
            expenseId: expenseId,
            productName: productName,
            totalPrice: totalPrice,
            downpayment: downpayment,
            remainingBalance: remainingBalance,
            monthlyPayment: monthlyPayment,
            startDate: startDate,
            endDate: endDate,
            paymentsMade: paymentsMade,
            totalPayments: totalPayments,
            isCompleted: isCompleted,
            createdAt: createdAt,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable(table),
                    $$InstallmentsTableReferences(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: ({expenseId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins: <
                  T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic>>(state) {
                if (expenseId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.expenseId,
                    referencedTable:
                        $$InstallmentsTableReferences._expenseIdTable(db),
                    referencedColumn:
                        $$InstallmentsTableReferences._expenseIdTable(db).id,
                  ) as T;
                }

                return state;
              },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ));
}

typedef $$InstallmentsTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $InstallmentsTable,
    Installment,
    $$InstallmentsTableFilterComposer,
    $$InstallmentsTableOrderingComposer,
    $$InstallmentsTableAnnotationComposer,
    $$InstallmentsTableCreateCompanionBuilder,
    $$InstallmentsTableUpdateCompanionBuilder,
    (Installment, $$InstallmentsTableReferences),
    Installment,
    PrefetchHooks Function({bool expenseId})>;
typedef $$UserSettingsTableCreateCompanionBuilder = UserSettingsCompanion
    Function({
  required String key,
  required String value,
  Value<int> rowid,
});
typedef $$UserSettingsTableUpdateCompanionBuilder = UserSettingsCompanion
    Function({
  Value<String> key,
  Value<String> value,
  Value<int> rowid,
});

class $$UserSettingsTableFilterComposer
    extends Composer<_$AppDatabase, $UserSettingsTable> {
  $$UserSettingsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get key => $composableBuilder(
      column: $table.key, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get value => $composableBuilder(
      column: $table.value, builder: (column) => ColumnFilters(column));
}

class $$UserSettingsTableOrderingComposer
    extends Composer<_$AppDatabase, $UserSettingsTable> {
  $$UserSettingsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get key => $composableBuilder(
      column: $table.key, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get value => $composableBuilder(
      column: $table.value, builder: (column) => ColumnOrderings(column));
}

class $$UserSettingsTableAnnotationComposer
    extends Composer<_$AppDatabase, $UserSettingsTable> {
  $$UserSettingsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get key =>
      $composableBuilder(column: $table.key, builder: (column) => column);

  GeneratedColumn<String> get value =>
      $composableBuilder(column: $table.value, builder: (column) => column);
}

class $$UserSettingsTableTableManager extends RootTableManager<
    _$AppDatabase,
    $UserSettingsTable,
    UserSetting,
    $$UserSettingsTableFilterComposer,
    $$UserSettingsTableOrderingComposer,
    $$UserSettingsTableAnnotationComposer,
    $$UserSettingsTableCreateCompanionBuilder,
    $$UserSettingsTableUpdateCompanionBuilder,
    (
      UserSetting,
      BaseReferences<_$AppDatabase, $UserSettingsTable, UserSetting>
    ),
    UserSetting,
    PrefetchHooks Function()> {
  $$UserSettingsTableTableManager(_$AppDatabase db, $UserSettingsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$UserSettingsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$UserSettingsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$UserSettingsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> key = const Value.absent(),
            Value<String> value = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              UserSettingsCompanion(
            key: key,
            value: value,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String key,
            required String value,
            Value<int> rowid = const Value.absent(),
          }) =>
              UserSettingsCompanion.insert(
            key: key,
            value: value,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$UserSettingsTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $UserSettingsTable,
    UserSetting,
    $$UserSettingsTableFilterComposer,
    $$UserSettingsTableOrderingComposer,
    $$UserSettingsTableAnnotationComposer,
    $$UserSettingsTableCreateCompanionBuilder,
    $$UserSettingsTableUpdateCompanionBuilder,
    (
      UserSetting,
      BaseReferences<_$AppDatabase, $UserSettingsTable, UserSetting>
    ),
    UserSetting,
    PrefetchHooks Function()>;
typedef $$TransfersTableCreateCompanionBuilder = TransfersCompanion Function({
  required String id,
  required String transferType,
  required String fromId,
  required String toId,
  required String fromName,
  required String toName,
  required double amount,
  Value<String?> notes,
  required String transferDate,
  required String createdAt,
  Value<int> rowid,
});
typedef $$TransfersTableUpdateCompanionBuilder = TransfersCompanion Function({
  Value<String> id,
  Value<String> transferType,
  Value<String> fromId,
  Value<String> toId,
  Value<String> fromName,
  Value<String> toName,
  Value<double> amount,
  Value<String?> notes,
  Value<String> transferDate,
  Value<String> createdAt,
  Value<int> rowid,
});

class $$TransfersTableFilterComposer
    extends Composer<_$AppDatabase, $TransfersTable> {
  $$TransfersTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get transferType => $composableBuilder(
      column: $table.transferType, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get fromId => $composableBuilder(
      column: $table.fromId, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get toId => $composableBuilder(
      column: $table.toId, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get fromName => $composableBuilder(
      column: $table.fromName, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get toName => $composableBuilder(
      column: $table.toName, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get amount => $composableBuilder(
      column: $table.amount, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get notes => $composableBuilder(
      column: $table.notes, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get transferDate => $composableBuilder(
      column: $table.transferDate, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnFilters(column));
}

class $$TransfersTableOrderingComposer
    extends Composer<_$AppDatabase, $TransfersTable> {
  $$TransfersTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get transferType => $composableBuilder(
      column: $table.transferType,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get fromId => $composableBuilder(
      column: $table.fromId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get toId => $composableBuilder(
      column: $table.toId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get fromName => $composableBuilder(
      column: $table.fromName, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get toName => $composableBuilder(
      column: $table.toName, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get amount => $composableBuilder(
      column: $table.amount, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get notes => $composableBuilder(
      column: $table.notes, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get transferDate => $composableBuilder(
      column: $table.transferDate,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnOrderings(column));
}

class $$TransfersTableAnnotationComposer
    extends Composer<_$AppDatabase, $TransfersTable> {
  $$TransfersTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get transferType => $composableBuilder(
      column: $table.transferType, builder: (column) => column);

  GeneratedColumn<String> get fromId =>
      $composableBuilder(column: $table.fromId, builder: (column) => column);

  GeneratedColumn<String> get toId =>
      $composableBuilder(column: $table.toId, builder: (column) => column);

  GeneratedColumn<String> get fromName =>
      $composableBuilder(column: $table.fromName, builder: (column) => column);

  GeneratedColumn<String> get toName =>
      $composableBuilder(column: $table.toName, builder: (column) => column);

  GeneratedColumn<double> get amount =>
      $composableBuilder(column: $table.amount, builder: (column) => column);

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);

  GeneratedColumn<String> get transferDate => $composableBuilder(
      column: $table.transferDate, builder: (column) => column);

  GeneratedColumn<String> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);
}

class $$TransfersTableTableManager extends RootTableManager<
    _$AppDatabase,
    $TransfersTable,
    Transfer,
    $$TransfersTableFilterComposer,
    $$TransfersTableOrderingComposer,
    $$TransfersTableAnnotationComposer,
    $$TransfersTableCreateCompanionBuilder,
    $$TransfersTableUpdateCompanionBuilder,
    (Transfer, BaseReferences<_$AppDatabase, $TransfersTable, Transfer>),
    Transfer,
    PrefetchHooks Function()> {
  $$TransfersTableTableManager(_$AppDatabase db, $TransfersTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$TransfersTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$TransfersTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$TransfersTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<String> transferType = const Value.absent(),
            Value<String> fromId = const Value.absent(),
            Value<String> toId = const Value.absent(),
            Value<String> fromName = const Value.absent(),
            Value<String> toName = const Value.absent(),
            Value<double> amount = const Value.absent(),
            Value<String?> notes = const Value.absent(),
            Value<String> transferDate = const Value.absent(),
            Value<String> createdAt = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              TransfersCompanion(
            id: id,
            transferType: transferType,
            fromId: fromId,
            toId: toId,
            fromName: fromName,
            toName: toName,
            amount: amount,
            notes: notes,
            transferDate: transferDate,
            createdAt: createdAt,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String id,
            required String transferType,
            required String fromId,
            required String toId,
            required String fromName,
            required String toName,
            required double amount,
            Value<String?> notes = const Value.absent(),
            required String transferDate,
            required String createdAt,
            Value<int> rowid = const Value.absent(),
          }) =>
              TransfersCompanion.insert(
            id: id,
            transferType: transferType,
            fromId: fromId,
            toId: toId,
            fromName: fromName,
            toName: toName,
            amount: amount,
            notes: notes,
            transferDate: transferDate,
            createdAt: createdAt,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$TransfersTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $TransfersTable,
    Transfer,
    $$TransfersTableFilterComposer,
    $$TransfersTableOrderingComposer,
    $$TransfersTableAnnotationComposer,
    $$TransfersTableCreateCompanionBuilder,
    $$TransfersTableUpdateCompanionBuilder,
    (Transfer, BaseReferences<_$AppDatabase, $TransfersTable, Transfer>),
    Transfer,
    PrefetchHooks Function()>;
typedef $$DebtsTableCreateCompanionBuilder = DebtsCompanion Function({
  required String id,
  required String personName,
  required double amount,
  Value<String?> description,
  required bool isOwedByMe,
  Value<bool> isSettled,
  Value<String?> dueDate,
  Value<bool> isFromBankAccount,
  Value<String?> bankAccountId,
  required String createdAt,
  required String updatedAt,
  Value<int> rowid,
});
typedef $$DebtsTableUpdateCompanionBuilder = DebtsCompanion Function({
  Value<String> id,
  Value<String> personName,
  Value<double> amount,
  Value<String?> description,
  Value<bool> isOwedByMe,
  Value<bool> isSettled,
  Value<String?> dueDate,
  Value<bool> isFromBankAccount,
  Value<String?> bankAccountId,
  Value<String> createdAt,
  Value<String> updatedAt,
  Value<int> rowid,
});

class $$DebtsTableFilterComposer extends Composer<_$AppDatabase, $DebtsTable> {
  $$DebtsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get personName => $composableBuilder(
      column: $table.personName, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get amount => $composableBuilder(
      column: $table.amount, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get description => $composableBuilder(
      column: $table.description, builder: (column) => ColumnFilters(column));

  ColumnFilters<bool> get isOwedByMe => $composableBuilder(
      column: $table.isOwedByMe, builder: (column) => ColumnFilters(column));

  ColumnFilters<bool> get isSettled => $composableBuilder(
      column: $table.isSettled, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get dueDate => $composableBuilder(
      column: $table.dueDate, builder: (column) => ColumnFilters(column));

  ColumnFilters<bool> get isFromBankAccount => $composableBuilder(
      column: $table.isFromBankAccount,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get bankAccountId => $composableBuilder(
      column: $table.bankAccountId, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get updatedAt => $composableBuilder(
      column: $table.updatedAt, builder: (column) => ColumnFilters(column));
}

class $$DebtsTableOrderingComposer
    extends Composer<_$AppDatabase, $DebtsTable> {
  $$DebtsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get personName => $composableBuilder(
      column: $table.personName, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get amount => $composableBuilder(
      column: $table.amount, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get description => $composableBuilder(
      column: $table.description, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<bool> get isOwedByMe => $composableBuilder(
      column: $table.isOwedByMe, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<bool> get isSettled => $composableBuilder(
      column: $table.isSettled, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get dueDate => $composableBuilder(
      column: $table.dueDate, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<bool> get isFromBankAccount => $composableBuilder(
      column: $table.isFromBankAccount,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get bankAccountId => $composableBuilder(
      column: $table.bankAccountId,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get updatedAt => $composableBuilder(
      column: $table.updatedAt, builder: (column) => ColumnOrderings(column));
}

class $$DebtsTableAnnotationComposer
    extends Composer<_$AppDatabase, $DebtsTable> {
  $$DebtsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get personName => $composableBuilder(
      column: $table.personName, builder: (column) => column);

  GeneratedColumn<double> get amount =>
      $composableBuilder(column: $table.amount, builder: (column) => column);

  GeneratedColumn<String> get description => $composableBuilder(
      column: $table.description, builder: (column) => column);

  GeneratedColumn<bool> get isOwedByMe => $composableBuilder(
      column: $table.isOwedByMe, builder: (column) => column);

  GeneratedColumn<bool> get isSettled =>
      $composableBuilder(column: $table.isSettled, builder: (column) => column);

  GeneratedColumn<String> get dueDate =>
      $composableBuilder(column: $table.dueDate, builder: (column) => column);

  GeneratedColumn<bool> get isFromBankAccount => $composableBuilder(
      column: $table.isFromBankAccount, builder: (column) => column);

  GeneratedColumn<String> get bankAccountId => $composableBuilder(
      column: $table.bankAccountId, builder: (column) => column);

  GeneratedColumn<String> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<String> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);
}

class $$DebtsTableTableManager extends RootTableManager<
    _$AppDatabase,
    $DebtsTable,
    Debt,
    $$DebtsTableFilterComposer,
    $$DebtsTableOrderingComposer,
    $$DebtsTableAnnotationComposer,
    $$DebtsTableCreateCompanionBuilder,
    $$DebtsTableUpdateCompanionBuilder,
    (Debt, BaseReferences<_$AppDatabase, $DebtsTable, Debt>),
    Debt,
    PrefetchHooks Function()> {
  $$DebtsTableTableManager(_$AppDatabase db, $DebtsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$DebtsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$DebtsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$DebtsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<String> personName = const Value.absent(),
            Value<double> amount = const Value.absent(),
            Value<String?> description = const Value.absent(),
            Value<bool> isOwedByMe = const Value.absent(),
            Value<bool> isSettled = const Value.absent(),
            Value<String?> dueDate = const Value.absent(),
            Value<bool> isFromBankAccount = const Value.absent(),
            Value<String?> bankAccountId = const Value.absent(),
            Value<String> createdAt = const Value.absent(),
            Value<String> updatedAt = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              DebtsCompanion(
            id: id,
            personName: personName,
            amount: amount,
            description: description,
            isOwedByMe: isOwedByMe,
            isSettled: isSettled,
            dueDate: dueDate,
            isFromBankAccount: isFromBankAccount,
            bankAccountId: bankAccountId,
            createdAt: createdAt,
            updatedAt: updatedAt,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String id,
            required String personName,
            required double amount,
            Value<String?> description = const Value.absent(),
            required bool isOwedByMe,
            Value<bool> isSettled = const Value.absent(),
            Value<String?> dueDate = const Value.absent(),
            Value<bool> isFromBankAccount = const Value.absent(),
            Value<String?> bankAccountId = const Value.absent(),
            required String createdAt,
            required String updatedAt,
            Value<int> rowid = const Value.absent(),
          }) =>
              DebtsCompanion.insert(
            id: id,
            personName: personName,
            amount: amount,
            description: description,
            isOwedByMe: isOwedByMe,
            isSettled: isSettled,
            dueDate: dueDate,
            isFromBankAccount: isFromBankAccount,
            bankAccountId: bankAccountId,
            createdAt: createdAt,
            updatedAt: updatedAt,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$DebtsTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $DebtsTable,
    Debt,
    $$DebtsTableFilterComposer,
    $$DebtsTableOrderingComposer,
    $$DebtsTableAnnotationComposer,
    $$DebtsTableCreateCompanionBuilder,
    $$DebtsTableUpdateCompanionBuilder,
    (Debt, BaseReferences<_$AppDatabase, $DebtsTable, Debt>),
    Debt,
    PrefetchHooks Function()>;
typedef $$SavingsGoalsTableCreateCompanionBuilder = SavingsGoalsCompanion
    Function({
  required String id,
  required String title,
  required double targetAmount,
  Value<double> currentAmount,
  Value<String?> targetDate,
  Value<bool> isCompleted,
  Value<String?> notes,
  required String createdAt,
  required String updatedAt,
  Value<int> rowid,
});
typedef $$SavingsGoalsTableUpdateCompanionBuilder = SavingsGoalsCompanion
    Function({
  Value<String> id,
  Value<String> title,
  Value<double> targetAmount,
  Value<double> currentAmount,
  Value<String?> targetDate,
  Value<bool> isCompleted,
  Value<String?> notes,
  Value<String> createdAt,
  Value<String> updatedAt,
  Value<int> rowid,
});

class $$SavingsGoalsTableFilterComposer
    extends Composer<_$AppDatabase, $SavingsGoalsTable> {
  $$SavingsGoalsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get title => $composableBuilder(
      column: $table.title, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get targetAmount => $composableBuilder(
      column: $table.targetAmount, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get currentAmount => $composableBuilder(
      column: $table.currentAmount, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get targetDate => $composableBuilder(
      column: $table.targetDate, builder: (column) => ColumnFilters(column));

  ColumnFilters<bool> get isCompleted => $composableBuilder(
      column: $table.isCompleted, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get notes => $composableBuilder(
      column: $table.notes, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get updatedAt => $composableBuilder(
      column: $table.updatedAt, builder: (column) => ColumnFilters(column));
}

class $$SavingsGoalsTableOrderingComposer
    extends Composer<_$AppDatabase, $SavingsGoalsTable> {
  $$SavingsGoalsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get title => $composableBuilder(
      column: $table.title, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get targetAmount => $composableBuilder(
      column: $table.targetAmount,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get currentAmount => $composableBuilder(
      column: $table.currentAmount,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get targetDate => $composableBuilder(
      column: $table.targetDate, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<bool> get isCompleted => $composableBuilder(
      column: $table.isCompleted, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get notes => $composableBuilder(
      column: $table.notes, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get updatedAt => $composableBuilder(
      column: $table.updatedAt, builder: (column) => ColumnOrderings(column));
}

class $$SavingsGoalsTableAnnotationComposer
    extends Composer<_$AppDatabase, $SavingsGoalsTable> {
  $$SavingsGoalsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => column);

  GeneratedColumn<double> get targetAmount => $composableBuilder(
      column: $table.targetAmount, builder: (column) => column);

  GeneratedColumn<double> get currentAmount => $composableBuilder(
      column: $table.currentAmount, builder: (column) => column);

  GeneratedColumn<String> get targetDate => $composableBuilder(
      column: $table.targetDate, builder: (column) => column);

  GeneratedColumn<bool> get isCompleted => $composableBuilder(
      column: $table.isCompleted, builder: (column) => column);

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);

  GeneratedColumn<String> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<String> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);
}

class $$SavingsGoalsTableTableManager extends RootTableManager<
    _$AppDatabase,
    $SavingsGoalsTable,
    SavingsGoal,
    $$SavingsGoalsTableFilterComposer,
    $$SavingsGoalsTableOrderingComposer,
    $$SavingsGoalsTableAnnotationComposer,
    $$SavingsGoalsTableCreateCompanionBuilder,
    $$SavingsGoalsTableUpdateCompanionBuilder,
    (
      SavingsGoal,
      BaseReferences<_$AppDatabase, $SavingsGoalsTable, SavingsGoal>
    ),
    SavingsGoal,
    PrefetchHooks Function()> {
  $$SavingsGoalsTableTableManager(_$AppDatabase db, $SavingsGoalsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SavingsGoalsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SavingsGoalsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SavingsGoalsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<String> title = const Value.absent(),
            Value<double> targetAmount = const Value.absent(),
            Value<double> currentAmount = const Value.absent(),
            Value<String?> targetDate = const Value.absent(),
            Value<bool> isCompleted = const Value.absent(),
            Value<String?> notes = const Value.absent(),
            Value<String> createdAt = const Value.absent(),
            Value<String> updatedAt = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              SavingsGoalsCompanion(
            id: id,
            title: title,
            targetAmount: targetAmount,
            currentAmount: currentAmount,
            targetDate: targetDate,
            isCompleted: isCompleted,
            notes: notes,
            createdAt: createdAt,
            updatedAt: updatedAt,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String id,
            required String title,
            required double targetAmount,
            Value<double> currentAmount = const Value.absent(),
            Value<String?> targetDate = const Value.absent(),
            Value<bool> isCompleted = const Value.absent(),
            Value<String?> notes = const Value.absent(),
            required String createdAt,
            required String updatedAt,
            Value<int> rowid = const Value.absent(),
          }) =>
              SavingsGoalsCompanion.insert(
            id: id,
            title: title,
            targetAmount: targetAmount,
            currentAmount: currentAmount,
            targetDate: targetDate,
            isCompleted: isCompleted,
            notes: notes,
            createdAt: createdAt,
            updatedAt: updatedAt,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$SavingsGoalsTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $SavingsGoalsTable,
    SavingsGoal,
    $$SavingsGoalsTableFilterComposer,
    $$SavingsGoalsTableOrderingComposer,
    $$SavingsGoalsTableAnnotationComposer,
    $$SavingsGoalsTableCreateCompanionBuilder,
    $$SavingsGoalsTableUpdateCompanionBuilder,
    (
      SavingsGoal,
      BaseReferences<_$AppDatabase, $SavingsGoalsTable, SavingsGoal>
    ),
    SavingsGoal,
    PrefetchHooks Function()>;
typedef $$InvestmentsTableCreateCompanionBuilder = InvestmentsCompanion
    Function({
  required String id,
  required String name,
  Value<String?> platform,
  required double amountInvested,
  Value<double> profitEarned,
  Value<String?> notes,
  required String startDate,
  required String createdAt,
  required String updatedAt,
  Value<int> rowid,
});
typedef $$InvestmentsTableUpdateCompanionBuilder = InvestmentsCompanion
    Function({
  Value<String> id,
  Value<String> name,
  Value<String?> platform,
  Value<double> amountInvested,
  Value<double> profitEarned,
  Value<String?> notes,
  Value<String> startDate,
  Value<String> createdAt,
  Value<String> updatedAt,
  Value<int> rowid,
});

class $$InvestmentsTableFilterComposer
    extends Composer<_$AppDatabase, $InvestmentsTable> {
  $$InvestmentsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get name => $composableBuilder(
      column: $table.name, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get platform => $composableBuilder(
      column: $table.platform, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get amountInvested => $composableBuilder(
      column: $table.amountInvested,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get profitEarned => $composableBuilder(
      column: $table.profitEarned, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get notes => $composableBuilder(
      column: $table.notes, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get startDate => $composableBuilder(
      column: $table.startDate, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get updatedAt => $composableBuilder(
      column: $table.updatedAt, builder: (column) => ColumnFilters(column));
}

class $$InvestmentsTableOrderingComposer
    extends Composer<_$AppDatabase, $InvestmentsTable> {
  $$InvestmentsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get name => $composableBuilder(
      column: $table.name, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get platform => $composableBuilder(
      column: $table.platform, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get amountInvested => $composableBuilder(
      column: $table.amountInvested,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get profitEarned => $composableBuilder(
      column: $table.profitEarned,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get notes => $composableBuilder(
      column: $table.notes, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get startDate => $composableBuilder(
      column: $table.startDate, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get updatedAt => $composableBuilder(
      column: $table.updatedAt, builder: (column) => ColumnOrderings(column));
}

class $$InvestmentsTableAnnotationComposer
    extends Composer<_$AppDatabase, $InvestmentsTable> {
  $$InvestmentsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get platform =>
      $composableBuilder(column: $table.platform, builder: (column) => column);

  GeneratedColumn<double> get amountInvested => $composableBuilder(
      column: $table.amountInvested, builder: (column) => column);

  GeneratedColumn<double> get profitEarned => $composableBuilder(
      column: $table.profitEarned, builder: (column) => column);

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);

  GeneratedColumn<String> get startDate =>
      $composableBuilder(column: $table.startDate, builder: (column) => column);

  GeneratedColumn<String> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<String> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);
}

class $$InvestmentsTableTableManager extends RootTableManager<
    _$AppDatabase,
    $InvestmentsTable,
    Investment,
    $$InvestmentsTableFilterComposer,
    $$InvestmentsTableOrderingComposer,
    $$InvestmentsTableAnnotationComposer,
    $$InvestmentsTableCreateCompanionBuilder,
    $$InvestmentsTableUpdateCompanionBuilder,
    (Investment, BaseReferences<_$AppDatabase, $InvestmentsTable, Investment>),
    Investment,
    PrefetchHooks Function()> {
  $$InvestmentsTableTableManager(_$AppDatabase db, $InvestmentsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$InvestmentsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$InvestmentsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$InvestmentsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<String> name = const Value.absent(),
            Value<String?> platform = const Value.absent(),
            Value<double> amountInvested = const Value.absent(),
            Value<double> profitEarned = const Value.absent(),
            Value<String?> notes = const Value.absent(),
            Value<String> startDate = const Value.absent(),
            Value<String> createdAt = const Value.absent(),
            Value<String> updatedAt = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              InvestmentsCompanion(
            id: id,
            name: name,
            platform: platform,
            amountInvested: amountInvested,
            profitEarned: profitEarned,
            notes: notes,
            startDate: startDate,
            createdAt: createdAt,
            updatedAt: updatedAt,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String id,
            required String name,
            Value<String?> platform = const Value.absent(),
            required double amountInvested,
            Value<double> profitEarned = const Value.absent(),
            Value<String?> notes = const Value.absent(),
            required String startDate,
            required String createdAt,
            required String updatedAt,
            Value<int> rowid = const Value.absent(),
          }) =>
              InvestmentsCompanion.insert(
            id: id,
            name: name,
            platform: platform,
            amountInvested: amountInvested,
            profitEarned: profitEarned,
            notes: notes,
            startDate: startDate,
            createdAt: createdAt,
            updatedAt: updatedAt,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$InvestmentsTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $InvestmentsTable,
    Investment,
    $$InvestmentsTableFilterComposer,
    $$InvestmentsTableOrderingComposer,
    $$InvestmentsTableAnnotationComposer,
    $$InvestmentsTableCreateCompanionBuilder,
    $$InvestmentsTableUpdateCompanionBuilder,
    (Investment, BaseReferences<_$AppDatabase, $InvestmentsTable, Investment>),
    Investment,
    PrefetchHooks Function()>;
typedef $$CustomColorPresetsTableCreateCompanionBuilder
    = CustomColorPresetsCompanion Function({
  required String id,
  required String name,
  required int lightPrimary,
  required int lightSecondary,
  required int lightAccent,
  Value<int?> lightScaffold,
  Value<int?> lightSurface,
  required int darkPrimary,
  required int darkSecondary,
  required int darkAccent,
  Value<int?> darkScaffold,
  Value<int?> darkSurface,
  required String createdAt,
  Value<int> rowid,
});
typedef $$CustomColorPresetsTableUpdateCompanionBuilder
    = CustomColorPresetsCompanion Function({
  Value<String> id,
  Value<String> name,
  Value<int> lightPrimary,
  Value<int> lightSecondary,
  Value<int> lightAccent,
  Value<int?> lightScaffold,
  Value<int?> lightSurface,
  Value<int> darkPrimary,
  Value<int> darkSecondary,
  Value<int> darkAccent,
  Value<int?> darkScaffold,
  Value<int?> darkSurface,
  Value<String> createdAt,
  Value<int> rowid,
});

class $$CustomColorPresetsTableFilterComposer
    extends Composer<_$AppDatabase, $CustomColorPresetsTable> {
  $$CustomColorPresetsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get name => $composableBuilder(
      column: $table.name, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get lightPrimary => $composableBuilder(
      column: $table.lightPrimary, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get lightSecondary => $composableBuilder(
      column: $table.lightSecondary,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get lightAccent => $composableBuilder(
      column: $table.lightAccent, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get lightScaffold => $composableBuilder(
      column: $table.lightScaffold, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get lightSurface => $composableBuilder(
      column: $table.lightSurface, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get darkPrimary => $composableBuilder(
      column: $table.darkPrimary, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get darkSecondary => $composableBuilder(
      column: $table.darkSecondary, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get darkAccent => $composableBuilder(
      column: $table.darkAccent, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get darkScaffold => $composableBuilder(
      column: $table.darkScaffold, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get darkSurface => $composableBuilder(
      column: $table.darkSurface, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnFilters(column));
}

class $$CustomColorPresetsTableOrderingComposer
    extends Composer<_$AppDatabase, $CustomColorPresetsTable> {
  $$CustomColorPresetsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get name => $composableBuilder(
      column: $table.name, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get lightPrimary => $composableBuilder(
      column: $table.lightPrimary,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get lightSecondary => $composableBuilder(
      column: $table.lightSecondary,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get lightAccent => $composableBuilder(
      column: $table.lightAccent, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get lightScaffold => $composableBuilder(
      column: $table.lightScaffold,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get lightSurface => $composableBuilder(
      column: $table.lightSurface,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get darkPrimary => $composableBuilder(
      column: $table.darkPrimary, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get darkSecondary => $composableBuilder(
      column: $table.darkSecondary,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get darkAccent => $composableBuilder(
      column: $table.darkAccent, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get darkScaffold => $composableBuilder(
      column: $table.darkScaffold,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get darkSurface => $composableBuilder(
      column: $table.darkSurface, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnOrderings(column));
}

class $$CustomColorPresetsTableAnnotationComposer
    extends Composer<_$AppDatabase, $CustomColorPresetsTable> {
  $$CustomColorPresetsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<int> get lightPrimary => $composableBuilder(
      column: $table.lightPrimary, builder: (column) => column);

  GeneratedColumn<int> get lightSecondary => $composableBuilder(
      column: $table.lightSecondary, builder: (column) => column);

  GeneratedColumn<int> get lightAccent => $composableBuilder(
      column: $table.lightAccent, builder: (column) => column);

  GeneratedColumn<int> get lightScaffold => $composableBuilder(
      column: $table.lightScaffold, builder: (column) => column);

  GeneratedColumn<int> get lightSurface => $composableBuilder(
      column: $table.lightSurface, builder: (column) => column);

  GeneratedColumn<int> get darkPrimary => $composableBuilder(
      column: $table.darkPrimary, builder: (column) => column);

  GeneratedColumn<int> get darkSecondary => $composableBuilder(
      column: $table.darkSecondary, builder: (column) => column);

  GeneratedColumn<int> get darkAccent => $composableBuilder(
      column: $table.darkAccent, builder: (column) => column);

  GeneratedColumn<int> get darkScaffold => $composableBuilder(
      column: $table.darkScaffold, builder: (column) => column);

  GeneratedColumn<int> get darkSurface => $composableBuilder(
      column: $table.darkSurface, builder: (column) => column);

  GeneratedColumn<String> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);
}

class $$CustomColorPresetsTableTableManager extends RootTableManager<
    _$AppDatabase,
    $CustomColorPresetsTable,
    CustomColorPreset,
    $$CustomColorPresetsTableFilterComposer,
    $$CustomColorPresetsTableOrderingComposer,
    $$CustomColorPresetsTableAnnotationComposer,
    $$CustomColorPresetsTableCreateCompanionBuilder,
    $$CustomColorPresetsTableUpdateCompanionBuilder,
    (
      CustomColorPreset,
      BaseReferences<_$AppDatabase, $CustomColorPresetsTable, CustomColorPreset>
    ),
    CustomColorPreset,
    PrefetchHooks Function()> {
  $$CustomColorPresetsTableTableManager(
      _$AppDatabase db, $CustomColorPresetsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$CustomColorPresetsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$CustomColorPresetsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$CustomColorPresetsTableAnnotationComposer(
                  $db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<String> name = const Value.absent(),
            Value<int> lightPrimary = const Value.absent(),
            Value<int> lightSecondary = const Value.absent(),
            Value<int> lightAccent = const Value.absent(),
            Value<int?> lightScaffold = const Value.absent(),
            Value<int?> lightSurface = const Value.absent(),
            Value<int> darkPrimary = const Value.absent(),
            Value<int> darkSecondary = const Value.absent(),
            Value<int> darkAccent = const Value.absent(),
            Value<int?> darkScaffold = const Value.absent(),
            Value<int?> darkSurface = const Value.absent(),
            Value<String> createdAt = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              CustomColorPresetsCompanion(
            id: id,
            name: name,
            lightPrimary: lightPrimary,
            lightSecondary: lightSecondary,
            lightAccent: lightAccent,
            lightScaffold: lightScaffold,
            lightSurface: lightSurface,
            darkPrimary: darkPrimary,
            darkSecondary: darkSecondary,
            darkAccent: darkAccent,
            darkScaffold: darkScaffold,
            darkSurface: darkSurface,
            createdAt: createdAt,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String id,
            required String name,
            required int lightPrimary,
            required int lightSecondary,
            required int lightAccent,
            Value<int?> lightScaffold = const Value.absent(),
            Value<int?> lightSurface = const Value.absent(),
            required int darkPrimary,
            required int darkSecondary,
            required int darkAccent,
            Value<int?> darkScaffold = const Value.absent(),
            Value<int?> darkSurface = const Value.absent(),
            required String createdAt,
            Value<int> rowid = const Value.absent(),
          }) =>
              CustomColorPresetsCompanion.insert(
            id: id,
            name: name,
            lightPrimary: lightPrimary,
            lightSecondary: lightSecondary,
            lightAccent: lightAccent,
            lightScaffold: lightScaffold,
            lightSurface: lightSurface,
            darkPrimary: darkPrimary,
            darkSecondary: darkSecondary,
            darkAccent: darkAccent,
            darkScaffold: darkScaffold,
            darkSurface: darkSurface,
            createdAt: createdAt,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$CustomColorPresetsTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $CustomColorPresetsTable,
    CustomColorPreset,
    $$CustomColorPresetsTableFilterComposer,
    $$CustomColorPresetsTableOrderingComposer,
    $$CustomColorPresetsTableAnnotationComposer,
    $$CustomColorPresetsTableCreateCompanionBuilder,
    $$CustomColorPresetsTableUpdateCompanionBuilder,
    (
      CustomColorPreset,
      BaseReferences<_$AppDatabase, $CustomColorPresetsTable, CustomColorPreset>
    ),
    CustomColorPreset,
    PrefetchHooks Function()>;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$BankAccountsTableTableManager get bankAccounts =>
      $$BankAccountsTableTableManager(_db, _db.bankAccounts);
  $$FundingSourceTypesTableTableManager get fundingSourceTypes =>
      $$FundingSourceTypesTableTableManager(_db, _db.fundingSourceTypes);
  $$SpendingCategoriesTableTableManager get spendingCategories =>
      $$SpendingCategoriesTableTableManager(_db, _db.spendingCategories);
  $$SpendingTagsTableTableManager get spendingTags =>
      $$SpendingTagsTableTableManager(_db, _db.spendingTags);
  $$FundingPeriodsTableTableManager get fundingPeriods =>
      $$FundingPeriodsTableTableManager(_db, _db.fundingPeriods);
  $$AccountAllocationsTableTableManager get accountAllocations =>
      $$AccountAllocationsTableTableManager(_db, _db.accountAllocations);
  $$SpendingPlansTableTableManager get spendingPlans =>
      $$SpendingPlansTableTableManager(_db, _db.spendingPlans);
  $$CategoryFundingSourcesTableTableManager get categoryFundingSources =>
      $$CategoryFundingSourcesTableTableManager(
          _db, _db.categoryFundingSources);
  $$ExpensesTableTableManager get expenses =>
      $$ExpensesTableTableManager(_db, _db.expenses);
  $$ExpenseTagsTableTableManager get expenseTags =>
      $$ExpenseTagsTableTableManager(_db, _db.expenseTags);
  $$InstallmentsTableTableManager get installments =>
      $$InstallmentsTableTableManager(_db, _db.installments);
  $$UserSettingsTableTableManager get userSettings =>
      $$UserSettingsTableTableManager(_db, _db.userSettings);
  $$TransfersTableTableManager get transfers =>
      $$TransfersTableTableManager(_db, _db.transfers);
  $$DebtsTableTableManager get debts =>
      $$DebtsTableTableManager(_db, _db.debts);
  $$SavingsGoalsTableTableManager get savingsGoals =>
      $$SavingsGoalsTableTableManager(_db, _db.savingsGoals);
  $$InvestmentsTableTableManager get investments =>
      $$InvestmentsTableTableManager(_db, _db.investments);
  $$CustomColorPresetsTableTableManager get customColorPresets =>
      $$CustomColorPresetsTableTableManager(_db, _db.customColorPresets);
}
