import 'package:flutter/material.dart';
import '../../../../shared/widgets/app_card.dart';
import '../../domain/entities/category_entity.dart';

class CategoryCard extends StatelessWidget {
  final CategoryEntity category;
  final bool isUnlocked;
  final double completion; // 0..1
  final VoidCallback onTap;

  const CategoryCard({
    super.key,
    required this.category,
    required this.isUnlocked,
    required this.completion,
    required this.onTap,
  });

  bool get _locked => category.isPremium && !isUnlocked;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: AppCard(
        onTap: onTap,
        child: Row(
          children: [
            Container(
              width: 48,
              height: 48,
              decoration: BoxDecoration(
                color: scheme.primary.withOpacity(0.12),
                shape: BoxShape.circle,
              ),
              alignment: Alignment.center,
              child: Icon(Icons.rule_folder_outlined, color: scheme.primary),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(category.nameKk, style: Theme.of(context).textTheme.titleLarge),
                  const SizedBox(height: 4),
                  Text(
                    '${category.questionCount} сұрақ • ${(completion * 100).round()}% өтілді',
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                  const SizedBox(height: 6),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(4),
                    child: LinearProgressIndicator(
                      value: completion,
                      minHeight: 6,
                      backgroundColor: scheme.surfaceContainerHighest,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 8),
            _locked
                ? Column(
                    children: [
                      const Icon(Icons.lock_rounded),
                      Text('${category.pricePoints}',
                          style: Theme.of(context).textTheme.labelMedium),
                    ],
                  )
                : const Icon(Icons.chevron_right_rounded),
          ],
        ),
      ),
    );
  }
}
