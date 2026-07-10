import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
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

    return Scaffold(
      appBar: AppBar(title: const Text('Статистика')),
      body: SafeArea(
        child: stats.when(
          loading: () => const Center(child: CircularProgressIndicator()),
          error: (e, st) => const Center(child: Text('Қате пайда болды')),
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
                const AppSectionHeader(title: 'Әлсіз санаттар'),
                const SizedBox(height: AppSpacing.sm),
                StatWeakCategories(weakCategories: data.weakCategories),
                const SizedBox(height: AppSpacing.lg),
                const AppSectionHeader(title: 'Соңғы тесттер'),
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
