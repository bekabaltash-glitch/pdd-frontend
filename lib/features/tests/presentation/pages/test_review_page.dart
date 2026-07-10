import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../domain/entities/question_entity.dart';
import '../../domain/entities/test_result_entity.dart';
import '../providers/tests_list_provider.dart';

class TestReviewPage extends ConsumerWidget {
  final TestResultEntity result;

  const TestReviewPage({super.key, required this.result});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      appBar: AppBar(title: const Text('Қателерді қарау')),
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
              return ExpansionTile(
                title: Text('${i + 1}. ${q.textKk}'),
                children: [
                  Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Дұрыс жауап: ${q.answers[q.correctIndex].textKk}',
                          style: const TextStyle(
                              color: Colors.green, fontWeight: FontWeight.w600),
                        ),
                        if (q.explanationKk.isNotEmpty) ...[
                          const SizedBox(height: 8),
                          Text(q.explanationKk),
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
