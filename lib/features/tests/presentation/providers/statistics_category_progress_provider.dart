import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../domain/entities/category_entity.dart';
import 'tests_list_provider.dart';

/// Maps categoryId -> completion ratio (0..1) based on the best single
/// test-history score seen so far for that category (MVP heuristic).
final categoryProgressProvider =
    FutureProvider.autoDispose<Map<String, double>>((ref) async {
  final repo = ref.watch(testRepositoryProvider);
  final history = await repo.getHistory();

  final map = <String, double>{};
  for (final cat in CategoryEntity.mockCategories) {
    final results = history.where((r) => r.categoryId == cat.id);
    if (results.isEmpty) {
      map[cat.id] = 0;
      continue;
    }
    final best = results
        .map((r) => r.correctCount / r.totalQuestions)
        .reduce((a, b) => a > b ? a : b);
    map[cat.id] = best.clamp(0, 1);
  }
  return map;
});
