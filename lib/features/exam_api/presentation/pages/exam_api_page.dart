import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/providers/locale_provider.dart';
import '../../domain/entities/api_question.dart';
import '../providers/exam_session_provider.dart';

class ExamApiPage extends ConsumerWidget {
  const ExamApiPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final asyncState = ref.watch(examSessionProvider);
    final notifier = ref.read(examSessionProvider.notifier);
    final isKazakh = ref.watch(localeProvider).languageCode == 'kk';

    return Scaffold(
      body: SafeArea(
        child: asyncState.when(
          loading: () => const Center(child: CircularProgressIndicator()),
          error: (e, st) => Center(child: Text('Қате: $e')),
          data: (data) {
            if (data.isFinished && data.result != null) {
              return _ExamResultView(result: data.result!, questions: data.questions);
            }

            final q = data.currentQuestion;
            final selected = data.answers[data.currentIndex];
            final options = isKazakh ? q.optionsKk() : q.optionsRu();
            final letters = ['a', 'b', 'c', 'd'];

            return Column(
              children: [
                Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text('Сұрақ ${data.currentIndex + 1}/${data.total}',
                              style: Theme.of(context).textTheme.titleLarge),
                          _Timer(seconds: data.remainingSeconds),
                        ],
                      ),
                      const SizedBox(height: 8),
                      ClipRRect(
                        borderRadius: BorderRadius.circular(4),
                        child: LinearProgressIndicator(
                          value: (data.currentIndex + 1) / data.total,
                          minHeight: 6,
                        ),
                      ),
                    ],
                  ),
                ),
                Expanded(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.all(24),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(isKazakh ? q.textKk : q.textRu,
                            style: Theme.of(context).textTheme.titleLarge),
                        const SizedBox(height: 20),
                        ...List.generate(4, (i) {
                          final letter = letters[i];
                          final isSelected = selected == letter;
                          return Padding(
                            padding: const EdgeInsets.only(bottom: 10),
                            child: InkWell(
                              borderRadius: BorderRadius.circular(12),
                              onTap: () => notifier.selectAnswer(letter),
                              child: Container(
                                padding: const EdgeInsets.all(14),
                                decoration: BoxDecoration(
                                  color: isSelected
                                      ? Theme.of(context).colorScheme.primary.withOpacity(0.08)
                                      : Theme.of(context).colorScheme.surface,
                                  borderRadius: BorderRadius.circular(12),
                                  border: Border.all(
                                    color: isSelected
                                        ? Theme.of(context).colorScheme.primary
                                        : Theme.of(context).colorScheme.outline,
                                    width: isSelected ? 2 : 1,
                                  ),
                                ),
                                child: Text(options[i]),
                              ),
                            ),
                          );
                        }),
                      ],
                    ),
                  ),
                ),
                SafeArea(
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Row(
                      children: [
                        if (data.currentIndex > 0)
                          IconButton(
                            icon: const Icon(Icons.arrow_back_rounded),
                            onPressed: notifier.previous,
                          ),
                        IconButton(
                          icon: const Icon(Icons.grid_view_rounded),
                          onPressed: () => showModalBottomSheet(
                            context: context,
                            builder: (context) => _QuestionGrid(
                              total: data.total,
                              currentIndex: data.currentIndex,
                              answers: data.answers,
                              onSelect: notifier.jumpTo,
                            ),
                          ),
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: FilledButton(
                            style: FilledButton.styleFrom(
                              minimumSize: const Size(double.infinity, 56),
                            ),
                            onPressed: () async {
                              if (data.isLastQuestion) {
                                await notifier.finish();
                              } else {
                                notifier.next();
                              }
                            },
                            child: Text(data.isLastQuestion ? 'Аяқтау' : 'Келесі'),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}

class _Timer extends StatelessWidget {
  final int seconds;
  const _Timer({required this.seconds});

  @override
  Widget build(BuildContext context) {
    final m = seconds ~/ 60;
    final s = seconds % 60;
    final isLow = seconds < 5 * 60;
    return Text(
      '${m.toString().padLeft(2, '0')}:${s.toString().padLeft(2, '0')}',
      style: Theme.of(context).textTheme.titleLarge?.copyWith(
            color: isLow ? Theme.of(context).colorScheme.error : null,
            fontWeight: FontWeight.w700,
          ),
    );
  }
}

class _QuestionGrid extends StatelessWidget {
  final int total;
  final int currentIndex;
  final Map<int, String?> answers;
  final ValueChanged<int> onSelect;

  const _QuestionGrid({
    required this.total,
    required this.currentIndex,
    required this.answers,
    required this.onSelect,
  });

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Wrap(
        spacing: 8,
        runSpacing: 8,
        children: List.generate(total, (i) {
          final answered = answers[i] != null;
          return InkWell(
            onTap: () {
              onSelect(i);
              Navigator.of(context).pop();
            },
            borderRadius: BorderRadius.circular(8),
            child: Container(
              width: 40,
              height: 40,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: answered ? scheme.primary : scheme.surfaceContainerHighest,
                borderRadius: BorderRadius.circular(8),
                border: i == currentIndex ? Border.all(color: scheme.primary, width: 2) : null,
              ),
              child: Text('${i + 1}', style: TextStyle(color: answered ? Colors.white : null)),
            ),
          );
        }),
      ),
    );
  }
}

class _ExamResultView extends StatelessWidget {
  final dynamic result; // ExamResult
  final List<ApiQuestion> questions;

  const _ExamResultView({required this.result, required this.questions});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const SizedBox(height: 24),
          Center(
            child: Text('${result.score}/${result.total}',
                style: Theme.of(context).textTheme.displayLarge),
          ),
          const SizedBox(height: 12),
          Center(
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
              decoration: BoxDecoration(
                color: result.passed
                    ? Colors.green.withOpacity(0.15)
                    : Colors.red.withOpacity(0.15),
                borderRadius: BorderRadius.circular(999),
              ),
              child: Text(
                result.passed ? 'ӨТТІ' : 'ӨТПЕДІ',
                style: TextStyle(
                  color: result.passed ? Colors.green : Colors.red,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ),
          if (result.pointsEarned > 0) ...[
            const SizedBox(height: 12),
            Center(child: Text('+${result.pointsEarned} Жол балы')),
          ],
          const SizedBox(height: 32),
          FilledButton(
            onPressed: () => context.go('/home'),
            style: FilledButton.styleFrom(minimumSize: const Size(double.infinity, 56)),
            child: const Text('Басты бетке'),
          ),
        ],
      ),
    );
  }
}
