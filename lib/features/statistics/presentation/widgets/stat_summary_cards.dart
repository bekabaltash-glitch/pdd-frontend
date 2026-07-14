import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/providers/locale_provider.dart';
import '../../../../shared/widgets/app_card.dart';

class StatSummaryCards extends ConsumerWidget {
  final int testsCompleted;
  final double averageScore;
  final int totalErrors;
  final double correctPercent;

  const StatSummaryCards({
    super.key,
    required this.testsCompleted,
    required this.averageScore,
    required this.totalErrors,
    required this.correctPercent,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isKazakh = ref.watch(localeProvider).languageCode == 'kk';
    final items = [
      (isKazakh ? 'Өтілген тесттер' : 'Пройдено тестов', '$testsCompleted'),
      (isKazakh ? 'Орташа балл' : 'Средний балл', '${averageScore.toStringAsFixed(0)}/40'),
      (isKazakh ? 'Қателер' : 'Ошибки', '$totalErrors'),
      (isKazakh ? 'Дұрыс %' : 'Правильно %', '${correctPercent.toStringAsFixed(0)}%'),
    ];
    return GridView.count(
      crossAxisCount: 2,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      mainAxisSpacing: 12,
      crossAxisSpacing: 12,
      childAspectRatio: 1.8,
      children: items
          .map((item) => AppCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(item.$2, style: Theme.of(context).textTheme.headlineMedium),
                    Text(item.$1, style: Theme.of(context).textTheme.bodyMedium),
                  ],
                ),
              ))
          .toList(),
    );
  }
}