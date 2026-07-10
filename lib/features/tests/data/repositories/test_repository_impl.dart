import '../../domain/entities/category_entity.dart';
import '../../domain/entities/question_entity.dart';
import '../../domain/entities/test_result_entity.dart';
import '../../domain/entities/test_session_entity.dart';
import '../../domain/repositories/test_repository.dart';
import '../datasources/test_mock_datasource.dart';

class TestRepositoryImpl implements TestRepository {
  final TestMockDatasource mock;

  TestRepositoryImpl(this.mock);

  @override
  Future<List<CategoryEntity>> getCategories() => mock.getCategories();

  @override
  Future<List<QuestionEntity>> getQuestions(String categoryId) =>
      mock.getQuestions(categoryId);

  @override
  Future<Set<String>> getUnlockedCategoryIds() => mock.getUnlockedCategoryIds();

  @override
  Future<void> unlockCategory(String categoryId) =>
      mock.unlockCategory(categoryId);

  @override
  Future<void> saveSession(TestSessionEntity session) =>
      mock.saveSession(session);

  @override
  Future<TestSessionEntity?> getActiveSession() => mock.getActiveSession();

  @override
  Future<void> clearActiveSession() => mock.clearActiveSession();

  @override
  Future<void> saveResult(TestResultEntity result) => mock.saveResult(result);

  @override
  Future<List<TestResultEntity>> getHistory() => mock.getHistory();
}
