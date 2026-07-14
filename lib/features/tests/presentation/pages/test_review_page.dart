import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/providers/locale_provider.dart';
import '../../domain/entities/question_entity.dart';
import '../../domain/entities/test_result_entity.dart';
import '../providers/tests_list_provider.dart';

class TestReviewPage extends ConsumerWidget {
  final TestResultEntity result;

  const TestReviewPage({super.key, required this.result});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isKazakh = ref.watch(localeProvider).languageCode == 'kk';
    return Scaffold(
      appBar: AppBar(title: Text(isKazakh ? 'Қателерді қарау' : 'Просмотр ошибок')),
      body: FutureBuilder<List<QuestionEntity>>(
        future: ref.read(testRepositoryProvider).getQuestions(result.categoryId),
        builder: (context, snapshot) {
          if (!snapshot.hasData) {
            return const Center(child: CircularProgressIndicator());
          }
          final questions = snapshot.data!;
          return ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: questions.length,
            itemBuilder: (context, i) {
              final q = questions[i];
              final text = isKazakh ? q.textKk : q.textRu;
              final correctAnswer = isKazakh
                  ? q.answers[q.correctIndex].textKk
                  : q.answers[q.correctIndex].textRu;
              final explanation = isKazakh ? q.explanationKk : q.explanationRu;
              return ExpansionTile(
                title: Text('${i + 1}. $text'),
                children: [
                  Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          (isKazakh ? 'Дұрыс жауап: ' : 'Правильный ответ: ') + correctAnswer,
                          style: const TextStyle(
                              color: Colors.green, fontWeight: FontWeight.w600),
                        ),
                        if (explanation.isNotEmpty) ...[
                          const SizedBox(height: 8),
                          Text(explanation),
                        ],
                      ],
                    ),
                  ),
                ],
              );
            },
          );
        },
      ),
    );
  }
}