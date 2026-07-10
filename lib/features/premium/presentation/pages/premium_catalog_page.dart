import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../points/presentation/providers/points_provider.dart';
import '../../../tests/presentation/providers/tests_list_provider.dart';
import '../providers/premium_provider.dart';
import '../widgets/premium_test_card.dart';

class PremiumCatalogPage extends ConsumerWidget {
  const PremiumCatalogPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final categories = ref.watch(premiumCategoriesProvider);
    final unlocked = ref.watch(unlockedCategoriesProvider);
    final balance = ref.watch(pointsBalanceProvider).valueOrNull ?? 0;

    return Scaffold(
      appBar: AppBar(title: const Text('Премиум')),
      body: SafeArea(
        child: unlocked.when(
          loading: () => const Center(child: CircularProgressIndicator()),
          error: (e, st) => const Center(child: Text('Қате пайда болды')),
          data: (unlockedIds) => ListView(
            padding: const EdgeInsets.all(AppSpacing.screenHorizontal),
            children: categories.map((cat) {
              final isUnlocked = unlockedIds.contains(cat.id);
              return PremiumTestCard(
                category: cat,
                isUnlocked: isUnlocked,
                onOpen: () async {
                  if (isUnlocked) {
                    context.push('/tests/session/${cat.id}?mode=demo');
                    return;
                  }
                  if (balance >= cat.pricePoints) {
                    final result = await context.push<bool>(
                      '/points/confirm',
                      extra: {
                        'categoryNameKk': cat.nameKk,
                        'price': cat.pricePoints,
                      },
                    );
                    if (result == true) {
                      await ref.read(testRepositoryProvider).unlockCategory(cat.id);
                      ref.invalidate(unlockedCategoriesProvider);
                    }
                  } else if (context.mounted) {
                    context.push('/points/buy');
                  }
                },
              );
            }).toList(),
          ),
        ),
      ),
    );
  }
}
