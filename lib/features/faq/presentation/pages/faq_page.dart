import 'package:flutter/material.dart';
import '../data/faq_mock_data.dart';
import '../widgets/faq_category_tile.dart';

class FaqPage extends StatelessWidget {
  const FaqPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Жиі қойылатын сұрақтар')),
      body: ListView(
        children: faqMockData
            .map((cat) => FaqCategoryTile(category: cat))
            .toList(),
      ),
    );
  }
}
