import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:cashthefuckout/core/database/app_database.dart';
import 'package:cashthefuckout/features/investments/data/repositories/investment_repository.dart';

final investmentsProvider = StreamProvider<List<Investment>>(
  (ref) => ref.watch(investmentRepositoryProvider).watchAll(),
);
