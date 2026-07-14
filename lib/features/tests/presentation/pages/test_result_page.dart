import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/providers/locale_provider.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../shared/widgets/app_button.dart';
import '../../domain/entities/test_result_entity.dart';
import '../widgets/result_summary_card.dart';

class TestResultPage extends ConsumerWidget {
  final TestResultEntity result;

  const TestResultPage({super.key, required this.result});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isKazakh = ref.watch(localeProvider).languageCode == 'kk';
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(AppSpacing.screenHorizontal),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const SizedBox(height: AppSpacing.lg),
              ResultSummaryCard(result: result),
              const SizedBox(height: AppSpacing.lg),
              AppButton(
                label: isKazakh ? 'Қателерді қарау' : 'Посмотреть ошибки',
                onPressed: () =>
                    context.push('/tests/review/${result.sessionId}', extra: result),
              ),
              const SizedBox(height: AppSpacing.sm),
              AppButton(
                label: isKazakh ? 'Қайта тапсыру' : 'Пройти заново',
                variant: AppButtonVariant.secondary,
                onPressed: () => context.pop(),
              ),
              const SizedBox(height: AppSpacing.sm),
              TextButton(
                onPressed: () => context.go('/home'),
                child: Text(isKazakh ? 'Басты бетке' : 'На главную'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}