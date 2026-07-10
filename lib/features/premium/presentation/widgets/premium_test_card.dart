import 'package:flutter/material.dart';
import '../../../../core/theme/app_radius.dart';
import '../../../../shared/widgets/app_button.dart';
import '../../../tests/domain/entities/category_entity.dart';

class PremiumTestCard extends StatelessWidget {
  final CategoryEntity category;
  final bool isUnlocked;
  final VoidCallback onOpen;

  const PremiumTestCard({
    super.key,
    required this.category,
    required this.isUnlocked,
    required this.onOpen,
  });

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: scheme.surface,
        borderRadius: BorderRadius.circular(AppRadius.lg),
        border: Border.all(color: scheme.outline),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                decoration: BoxDecoration(
                  color: Colors.amber.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(AppRadius.full),
                ),
                child: const Text('Премиум',
                    style: TextStyle(fontSize: 11, fontWeight: FontWeight.w700)),
              ),
              const Spacer(),
              if (!isUnlocked)
                Text('🔒 ${category.pricePoints} Жол балы',
                    style: Theme.of(context).textTheme.labelMedium),
            ],
          ),
          const SizedBox(height: 8),
          Text(category.nameKk, style: Theme.of(context).textTheme.titleLarge),
          const SizedBox(height: 4),
          Text('${category.questionCount} сұрақ',
              style: Theme.of(context).textTheme.bodyMedium),
          const SizedBox(height: 12),
          AppButton(
            label: isUnlocked ? 'Ашылған — өту' : 'Ашу',
            onPressed: onOpen,
          ),
        ],
      ),
    );
  }
}
