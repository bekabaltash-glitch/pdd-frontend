import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/providers/locale_provider.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../shared/widgets/app_section_header.dart';
import '../providers/statistics_provider.dart';
import '../widgets/stat_recent_tests_list.dart';
import '../widgets/stat_summary_cards.dart';
import '../widgets/stat_weak_categories.dart';

class StatisticsPage extends ConsumerWidget {
  const StatisticsPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final stats = ref.watch(statisticsProvider);
    final isKazakh = ref.watch(localeProvider).languageCode == 'kk';

    return Scaffold(
      appBar: AppBar(title: Text(isKazakh ? 'Статистика' : 'Статистика')),
      body: SafeArea(
        child: stats.when(
          loading: () => const Center(child: CircularProgressIndicator()),
          error: (e, st) => Center(
              child: Text(isKazakh ? 'Қате пайда болды' : 'Произошла ошибка')),
          data: (data) => SingleChildScrollView(
            padding: const EdgeInsets.all(AppSpacing.screenHorizontal),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                StatSummaryCards(
                  testsCompleted: data.testsCompleted,
                  averageScore: data.averageScore,
                  totalErrors: data.totalErrors,
                  correctPercent: data.correctPercent,
                ),
                const SizedBox(height: AppSpacing.lg),
                AppSectionHeader(title: isKazakh ? 'Әлсіз санаттар' : 'Слабые категории'),
                const SizedBox(height: AppSpacing.sm),
                StatWeakCategories(weakCategories: data.weakCategories),
                const SizedBox(height: AppSpacing.lg),
                AppSectionHeader(title: isKazakh ? 'Соңғы тесттер' : 'Последние тесты'),
                const SizedBox(height: AppSpacing.sm),
                StatRecentTestsList(recent: data.recent),
              ],
            ),
          ),
        ),
      ),
    );
  }
}