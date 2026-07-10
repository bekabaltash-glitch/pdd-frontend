import 'package:flutter/material.dart';
import '../../../../shared/widgets/app_card.dart';

class HomePointsBanner extends StatelessWidget {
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
  Widget build(BuildContext context) {
    final remaining = (nextTarget - balance).clamp(0, nextTarget);
    final ratio = (balance / nextTarget).clamp(0.0, 1.0);
    return AppCard(
      onTap: onTap,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('🪙 $balance Жол балы', style: Theme.of(context).textTheme.headlineMedium),
          const SizedBox(height: 4),
          Text(
            remaining > 0
                ? 'Толық базаға $remaining балл қалды'
                : 'Барлық санаттар қолжетімді!',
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
