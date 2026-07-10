import '../entities/category_entity.dart';
import '../entities/question_entity.dart';
import '../entities/test_result_entity.dart';
import '../entities/test_session_entity.dart';

abstract class TestRepository {
  Future<List<CategoryEntity>> getCategories();
  Future<List<QuestionEntity>> getQuestions(String categoryId);
  Future<Set<String>> getUnlockedCategoryIds();
  Future<void> unlockCategory(String categoryId);

  Future<void> saveSession(TestSessionEntity session);
  Future<TestSessionEntity?> getActiveSession();
  Future<void> clearActiveSession();

  Future<void> saveResult(TestResultEntity result);
  Future<List<TestResultEntity>> getHistory();
}
