import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../../shared/widgets/app_card.dart';

class HomeQuickActions extends StatelessWidget {
  const HomeQuickActions({super.key});

  @override
  Widget build(BuildContext context) {
    final items = [
      (Icons.quiz_rounded, 'Тест тапсыру (backend)', '/exam-api'),
      (Icons.assignment_outlined, 'Тест тапсыру (демо)', '/tests'),
      (Icons.emoji_events_rounded, 'Жетістіктер', '/achievements'),
      (Icons.add_card_rounded, 'Балл сатып алу', '/points/buy'),
    ];
    return GridView.count(
      crossAxisCount: 2,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      mainAxisSpacing: 12,
      crossAxisSpacing: 12,
      childAspectRatio: 1.6,
      children: items
          .map((item) => AppCard(
                onTap: () => context.push(item.$3),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(item.$1, color: Theme.of(context).colorScheme.primary),
                    const SizedBox(height: 8),
                    Text(item.$2, style: Theme.of(context).textTheme.titleLarge),
                  ],
                ),
              ))
          .toList(),
    );
  }
}
