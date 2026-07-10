import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../shared/widgets/app_button.dart';
import '../../domain/entities/test_result_entity.dart';
import '../widgets/result_summary_card.dart';

class TestResultPage extends StatelessWidget {
  final TestResultEntity result;

  const TestResultPage({super.key, required this.result});

  @override
  Widget build(BuildContext context) {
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
                label: 'Қателерді қарау',
                onPressed: () =>
                    context.push('/tests/review/${result.sessionId}', extra: result),
              ),
              const SizedBox(height: AppSpacing.sm),
              AppButton(
                label: 'Қайта тапсыру',
                variant: AppButtonVariant.secondary,
                onPressed: () => context.pop(),
              ),
              const SizedBox(height: AppSpacing.sm),
              TextButton(
                onPressed: () => context.go('/home'),
                child: const Text('Басты бетке'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
