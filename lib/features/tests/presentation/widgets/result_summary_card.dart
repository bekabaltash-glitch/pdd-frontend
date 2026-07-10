import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../../../shared/widgets/app_card.dart';
import '../../domain/entities/test_result_entity.dart';

class ResultSummaryCard extends StatelessWidget {
  final TestResultEntity result;

  const ResultSummaryCard({super.key, required this.result});

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return AppCard(
      child: Column(
        children: [
          TweenAnimationBuilder<int>(
            tween: IntTween(begin: 0, end: result.correctCount),
            duration: const Duration(milliseconds: 1500),
            builder: (context, value, _) => Text(
              '$value/${result.totalQuestions}',
              style: Theme.of(context).textTheme.displayLarge,
            ),
          ),
          const SizedBox(height: 8),
          if (result.mode.name == 'exam')
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
              decoration: BoxDecoration(
                color: result.isPass
                    ? Colors.green.withOpacity(0.15)
                    : Colors.red.withOpacity(0.15),
                borderRadius: BorderRadius.circular(999),
              ),
              child: Text(
                result.isPass ? 'ӨТТІ' : 'ӨТПЕДІ',
                style: TextStyle(
                  color: result.isPass ? Colors.green : Colors.red,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              _stat('Дұрыс', result.correctCount, Colors.green),
              _stat('Қате', result.wrongCount, Colors.red),
              _stat('Өткізілді', result.skippedCount, scheme.outline),
            ],
          ),
          if (result.pointsEarned > 0) ...[
            const SizedBox(height: 16),
            Text(
              '+${result.pointsEarned} Жол балы',
              style: TextStyle(color: scheme.primary, fontWeight: FontWeight.w700),
            ),
          ],
        ],
      ),
    ).animate().fadeIn(duration: 400.ms);
  }

  Widget _stat(String label, int value, Color color) {
    return Column(
      children: [
        Text('$value',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.w700, color: color)),
        Text(label),
      ],
    );
  }
}
