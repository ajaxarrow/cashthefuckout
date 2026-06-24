import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:cashthefuckout/core/database/app_database.dart';
import 'package:cashthefuckout/features/goals/data/repositories/goal_repository.dart';

final goalsProvider = StreamProvider<List<SavingsGoal>>((ref) =>
    ref.watch(goalRepositoryProvider).watchAll());
