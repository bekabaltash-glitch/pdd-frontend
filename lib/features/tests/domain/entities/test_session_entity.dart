enum TestMode { demo, exam }

class TestSessionEntity {
  final String sessionId;
  final String categoryId;
  final TestMode mode;
  final List<String> questionIds;
  final int currentIndex;
  final Map<int, int?> answers; // questionIndex -> selected answer index
  final int? remainingSeconds; // exam only
  final DateTime startedAt;
  final bool isFinished;

  const TestSessionEntity({
    required this.sessionId,
    required this.categoryId,
    required this.mode,
    required this.questionIds,
    this.currentIndex = 0,
    this.answers = const {},
    this.remainingSeconds,
    required this.startedAt,
    this.isFinished = false,
  });

  TestSessionEntity copyWith({
    int? currentIndex,
    Map<int, int?>? answers,
    int? remainingSeconds,
    bool? isFinished,
  }) {
    return TestSessionEntity(
      sessionId: sessionId,
      categoryId: categoryId,
      mode: mode,
      questionIds: questionIds,
      currentIndex: currentIndex ?? this.currentIndex,
      answers: answers ?? this.answers,
      remainingSeconds: remainingSeconds ?? this.remainingSeconds,
      startedAt: startedAt,
      isFinished: isFinished ?? this.isFinished,
    );
  }

  Map<String, dynamic> toJson() => {
        'sessionId': sessionId,
        'categoryId': categoryId,
        'mode': mode.name,
        'questionIds': questionIds,
        'currentIndex': currentIndex,
        'answers': answers.map((k, v) => MapEntry(k.toString(), v)),
        'remainingSeconds': remainingSeconds,
        'startedAt': startedAt.toIso8601String(),
        'isFinished': isFinished,
      };

  factory TestSessionEntity.fromJson(Map<String, dynamic> json) {
    final rawAnswers = json['answers'] as Map<String, dynamic>;
    return TestSessionEntity(
      sessionId: json['sessionId'] as String,
      categoryId: json['categoryId'] as String,
      mode: TestMode.values.byName(json['mode'] as String),
      questionIds: (json['questionIds'] as List).cast<String>(),
      currentIndex: json['currentIndex'] as int,
      answers: rawAnswers.map((k, v) => MapEntry(int.parse(k), v as int?)),
      remainingSeconds: json['remainingSeconds'] as int?,
      startedAt: DateTime.parse(json['startedAt'] as String),
      isFinished: json['isFinished'] as bool? ?? false,
    );
  }
}
