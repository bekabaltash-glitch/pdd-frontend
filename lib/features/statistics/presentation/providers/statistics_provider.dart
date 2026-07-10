import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../tests/domain/entities/category_entity.dart';
import '../../../tests/domain/entities/test_result_entity.dart';
import '../../../tests/presentation/providers/tests_list_provider.dart';

class StatisticsData {
  final int testsCompleted;
  final double averageScore; // out of 40
  final int totalErrors;
  final double correctPercent;
  final List<TestResultEntity> recent;
  final Map<String, double> weakCategories; // categoryId -> error ratio

  const StatisticsData({
    required this.testsCompleted,
    required this.averageScore,
    required this.totalErrors,
    required this.correctPercent,
    required this.recent,
    required this.weakCategories,
  });

  static const empty = StatisticsData(
    testsCompleted: 0,
    averageScore: 0,
    totalErrors: 0,
    correctPercent: 0,
    recent: [],
    weakCategories: {},
  );
}

final statisticsProvider =
    FutureProvider.autoDispose<StatisticsData>((ref) async {
  final history = await ref.read(testRepositoryProvider).getHistory();
  if (history.isEmpty) return StatisticsData.empty;

  final testsCompleted = history.length;
  final avgScore =
      history.map((r) => r.correctCount).reduce((a, b) => a + b) / testsCompleted;
  final totalErrors = history.map((r) => r.wrongCount).reduce((a, b) => a + b);
  final totalQuestions =
      history.map((r) => r.totalQuestions).reduce((a, b) => a + b);
  final totalCorrect =
      history.map((r) => r.correctCount).reduce((a, b) => a + b);
  final correctPercent =
      totalQuestions == 0 ? 0.0 : (totalCorrect / totalQuestions) * 100;

  final errorsByCategory = <String, int>{};
  final questionsByCategory = <String, int>{};
  for (final r in history) {
    errorsByCategory[r.categoryId] =
        (errorsByCategory[r.categoryId] ?? 0) + r.wrongCount;
    questionsByCategory[r.categoryId] =
        (questionsByCategory[r.categoryId] ?? 0) + r.totalQuestions;
  }
  final weak = <String, double>{};
  for (final cat in CategoryEntity.mockCategories) {
    final errors = errorsByCategory[cat.id] ?? 0;
    final total = questionsByCategory[cat.id] ?? 0;
    if (total > 0) weak[cat.id] = errors / total;
  }

  return StatisticsData(
    testsCompleted: testsCompleted,
    averageScore: avgScore,
    totalErrors: totalErrors,
    correctPercent: correctPercent,
    recent: history.take(10).toList(),
    weakCategories: weak,
  );
});
