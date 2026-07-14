import 'package:flutter/material.dart';
import '../../../../shared/widgets/app_button.dart';

class TestNavigationBar extends StatelessWidget {
  final bool canGoBack;
  final bool isLast;
  final bool isKazakh;
  final VoidCallback onPrevious;
  final VoidCallback onNext;
  final VoidCallback onOpenGrid;

  const TestNavigationBar({
    super.key,
    required this.canGoBack,
    required this.isLast,
    required this.isKazakh,
    required this.onPrevious,
    required this.onNext,
    required this.onOpenGrid,
  });

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            if (canGoBack)
              IconButton(
                icon: const Icon(Icons.arrow_back_rounded),
                onPressed: onPrevious,
              ),
            IconButton(
              icon: const Icon(Icons.grid_view_rounded),
              onPressed: onOpenGrid,
            ),
            const SizedBox(width: 8),
            Expanded(
              child: AppButton(
                label: isLast
                    ? (isKazakh ? 'Аяқтау' : 'Завершить')
                    : (isKazakh ? 'Келесі' : 'Далее'),
                onPressed: onNext,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class QuestionNavigatorSheet extends StatelessWidget {
  final int total;
  final int currentIndex;
  final Map<int, int?> answers;
  final ValueChanged<int> onSelect;

  const QuestionNavigatorSheet({
    super.key,
    required this.total,
    required this.currentIndex,
    required this.answers,
    required this.onSelect,
  });

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Wrap(
        spacing: 8,
        runSpacing: 8,
        children: List.generate(total, (i) {
          final answered = answers[i] != null;
          final isCurrent = i == currentIndex;
          return InkWell(
            onTap: () {
              onSelect(i);
              Navigator.of(context).pop();
            },
            borderRadius: BorderRadius.circular(8),
            child: Container(
              width: 40,
              height: 40,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: answered ? scheme.primary : scheme.surfaceContainerHighest,
                borderRadius: BorderRadius.circular(8),
                border: isCurrent
                    ? Border.all(color: scheme.primary, width: 2)
                    : null,
              ),
              child: Text(
                '${i + 1}',
                style: TextStyle(
                  color: answered ? Colors.white : null,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          );
        }),
      ),
    );
  }
}