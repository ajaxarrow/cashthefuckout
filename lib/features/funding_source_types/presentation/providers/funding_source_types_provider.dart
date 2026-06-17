import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:cashthefuckout/core/database/app_database.dart';
import 'package:cashthefuckout/features/funding_source_types/data/repositories/funding_source_type_repository.dart';

final fundingSourceTypeRepositoryProvider = Provider<FundingSourceTypeRepository>(
  (ref) => FundingSourceTypeRepository(ref.watch(appDatabaseProvider)),
);

final fundingSourceTypesProvider = StreamProvider<List<FundingSourceType>>(
  (ref) => ref.watch(fundingSourceTypeRepositoryProvider).watchAll(),
);
