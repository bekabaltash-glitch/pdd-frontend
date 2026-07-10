import 'package:flutter/material.dart';
import '../../../../shared/widgets/app_card.dart';

class StatSummaryCards extends StatelessWidget {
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
  Widget build(BuildContext context) {
    final items = [
      ('Өтілген тесттер', '$testsCompleted'),
      ('Орташа балл', '${averageScore.toStringAsFixed(0)}/40'),
      ('Қателер', '$totalErrors'),
      ('Дұрыс %', '${correctPercent.toStringAsFixed(0)}%'),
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
