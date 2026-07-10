import 'package:flutter/material.dart';
import 'app_button.dart';

enum AppErrorVariant { noInternet, serverError, generic }

class AppErrorView extends StatelessWidget {
  final AppErrorVariant variant;
  final String title;
  final String subtitle;
  final VoidCallback? onRetry;
  final String retryLabel;

  const AppErrorView({
    super.key,
    required this.variant,
    required this.title,
    required this.subtitle,
    this.onRetry,
    this.retryLabel = 'Қайталау',
  });

  IconData get _icon => switch (variant) {
        AppErrorVariant.noInternet => Icons.wifi_off_rounded,
        AppErrorVariant.serverError => Icons.cloud_off_rounded,
        AppErrorVariant.generic => Icons.error_outline_rounded,
      };

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(_icon, size: 96, color: scheme.outline),
            const SizedBox(height: 24),
            Text(
              title,
              style: Theme.of(context).textTheme.headlineMedium,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 8),
            Text(
              subtitle,
              style: Theme.of(context).textTheme.bodyMedium,
              textAlign: TextAlign.center,
            ),
            if (onRetry != null) ...[
              const SizedBox(height: 24),
              AppButton(label: retryLabel, onPressed: onRetry, fullWidth: false),
            ],
          ],
        ),
      ),
    );
  }
}
