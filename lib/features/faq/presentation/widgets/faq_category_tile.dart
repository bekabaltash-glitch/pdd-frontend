import 'package:flutter/material.dart';
import '../data/faq_mock_data.dart';

class FaqCategoryTile extends StatelessWidget {
  final FaqCategory category;

  const FaqCategoryTile({super.key, required this.category});

  @override
  Widget build(BuildContext context) {
    return ExpansionTile(
      title: Text(category.titleKk, style: Theme.of(context).textTheme.titleLarge),
      children: category.items
          .map((item) => Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(item.questionKk,
                        style: const TextStyle(fontWeight: FontWeight.w600)),
                    const SizedBox(height: 4),
                    Text(item.answerKk),
                    const SizedBox(height: 8),
                  ],
                ),
              ))
          .toList(),
    );
  }
}
