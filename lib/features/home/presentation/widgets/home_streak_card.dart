import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/providers/locale_provider.dart';
import '../../../../shared/widgets/app_card.dart';

class HomeStreakCard extends ConsumerWidget {
  final int streakDays;

  const HomeStreakCard({super.key, required this.streakDays});

  int get _nextMilestone {
    if (streakDays < 3) return 3;
    if (streakDays < 7) return 7;
    return 30;
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isKazakh = ref.watch(localeProvider).languageCode == 'kk';
    return AppCard(
      child: Row(
        children: [
          const Text('🔥', style: TextStyle(fontSize: 28)),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  isKazakh ? '$streakDays күн қатарынан' : '$streakDays дней подряд',
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                const SizedBox(height: 4),
                ClipRRect(
                  borderRadius: BorderRadius.circular(4),
                  child: LinearProgressIndicator(
                    value: (streakDays / _nextMilestone).clamp(0.0, 1.0),
                    minHeight: 6,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  isKazakh ? 'Келесі белес: $_nextMilestone күн' : 'Следующая цель: $_nextMilestone дней',
                  style: Theme.of(context).textTheme.bodySmall,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}