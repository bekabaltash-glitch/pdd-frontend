class ExamResultDetail {
  final String selected;
  final String correct;
  final bool isCorrect;

  const ExamResultDetail({
    required this.selected,
    required this.correct,
    required this.isCorrect,
  });

  factory ExamResultDetail.fromJson(Map<String, dynamic> json) =>
      ExamResultDetail(
        selected: json['selected'] as String,
        correct: json['correct'] as String,
        isCorrect: json['is_correct'] as bool,
      );
}

class ExamResult {
  final int score;
  final int total;
  final bool passed;
  final int percentage;
  final int pointsEarned;
  final Map<String, ExamResultDetail> results;

  const ExamResult({
    required this.score,
    required this.total,
    required this.passed,
    required this.percentage,
    required this.pointsEarned,
    required this.results,
  });

  factory ExamResult.fromJson(Map<String, dynamic> json) => ExamResult(
        score: json['score'] as int,
        total: json['total'] as int,
        passed: json['passed'] as bool,
        percentage: json['percentage'] as int,
        pointsEarned: json['points_earned'] as int? ?? 0,
        results: (json['results'] as Map<String, dynamic>).map(
          (k, v) => MapEntry(k, ExamResultDetail.fromJson(v as Map<String, dynamic>)),
        ),
      );
}
