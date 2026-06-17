import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:cashthefuckout/core/database/app_database.dart';
import 'package:cashthefuckout/features/expenses/data/repositories/installment_repository.dart';

final installmentRepositoryProvider = Provider<InstallmentRepository>(
  (ref) => InstallmentRepository(ref.watch(appDatabaseProvider)),
);

final activeInstallmentsProvider = StreamProvider<List<Installment>>(
  (ref) => ref.watch(installmentRepositoryProvider).watchActive(),
);
