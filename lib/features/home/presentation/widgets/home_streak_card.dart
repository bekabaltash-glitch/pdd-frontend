import 'package:flutter/material.dart';
import '../../../../shared/widgets/app_card.dart';

class HomeStreakCard extends StatelessWidget {
  final int streakDays;

  const HomeStreakCard({super.key, required this.streakDays});

  int get _nextMilestone {
    if (streakDays < 3) return 3;
    if (streakDays < 7) return 7;
    return 30;
  }

  @override
  Widget build(BuildContext context) {
    return AppCard(
      child: Row(
        children: [
          const Text('🔥', style: TextStyle(fontSize: 28)),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('$streakDays күн қатарынан',
                    style: Theme.of(context).textTheme.titleLarge),
                const SizedBox(height: 4),
                ClipRRect(
                  borderRadius: BorderRadius.circular(4),
                  child: LinearProgressIndicator(
                    value: (streakDays / _nextMilestone).clamp(0.0, 1.0),
                    minHeight: 6,
                  ),
                ),
                const SizedBox(height: 4),
                Text('Келесі белес: $_nextMilestone күн',
                    style: Theme.of(context).textTheme.bodySmall),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
