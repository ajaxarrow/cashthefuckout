import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:cashthefuckout/core/database/app_database.dart';
import 'package:cashthefuckout/features/categories/data/repositories/category_repository.dart';

final categoryRepositoryProvider = Provider<CategoryRepository>(
  (ref) => CategoryRepository(ref.watch(appDatabaseProvider)),
);

final categoriesProvider = StreamProvider<List<SpendingCategory>>(
  (ref) => ref.watch(categoryRepositoryProvider).watchAll(),
);

final customCategoriesProvider = StreamProvider<List<SpendingCategory>>(
  (ref) => ref.watch(categoryRepositoryProvider).watchCustom(),
);
