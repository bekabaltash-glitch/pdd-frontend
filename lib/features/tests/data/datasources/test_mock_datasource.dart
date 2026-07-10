import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../../../../core/constants/storage_keys.dart';
import '../../domain/entities/category_entity.dart';
import '../../domain/entities/question_entity.dart';
import '../../domain/entities/test_result_entity.dart';
import '../../domain/entities/test_session_entity.dart';

/// Mock questions datasource. Generates a deterministic 40-question bank
/// per category (Appendix A structure) so the test engine has real data
/// to run against before a backend/question-authoring tool exists.
class TestMockDatasource {
  static final Map<String, List<QuestionEntity>> _bank = _buildBank();

  static Map<String, List<QuestionEntity>> _buildBank() {
    final bank = <String, List<QuestionEntity>>{};
    for (final category in CategoryEntity.mockCategories) {
      bank[category.id] = List.generate(40, (i) {
        final n = i + 1;
        return QuestionEntity(
          id: '${category.id}_q$n',
          categoryId: category.id,
          textKk: '${category.nameKk}: $n-сұрақ мәтіні. Дұрыс жауапты таңдаңыз.',
          textRu: '${category.nameRu}: текст вопроса $n. Выберите правильный ответ.',
          answers: [
            AnswerEntity(id: 0, textKk: 'Жауап А', textRu: 'Ответ А'),
            AnswerEntity(id: 1, textKk: 'Жауап Б', textRu: 'Ответ Б'),
            AnswerEntity(id: 2, textKk: 'Жауап В', textRu: 'Ответ В'),
            AnswerEntity(id: 3, textKk: 'Жауап Г', textRu: 'Ответ Г'),
          ],
          correctIndex: n % 4,
          explanationKk: 'Бұл дұрыс жауап, себебі ЖҚЕ ережесіне сәйкес келеді.',
          explanationRu: 'Это правильный ответ согласно ПДД.',
        );
      });
    }
    return bank;
  }

  Future<List<CategoryEntity>> getCategories() async =>
      CategoryEntity.mockCategories;

  Future<List<QuestionEntity>> getQuestions(String categoryId) async =>
      _bank[categoryId] ?? [];

  // ── Unlocked categories ────────────────────────────────────────────
  Future<Set<String>> getUnlockedCategoryIds() async {
    final prefs = await SharedPreferences.getInstance();
    final list = prefs.getStringList(StorageKeys.unlockedCategories) ?? [];
    return list.toSet();
  }

  Future<void> unlockCategory(String categoryId) async {
    final prefs = await SharedPreferences.getInstance();
    final list = prefs.getStringList(StorageKeys.unlockedCategories) ?? [];
    if (!list.contains(categoryId)) {
      list.add(categoryId);
      await prefs.setStringList(StorageKeys.unlockedCategories, list);
    }
  }

  // ── Active session persistence (Section 22) ────────────────────────
  Future<void> saveSession(TestSessionEntity session) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(
      StorageKeys.activeTestSession,
      jsonEncode(session.toJson()),
    );
  }

  Future<TestSessionEntity?> getActiveSession() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(StorageKeys.activeTestSession);
    if (raw == null) return null;
    return TestSessionEntity.fromJson(jsonDecode(raw) as Map<String, dynamic>);
  }

  Future<void> clearActiveSession() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(StorageKeys.activeTestSession);
  }

  // ── Test history ────────────────────────────────────────────────────
  Future<void> saveResult(TestResultEntity result) async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getStringList(StorageKeys.testHistory) ?? [];
    raw.add(jsonEncode(result.toJson()));
    await prefs.setStringList(StorageKeys.testHistory, raw);
  }

  Future<List<TestResultEntity>> getHistory() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getStringList(StorageKeys.testHistory) ?? [];
    final list = raw
        .map((s) =>
            TestResultEntity.fromJson(jsonDecode(s) as Map<String, dynamic>))
        .toList();
    list.sort((a, b) => b.completedAt.compareTo(a.completedAt));
    return list;
  }
}
