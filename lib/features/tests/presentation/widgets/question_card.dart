import 'package:flutter/material.dart';
import '../../domain/entities/question_entity.dart';

class QuestionCard extends StatelessWidget {
  final QuestionEntity question;

  const QuestionCard({super.key, required this.question});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (question.imageUrl != null) ...[
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: Image.network(question.imageUrl!, fit: BoxFit.cover),
          ),
          const SizedBox(height: 16),
        ],
        Text(question.textKk, style: Theme.of(context).textTheme.titleLarge),
      ],
    );
  }
}

enum AnswerTileState { normal, selected, correct, wrong }

class AnswerOptionTile extends StatelessWidget {
  final String text;
  final AnswerTileState tileState;
  final VoidCallback? onTap;

  const AnswerOptionTile({
    super.key,
    required this.text,
    required this.tileState,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    Color border = scheme.outline;
    Color? bg;
    if (tileState == AnswerTileState.selected) {
      border = scheme.primary;
      bg = scheme.primary.withOpacity(0.08);
    } else if (tileState == AnswerTileState.correct) {
      border = Colors.green;
      bg = Colors.green.withOpacity(0.08);
    } else if (tileState == AnswerTileState.wrong) {
      border = Colors.red;
      bg = Colors.red.withOpacity(0.08);
    }

    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: bg ?? scheme.surface,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: border,
              width: tileState == AnswerTileState.normal ? 1 : 2,
            ),
          ),
          child: Text(text),
        ),
      ),
    );
  }
}
