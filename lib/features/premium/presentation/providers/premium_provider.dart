import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../tests/domain/entities/category_entity.dart';

final premiumCategoriesProvider = Provider<List<CategoryEntity>>((ref) {
  return CategoryEntity.mockCategories.where((c) => c.isPremium).toList();
});
