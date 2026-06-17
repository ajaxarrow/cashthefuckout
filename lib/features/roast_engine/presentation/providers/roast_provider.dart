import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:cashthefuckout/features/roast_engine/domain/entities/roast_context.dart';
import 'package:cashthefuckout/features/roast_engine/domain/usecases/roast_generator.dart';

final roastGeneratorProvider = Provider<RoastGenerator>((_) => const RoastGenerator());

// Generate a roast for an expense context
final expenseRoastProvider = Provider.family<String, RoastContext>(
  (ref, ctx) => ref.watch(roastGeneratorProvider).forExpense(ctx),
);
