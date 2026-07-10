import 'package:flutter/material.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../domain/entities/onboarding_page_entity.dart';

class OnboardingSlide extends StatelessWidget {
  final OnboardingPageEntity page;
  final bool isKazakh;

  const OnboardingSlide(
      {super.key, required this.page, required this.isKazakh});

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Padding(
      padding:
          const EdgeInsets.symmetric(horizontal: AppSpacing.screenHorizontal),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // Illustration placeholder — swap for flutter_svg once
          // real assets exist at page.illustrationAsset.
          Container(
            width: 240,
            height: 240,
            decoration: BoxDecoration(
              color: scheme.primary.withValues(alpha: 0.08),
              shape: BoxShape.circle,
            ),
            alignment: Alignment.center,
            child: Icon(Icons.image_outlined, size: 72, color: scheme.primary),
          ),
          const SizedBox(height: AppSpacing.xl),
          Text(
            isKazakh ? page.titleKk : page.titleRu,
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.headlineLarge,
          ),
          const SizedBox(height: AppSpacing.sm),
          Text(
            isKazakh ? page.bodyKk : page.bodyRu,
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.bodyLarge,
          ),
        ],
      ),
    );
  }
}
