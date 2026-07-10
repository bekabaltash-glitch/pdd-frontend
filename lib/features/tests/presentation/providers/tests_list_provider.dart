import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../data/datasources/test_mock_datasource.dart';
import '../../data/repositories/test_repository_impl.dart';
import '../../domain/entities/category_entity.dart';
import '../../domain/entities/test_session_entity.dart';
import '../../domain/repositories/test_repository.dart';

final testMockDatasourceProvider = Provider((ref) => TestMockDatasource());

final testRepositoryProvider = Provider<TestRepository>((ref) {
  return TestRepositoryImpl(ref.watch(testMockDatasourceProvider));
});

final testModeProvider =
    NotifierProvider<TestModeNotifier, TestMode>(TestModeNotifier.new);

class TestModeNotifier extends Notifier<TestMode> {
  @override
  TestMode build() => TestMode.demo;

  void set(TestMode mode) => state = mode;
}

final categoriesProvider =
    FutureProvider.autoDispose<List<CategoryEntity>>((ref) {
  return ref.watch(testRepositoryProvider).getCategories();
});

final unlockedCategoriesProvider =
    FutureProvider.autoDispose<Set<String>>((ref) {
  return ref.watch(testRepositoryProvider).getUnlockedCategoryIds();
});
