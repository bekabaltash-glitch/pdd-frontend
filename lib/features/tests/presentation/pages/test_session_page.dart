import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../domain/entities/test_session_entity.dart';
import '../providers/test_session_provider.dart';
import '../widgets/question_card.dart';
import '../widgets/test_navigation_bar.dart';
import '../widgets/test_progress_header.dart';
import '../../../../core/providers/locale_provider.dart';

class TestSessionPage extends ConsumerWidget {
  final String categoryId;
  final TestMode mode;

  const TestSessionPage({
    super.key,
    required this.categoryId,
    required this.mode,
  });

  Future<bool> _confirmExit(BuildContext context) async {
    final result = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Тестті тоқтату керек пе?'),
        content: const Text('Прогресс сақталады, бірақ тест аяқталмайды.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: const Text('Жоқ'),
          ),
          TextButton(
            onPressed: () => Navigator.of(context).pop(true),
            child: const Text('Иә'),
          ),
        ],
      ),
    );
    return result ?? false;
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final arg = (categoryId: categoryId, mode: mode);
    final asyncState = ref.watch(testSessionProvider(arg));
    final notifier = ref.read(testSessionProvider(arg).notifier);
    final isKazakh = ref.watch(localeProvider).languageCode == 'kk';
    

    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, _) async {
        if (didPop) return;
        final shouldExit = await _confirmExit(context);
        if (shouldExit && context.mounted) context.pop();
      },
      child: Scaffold(
        body: SafeArea(
          child: asyncState.when(
            loading: () => const Center(child: CircularProgressIndicator()),
            error: (e, st) => Center(child: Text('Қате: $e')),
            data: (data) {
              final session = data.session;
              final question = data.currentQuestion;
              final selected = session.answers[session.currentIndex];
              final isDemo = mode == TestMode.demo;

              return Column(
                children: [
                  TestProgressHeader(
                    current: session.currentIndex,
                    total: data.total,
                    remainingSeconds:
                        isDemo ? null : session.remainingSeconds,
                  ),
                  Expanded(
                    child: SingleChildScrollView(
                      padding: const EdgeInsets.all(24),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          QuestionCard(question: question),
                          const SizedBox(height: 20),
                          ...List.generate(question.answers.length, (i) {
                            final answer = question.answers[i];
                            AnswerTileState tileState = AnswerTileState.normal;
                            if (isDemo && selected != null) {
                              if (i == question.correctIndex) {
                                tileState = AnswerTileState.correct;
                              } else if (i == selected) {
                                tileState = AnswerTileState.wrong;
                              }
                            } else if (i == selected) {
                              tileState = AnswerTileState.selected;
                            }
                            return AnswerOptionTile(
                              text: isKazakh ? answer.textKk : answer.textRu,
                              tileState: tileState,
                              onTap: () => notifier.selectAnswer(i),
                            );
                          }),
                        ],
                      ),
                    ),
                  ),
                  TestNavigationBar(
                    canGoBack: session.currentIndex > 0 && isDemo,
                    isLast: data.isLastQuestion,
                    isKazakh: isKazakh,
                    onPrevious: notifier.previous,
                    onOpenGrid: () => showModalBottomSheet(
                      context: context,
                      builder: (context) => QuestionNavigatorSheet(
                        total: data.total,
                        currentIndex: session.currentIndex,
                        answers: session.answers,
                        onSelect: notifier.jumpTo,
                      ),
                    ),
                    onNext: () async {
                      if (data.isLastQuestion) {
                        final result = await notifier.finish();
                        if (context.mounted) {
                          context.pushReplacement(
                              '/tests/result/${result.sessionId}',
                              extra: result);
                        }
                      } else {
                        notifier.next();
                      }
                    },
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}
