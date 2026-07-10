import 'package:flutter/material.dart';
import '../../../tests/domain/entities/category_entity.dart';

class StatWeakCategories extends StatelessWidget {
  final Map<String, double> weakCategories; // categoryId -> error ratio

  const StatWeakCategories({super.key, required this.weakCategories});

  @override
  Widget build(BuildContext context) {
    if (weakCategories.isEmpty) {
      return Text(
        'Деректер жоқ — алдымен тест тапсырыңыз',
        style: Theme.of(context).textTheme.bodyMedium,
      );
    }
    final entries = weakCategories.entries.toList()
      ..sort((a, b) => b.value.compareTo(a.value));

    return Column(
      children: entries.take(3).map((e) {
        final cat = CategoryEntity.mockCategories.firstWhere((c) => c.id == e.key);
        return Padding(
          padding: const EdgeInsets.only(bottom: 12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(cat.nameKk, style: Theme.of(context).textTheme.titleLarge),
                  Text('${(e.value * 100).round()}% қате',
                      style: const TextStyle(color: Colors.red)),
                ],
              ),
              const SizedBox(height: 4),
              ClipRRect(
                borderRadius: BorderRadius.circular(4),
                child: LinearProgressIndicator(
                  value: e.value,
                  minHeight: 6,
                  color: Colors.red,
                  backgroundColor: Colors.red.withOpacity(0.1),
                ),
              ),
            ],
          ),
        );
      }).toList(),
    );
  }
}
