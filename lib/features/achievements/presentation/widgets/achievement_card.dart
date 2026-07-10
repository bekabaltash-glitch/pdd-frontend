import 'package:flutter/material.dart';
import '../../../../shared/widgets/app_card.dart';
import '../../domain/entities/achievement_entity.dart';

class AchievementCard extends StatelessWidget {
  final AchievementEntity achievement;

  const AchievementCard({super.key, required this.achievement});

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(
            achievement.unlocked
                ? Icons.emoji_events_rounded
                : Icons.emoji_events_outlined,
            size: 40,
            color: achievement.unlocked ? Colors.amber : scheme.outline,
          ),
          const SizedBox(height: 8),
          Text(achievement.titleKk, style: Theme.of(context).textTheme.titleLarge),
          const SizedBox(height: 4),
          Text(
            achievement.descriptionKk,
            style: Theme.of(context).textTheme.bodyMedium,
          ),
          const SizedBox(height: 8),
          Text(
            '+${achievement.reward} Жол балы',
            style: Theme.of(context)
                .textTheme
                .labelMedium
                ?.copyWith(color: scheme.primary),
          ),
        ],
      ),
    );
  }
}
