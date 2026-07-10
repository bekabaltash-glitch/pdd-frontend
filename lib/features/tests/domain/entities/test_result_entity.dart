import 'test_session_entity.dart';

class TestResultEntity {
  final String sessionId;
  final String categoryId;
  final TestMode mode;
  final int correctCount;
  final int wrongCount;
  final int skippedCount;
  final int totalQuestions;
  final int pointsEarned;
  final DateTime completedAt;

  const TestResultEntity({
    required this.sessionId,
    required this.categoryId,
    required this.mode,
    required this.correctCount,
    required this.wrongCount,
    required this.skippedCount,
    required this.totalQuestions,
    this.pointsEarned = 0,
    required this.completedAt,
  });

  bool get isPass => mode == TestMode.demo || correctCount >= 32;

  Map<String, dynamic> toJson() => {
        'sessionId': sessionId,
        'categoryId': categoryId,
        'mode': mode.name,
        'correctCount': correctCount,
        'wrongCount': wrongCount,
        'skippedCount': skippedCount,
        'totalQuestions': totalQuestions,
        'pointsEarned': pointsEarned,
        'completedAt': completedAt.toIso8601String(),
      };

  factory TestResultEntity.fromJson(Map<String, dynamic> json) =>
      TestResultEntity(
        sessionId: json['sessionId'] as String,
        categoryId: json['categoryId'] as String,
        mode: TestMode.values.byName(json['mode'] as String),
        correctCount: json['correctCount'] as int,
        wrongCount: json['wrongCount'] as int,
        skippedCount: json['skippedCount'] as int,
        totalQuestions: json['totalQuestions'] as int,
        pointsEarned: json['pointsEarned'] as int? ?? 0,
        completedAt: DateTime.parse(json['completedAt'] as String),
      );
}
