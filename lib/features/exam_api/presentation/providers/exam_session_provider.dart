import 'dart:async';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/network/network_providers.dart';
import '../../../achievements/presentation/providers/achievements_provider.dart';
import '../../../points/presentation/providers/points_provider.dart';
import '../../data/repositories/api_exam_repository.dart';
import '../../domain/entities/api_question.dart';
import '../../domain/entities/exam_result.dart';

final examRepositoryProvider = Provider((ref) {
  return ApiExamRepository(ref.watch(apiClientProvider));
});

class ExamSessionState {
  final int examId;
  final List<ApiQuestion> questions;
  final int currentIndex;
  final Map<int, String?> answers; // questionIndex -> selected letter
  final int remainingSeconds;
  final bool isFinished;
  final ExamResult? result;

  const ExamSessionState({
    required this.examId,
    required this.questions,
    this.currentIndex = 0,
    this.answers = const {},
    required this.remainingSeconds,
    this.isFinished = false,
    this.result,
  });

  ApiQuestion get currentQuestion => questions[currentIndex];
  int get total => questions.length;
  bool get isLastQuestion => currentIndex == total - 1;

  ExamSessionState copyWith({
    int? currentIndex,
    Map<int, String?>? answers,
    int? remainingSeconds,
    bool? isFinished,
    ExamResult? result,
  }) {
    return ExamSessionState(
      examId: examId,
      questions: questions,
      currentIndex: currentIndex ?? this.currentIndex,
      answers: answers ?? this.answers,
      remainingSeconds: remainingSeconds ?? this.remainingSeconds,
      isFinished: isFinished ?? this.isFinished,
      result: result ?? this.result,
    );
  }
}

final examSessionProvider =
    AsyncNotifierProvider<ExamSessionNotifier, ExamSessionState>(
        ExamSessionNotifier.new);

class ExamSessionNotifier extends AsyncNotifier<ExamSessionState> {
  Timer? _timer;

  @override
  Future<ExamSessionState> build() async {
    ref.onDispose(() => _timer?.cancel());
    final started = await ref.read(examRepositoryProvider).start();
    _startTimer();
    return ExamSessionState(
      examId: started.examId,
      questions: started.questions,
      remainingSeconds: started.timeLimitMinutes * 60,
    );
  }

  void _startTimer() {
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      final current = state.valueOrNull;
      if (current == null || current.isFinished) return;
      final remaining = current.remainingSeconds - 1;
      if (remaining <= 0) {
        _timer?.cancel();
        finish();
        return;
      }
      state = AsyncData(current.copyWith(remainingSeconds: remaining));
    });
  }

  void selectAnswer(String letter) {
    final current = state.valueOrNull;
    if (current == null) return;
    final answers = Map<int, String?>.from(current.answers);
    answers[current.currentIndex] = letter;
    state = AsyncData(current.copyWith(answers: answers));
  }

  void next() {
    final current = state.valueOrNull;
    if (current == null || current.currentIndex >= current.total - 1) return;
    state = AsyncData(current.copyWith(currentIndex: current.currentIndex + 1));
  }

  void previous() {
    final current = state.valueOrNull;
    if (current == null || current.currentIndex <= 0) return;
    state = AsyncData(current.copyWith(currentIndex: current.currentIndex - 1));
  }

  void jumpTo(int index) {
    final current = state.valueOrNull;
    if (current == null) return;
    state = AsyncData(current.copyWith(currentIndex: index));
  }

  Future<ExamResult> finish() async {
    _timer?.cancel();
    final current = state.valueOrNull!;
    final answersPayload = <String, String>{};
    for (int i = 0; i < current.questions.length; i++) {
      final letter = current.answers[i];
      if (letter != null) {
        answersPayload[current.questions[i].id.toString()] = letter;
      }
    }

    final result = await ref.read(examRepositoryProvider).submit(
          examId: current.examId,
          answers: answersPayload,
        );

    state = AsyncData(current.copyWith(isFinished: true, result: result));

    // Server already awarded points; just refresh client-side caches.
    await ref.read(pointsBalanceProvider.notifier).refresh();
    await ref.read(achievementsProvider.notifier).refresh();

    return result;
  }
}
