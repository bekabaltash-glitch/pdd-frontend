import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../../shared/widgets/app_card.dart';
import '../../../tests/domain/entities/category_entity.dart';
import '../../../tests/domain/entities/test_result_entity.dart';

class HomeContinueCard extends StatelessWidget {
  final TestResultEntity? lastResult;

  const HomeContinueCard({super.key, this.lastResult});

  @override
  Widget build(BuildContext context) {
    final categoryId = lastResult?.categoryId ?? CategoryEntity.mockCategories.first.id;
    final category = CategoryEntity.mockCategories.firstWhere(
      (c) => c.id == categoryId,
      orElse: () => CategoryEntity.mockCategories.first,
    );

    return AppCard(
      onTap: () => context.push('/tests/session/${category.id}?mode=demo'),
      child: Row(
        children: [
          Icon(Icons.play_circle_fill_rounded,
              size: 40, color: Theme.of(context).colorScheme.primary),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  lastResult != null ? 'Жалғастыру' : 'Ұсынылған санат',
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                Text(category.nameKk, style: Theme.of(context).textTheme.bodyMedium),
              ],
            ),
          ),
          const Icon(Icons.chevron_right_rounded),
        ],
      ),
    );
  }
}
