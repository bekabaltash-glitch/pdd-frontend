import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/providers/locale_provider.dart';
import '../../../../shared/widgets/app_card.dart';
import '../../domain/entities/test_result_entity.dart';

class ResultSummaryCard extends ConsumerWidget {
  final TestResultEntity result;

  const ResultSummaryCard({super.key, required this.result});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isKazakh = ref.watch(localeProvider).languageCode == 'kk';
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
                result.isPass
                    ? (isKazakh ? 'ӨТТІ' : 'СДАЛ')
                    : (isKazakh ? 'ӨТПЕДІ' : 'НЕ СДАЛ'),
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
              _stat(context, isKazakh ? 'Дұрыс' : 'Верно', result.correctCount, Colors.green),
              _stat(context, isKazakh ? 'Қате' : 'Неверно', result.wrongCount, Colors.red),
              _stat(context, isKazakh ? 'Өткізілді' : 'Пропущено', result.skippedCount, scheme.outline),
            ],
          ),
          if (result.pointsEarned > 0) ...[
            const SizedBox(height: 16),
            Text(
              isKazakh ? '+${result.pointsEarned} Жол балы' : '+${result.pointsEarned} баллов',
              style: TextStyle(color: scheme.primary, fontWeight: FontWeight.w700),
            ),
          ],
        ],
      ),
    ).animate().fadeIn(duration: 400.ms);
  }

  Widget _stat(BuildContext context, String label, int value, Color color) {
    return Column(
      children: [
        Text('$value',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.w700, color: color)),
        Text(label),
      ],
    );
  }
}