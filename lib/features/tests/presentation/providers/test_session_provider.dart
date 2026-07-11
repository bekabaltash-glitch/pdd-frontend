import 'dart:async';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:uuid/uuid.dart';
import '../../../achievements/presentation/providers/achievements_provider.dart';
import '../../../points/presentation/providers/points_provider.dart';
import '../../domain/entities/question_entity.dart';
import '../../domain/entities/test_result_entity.dart';
import '../../domain/entities/test_session_entity.dart';
import 'tests_list_provider.dart';

class TestSessionUiState {
  final TestSessionEntity session;
  final List<QuestionEntity> questions;
  final bool isLoading;

  const TestSessionUiState({
    required this.session,
    required this.questions,
    this.isLoading = false,
  });

  QuestionEntity get currentQuestion => questions[session.currentIndex];
  int get total => questions.length;
  bool get isLastQuestion => session.currentIndex == total - 1;
}

final testSessionProvider = AsyncNotifierProviderFamily<TestSessionNotifier,
    TestSessionUiState, ({String categoryId, TestMode mode})>(
  TestSessionNotifier.new,
);

class TestSessionNotifier extends FamilyAsyncNotifier<TestSessionUiState,
    ({String categoryId, TestMode mode})> {
  static const _uuid = Uuid();
  Timer? _timer;

  @override
  Future<TestSessionUiState> build(
      ({String categoryId, TestMode mode}) arg) async {
    ref.onDispose(() => _timer?.cancel());

    final questions =
        await ref.read(testRepositoryProvider).getQuestions(arg.categoryId);

    final session = TestSessionEntity(
      sessionId: _uuid.v4(),
      categoryId: arg.categoryId,
      mode: arg.mode,
      questionIds: questions.map((q) => q.id).toList(),
      startedAt: DateTime.now(),
      remainingSeconds: arg.mode == TestMode.exam ? 40 * 60 : null,
    );

    if (arg.mode == TestMode.exam) _startTimer();

    return TestSessionUiState(session: session, questions: questions);
  }

  void _startTimer() {
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      final current = state.valueOrNull;
      if (current == null) return;
      final remaining = (current.session.remainingSeconds ?? 0) - 1;
      if (remaining <= 0) {
        _timer?.cancel();
        finish();
        return;
      }
      state = AsyncData(TestSessionUiState(
        session: current.session.copyWith(remainingSeconds: remaining),
        questions: current.questions,
      ));
    });
  }

  void selectAnswer(int answerIndex) {
    final current = state.valueOrNull;
    if (current == null) return;
    final answers = Map<int, int?>.from(current.session.answers);
    answers[current.session.currentIndex] = answerIndex;
    state = AsyncData(TestSessionUiState(
      session: current.session.copyWith(answers: answers),
      questions: current.questions,
    ));
    _persist();
  }

  void next() {
    final current = state.valueOrNull;
    if (current == null) return;
    if (current.session.currentIndex >= current.total - 1) return;
    state = AsyncData(TestSessionUiState(
      session:
          current.session.copyWith(currentIndex: current.session.currentIndex + 1),
      questions: current.questions,
    ));
  }

  void previous() {
    final current = state.valueOrNull;
    if (current == null) return;
    if (current.session.currentIndex <= 0) return;
    state = AsyncData(TestSessionUiState(
      session:
          current.session.copyWith(currentIndex: current.session.currentIndex - 1),
      questions: current.questions,
    ));
  }

  void jumpTo(int index) {
    final current = state.valueOrNull;
    if (current == null) return;
    state = AsyncData(TestSessionUiState(
      session: current.session.copyWith(currentIndex: index),
      questions: current.questions,
    ));
  }

  Future<void> _persist() async {
    final current = state.valueOrNull;
    if (current == null) return;
    await ref.read(testRepositoryProvider).saveSession(current.session);
  }

  Future<TestResultEntity> finish() async {
    _timer?.cancel();
    final current = state.valueOrNull!;
    final session = current.session;
    final questions = current.questions;

    int correct = 0, wrong = 0, skipped = 0;
    for (int i = 0; i < questions.length; i++) {
      final answer = session.answers[i];
      if (answer == null) {
        skipped++;
      } else if (answer == questions[i].correctIndex) {
        correct++;
      } else {
        wrong++;
      }
    }

    // Points economy (mock/local build) — first test of the day earns
    // a small bonus, matching Section 11.2 of the product spec.
    int pointsEarned = 0;
    final repo = ref.read(testRepositoryProvider);
    final history = await repo.getHistory();
    final isFirstToday = !history.any((r) =>
        r.completedAt.day == DateTime.now().day &&
        r.completedAt.month == DateTime.now().month &&
        r.completedAt.year == DateTime.now().year);
    if (isFirstToday) {
      pointsEarned += 10;
      await ref.read(pointsBalanceProvider.notifier).earn(
            amount: 10,
            descriptionKk: 'Күндізгі алғашқы тест',
            descriptionRu: 'Первый тест дня',
          );
    }

    final result = TestResultEntity(
      sessionId: session.sessionId,
      categoryId: session.categoryId,
      mode: session.mode,
      correctCount: correct,
      wrongCount: wrong,
      skippedCount: skipped,
      totalQuestions: questions.length,
      pointsEarned: pointsEarned,
      completedAt: DateTime.now(),
    );

    await repo.saveResult(result);
    await repo.clearActiveSession();

    // Achievement hooks (Section 21)
    if (history.isEmpty) {
      await ref.read(achievementsProvider.notifier).tryUnlock('ach_first');
    }
    if (session.mode == TestMode.demo && wrong == 0 && skipped == 0) {
      await ref.read(achievementsProvider.notifier).tryUnlock('ach_flawless');
    }
    if (correct == questions.length) {
      await ref.read(achievementsProvider.notifier).tryUnlock('ach_master');
    }

    state = AsyncData(TestSessionUiState(
      session: session.copyWith(isFinished: true),
      questions: questions,
    ));

    return result;
  }
}
