import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:cashthefuckout/core/database/app_database.dart';
import 'package:cashthefuckout/features/transfers/data/repositories/transfer_repository.dart';

final transfersProvider = StreamProvider<List<Transfer>>((ref) =>
    ref.watch(transferRepositoryProvider).watchAll());
