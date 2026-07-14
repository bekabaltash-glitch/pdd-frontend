import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/providers/locale_provider.dart';
import '../../../../shared/widgets/app_card.dart';
import '../../domain/entities/category_entity.dart';

class CategoryCard extends ConsumerWidget {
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
  Widget build(BuildContext context, WidgetRef ref) {
    final isKazakh = ref.watch(localeProvider).languageCode == 'kk';
    final scheme = Theme.of(context).colorScheme;
    final name = isKazakh ? category.nameKk : category.nameRu;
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
                  Text(name, style: Theme.of(context).textTheme.titleLarge),
                  const SizedBox(height: 4),
                  Text(
                    isKazakh
                        ? '${category.questionCount} сұрақ • ${(completion * 100).round()}% өтілді'
                        : '${category.questionCount} вопросов • ${(completion * 100).round()}% пройдено',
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