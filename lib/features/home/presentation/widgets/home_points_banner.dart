import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/providers/locale_provider.dart';
import '../../../../shared/widgets/app_card.dart';

class HomePointsBanner extends ConsumerWidget {
  final int balance;
  final int nextTarget;
  final VoidCallback onTap;

  const HomePointsBanner({
    super.key,
    required this.balance,
    required this.nextTarget,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isKazakh = ref.watch(localeProvider).languageCode == 'kk';
    final remaining = (nextTarget - balance).clamp(0, nextTarget);
    final ratio = (balance / nextTarget).clamp(0.0, 1.0);
    return AppCard(
      onTap: onTap,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            isKazakh ? '🪙 $balance Жол балы' : '🪙 $balance баллов',
            style: Theme.of(context).textTheme.headlineMedium,
          ),
          const SizedBox(height: 4),
          Text(
            remaining > 0
                ? (isKazakh
                    ? 'Толық базаға $remaining балл қалды'
                    : 'До полной базы осталось $remaining баллов')
                : (isKazakh
                    ? 'Барлық санаттар қолжетімді!'
                    : 'Все категории доступны!'),
            style: Theme.of(context).textTheme.bodyMedium,
          ),
          const SizedBox(height: 8),
          ClipRRect(
            borderRadius: BorderRadius.circular(4),
            child: LinearProgressIndicator(value: ratio, minHeight: 6),
          ),
        ],
      ),
    );
  }
}