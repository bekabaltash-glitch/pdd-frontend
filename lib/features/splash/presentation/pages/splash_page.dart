import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../../shared/widgets/app_error_view.dart';
import '../providers/splash_provider.dart';
import '../widgets/splash_logo_animation.dart';

class SplashPage extends ConsumerWidget {
  const SplashPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final splash = ref.watch(splashProvider);

    ref.listen(splashProvider, (previous, next) {
      next.whenData((result) {
        if (result.status == SplashStatus.ready) {
          context.go(result.nextRoute);
        }
      });
    });

    return Scaffold(
      body: SafeArea(
        child: splash.when(
          loading: () => Stack(
            children: [
              const Center(child: SplashLogoAnimation()),
              const Positioned(
                bottom: 48,
                left: 0,
                right: 0,
                child: Center(
                  child: SizedBox(
                    width: 24,
                    height: 24,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  ),
                ),
              ),
            ],
          ),
          error: (e, st) => AppErrorView(
            variant: AppErrorVariant.generic,
            title: 'Бір қате пайда болды',
            subtitle: 'Қайталап көріңіз',
            onRetry: () => ref.invalidate(splashProvider),
          ),
          data: (result) {
            if (result.status == SplashStatus.offline) {
              return AppErrorView(
                variant: AppErrorVariant.noInternet,
                title: 'Интернет байланысы жоқ',
                subtitle: 'Қосылымды тексеріп, қайталаңыз',
                onRetry: () => ref.invalidate(splashProvider),
              );
            }
            // ready → navigation handled by ref.listen above
            return const Center(child: SplashLogoAnimation());
          },
        ),
      ),
    );
  }
}
