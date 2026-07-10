import 'package:flutter/material.dart';
import '../../../tests/domain/entities/category_entity.dart';
import '../../../tests/domain/entities/test_result_entity.dart';

class StatRecentTestsList extends StatelessWidget {
  final List<TestResultEntity> recent;

  const StatRecentTestsList({super.key, required this.recent});

  @override
  Widget build(BuildContext context) {
    if (recent.isEmpty) {
      return Text(
        'Тарих бос',
        style: Theme.of(context).textTheme.bodyMedium,
      );
    }
    return Column(
      children: recent.map((r) {
        final cat = CategoryEntity.mockCategories.firstWhere(
          (c) => c.id == r.categoryId,
          orElse: () => CategoryEntity.mockCategories.first,
        );
        return ListTile(
          contentPadding: EdgeInsets.zero,
          leading: Icon(
            r.isPass ? Icons.check_circle_rounded : Icons.cancel_rounded,
            color: r.isPass ? Colors.green : Colors.red,
          ),
          title: Text(cat.nameKk),
          subtitle: Text('${r.completedAt.day}.${r.completedAt.month}.${r.completedAt.year}'),
          trailing: Text('${r.correctCount}/${r.totalQuestions}'),
        );
      }).toList(),
    );
  }
}
