import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/providers/locale_provider.dart';
import '../../../tests/domain/entities/category_entity.dart';
import '../../../tests/domain/entities/test_result_entity.dart';

class StatRecentTestsList extends ConsumerWidget {
  final List<TestResultEntity> recent;

  const StatRecentTestsList({super.key, required this.recent});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isKazakh = ref.watch(localeProvider).languageCode == 'kk';
    if (recent.isEmpty) {
      return Text(
        isKazakh ? 'Тарих бос' : 'История пуста',
        style: Theme.of(context).textTheme.bodyMedium,
      );
    }
    return Column(
      children: recent.map((r) {
        final cat = CategoryEntity.mockCategories.firstWhere(
          (c) => c.id == r.categoryId,
          orElse: () => CategoryEntity.mockCategories.first,
        );
        final name = isKazakh ? cat.nameKk : cat.nameRu;
        return ListTile(
          contentPadding: EdgeInsets.zero,
          leading: Icon(
            r.isPass ? Icons.check_circle_rounded : Icons.cancel_rounded,
            color: r.isPass ? Colors.green : Colors.red,
          ),
          title: Text(name),
          subtitle: Text('${r.completedAt.day}.${r.completedAt.month}.${r.completedAt.year}'),
          trailing: Text('${r.correctCount}/${r.totalQuestions}'),
        );
      }).toList(),
    );
  }
}