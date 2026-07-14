import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/providers/locale_provider.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../shared/widgets/app_points_chip.dart';
import '../../../points/presentation/providers/points_provider.dart';
import '../../domain/entities/category_entity.dart';
import '../../domain/entities/test_session_entity.dart';
import '../providers/statistics_category_progress_provider.dart';
import '../providers/tests_list_provider.dart';
import '../widgets/category_card.dart';
import '../widgets/mode_toggle.dart';

class TestsListPage extends ConsumerWidget {
  const TestsListPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final categories = ref.watch(categoriesProvider);
    final unlocked = ref.watch(unlockedCategoriesProvider);
    final mode = ref.watch(testModeProvider);
    final balance = ref.watch(pointsBalanceProvider).valueOrNull ?? 0;
    final progress = ref.watch(categoryProgressProvider);
    final isKazakh = ref.watch(localeProvider).languageCode == 'kk';

    return Scaffold(
      appBar: AppBar(
        title: Text(isKazakh ? 'Тесттер' : 'Тесты'),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16),
            child: Center(child: AppPointsChip(balance: balance)),
          ),
        ],
      ),
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(AppSpacing.screenHorizontal),
              child: ModeToggle(
                mode: mode,
                onChanged: (m) => ref.read(testModeProvider.notifier).set(m),
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(
                  horizontal: AppSpacing.screenHorizontal),
              child: Text(
                mode == TestMode.demo
                    ? (isKazakh
                        ? 'Дұрыс жауап көрсетіледі, уақыт шектеусіз'
                        : 'Правильный ответ показывается сразу, без ограничения времени')
                    : (isKazakh
                        ? '40 сұрақ, 40 минут, дұрыс жауап жасырыңқы'
                        : '40 вопросов, 40 минут, ответ скрыт'),
                style: Theme.of(context).textTheme.bodyMedium,
              ),
            ),
            const SizedBox(height: AppSpacing.sm),
            Expanded(
              child: categories.when(
                loading: () => const Center(child: CircularProgressIndicator()),
                error: (e, st) => Center(
                    child: Text(isKazakh ? 'Қате пайда болды' : 'Произошла ошибка')),
                data: (list) => unlocked.when(
                  loading: () => const Center(child: CircularProgressIndicator()),
                  error: (e, st) => Center(
                      child: Text(isKazakh ? 'Қате пайда болды' : 'Произошла ошибка')),
                  data: (unlockedIds) => progress.when(
                    loading: () =>
                        const Center(child: CircularProgressIndicator()),
                    error: (e, st) => Center(
                        child: Text(isKazakh ? 'Қате пайда болды' : 'Произошла ошибка')),
                    data: (progressMap) => ListView.builder(
                      padding: const EdgeInsets.all(AppSpacing.screenHorizontal),
                      itemCount: list.length,
                      itemBuilder: (context, i) {
                        final CategoryEntity cat = list[i];
                        final isUnlocked =
                            !cat.isPremium || unlockedIds.contains(cat.id);
                        return CategoryCard(
                          category: cat,
                          isUnlocked: isUnlocked,
                          completion: progressMap[cat.id] ?? 0,
                          onTap: () => _onCategoryTap(
                            context,
                            ref,
                            cat,
                            isUnlocked,
                            balance,
                            mode,
                            isKazakh,
                          ),
                        );
                      },
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _onCategoryTap(
    BuildContext context,
    WidgetRef ref,
    CategoryEntity cat,
    bool isUnlocked,
    int balance,
    TestMode mode,
    bool isKazakh,
  ) async {
    if (!isUnlocked) {
      if (balance >= cat.pricePoints) {
        final result = await context.push<bool>(
          '/points/confirm',
          extra: {'categoryNameKk': cat.nameKk, 'price': cat.pricePoints},
        );
        if (result == true) {
          await ref.read(testRepositoryProvider).unlockCategory(cat.id);
          ref.invalidate(unlockedCategoriesProvider);
        }
        return;
      } else {
        final deficit = cat.pricePoints - balance;
        if (!context.mounted) return;
        await showDialog(
          context: context,
          builder: (context) => AlertDialog(
            title: Text(isKazakh ? 'Жеткіліксіз балл' : 'Недостаточно баллов'),
            content: Text(isKazakh
                ? 'Сізге $deficit балл қажет'
                : 'Вам нужно ещё $deficit баллов'),
            actions: [
              TextButton(
                onPressed: () => Navigator.of(context).pop(),
                child: Text(isKazakh ? 'Болдырмау' : 'Отмена'),
              ),
              TextButton(
                onPressed: () {
                  Navigator.of(context).pop();
                  context.push('/points/buy');
                },
                child: Text(isKazakh ? 'Балл сатып алу' : 'Купить баллы'),
              ),
            ],
          ),
        );
        return;
      }
    }
    if (!context.mounted) return;
    context.push('/tests/session/${cat.id}?mode=${mode.name}');
  }
}