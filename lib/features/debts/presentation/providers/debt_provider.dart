import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:cashthefuckout/features/debts/data/repositories/debt_repository.dart';
import 'package:cashthefuckout/core/database/app_database.dart';

final allDebtsProvider = StreamProvider<List<Debt>>((ref) =>
    ref.watch(debtRepositoryProvider).watchAll());

final unsettledDebtsProvider = StreamProvider<List<Debt>>((ref) =>
    ref.watch(debtRepositoryProvider).watchUnsettled());
