import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:cashthefuckout/core/database/app_database.dart';
import 'package:cashthefuckout/features/tags/data/repositories/tag_repository.dart';

final tagRepositoryProvider = Provider<TagRepository>(
  (ref) => TagRepository(ref.watch(appDatabaseProvider)),
);

final tagsProvider = StreamProvider<List<SpendingTag>>(
  (ref) => ref.watch(tagRepositoryProvider).watchAll(),
);
