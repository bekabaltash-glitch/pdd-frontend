import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../shared/widgets/app_button.dart';
import '../providers/login_provider.dart';
import '../widgets/auth_divider.dart';
import '../widgets/login_form.dart';
import '../widgets/social_login_buttons.dart';

class LoginPage extends ConsumerWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(loginProvider);

    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 480),
              child: Padding(
                padding: const EdgeInsets.all(AppSpacing.screenHorizontal),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    const SizedBox(height: AppSpacing.xl),
                    Icon(Icons.directions_car_filled_rounded,
                        size: 64, color: Theme.of(context).colorScheme.primary),
                    const SizedBox(height: AppSpacing.md),
                    Text(
                      'Кіру',
                      style: Theme.of(context).textTheme.headlineLarge,
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: AppSpacing.lg),
                    const LoginForm(),
                    const SizedBox(height: AppSpacing.lg),
                    AppButton(
                      label: 'Кіру',
                      isLoading: state.isLoading,
                      onPressed: state.isFormValid
                          ? () async {
                              final ok = await ref
                                  .read(loginProvider.notifier)
                                  .submit();
                              if (ok && context.mounted) context.go('/home');
                            }
                          : null,
                    ),
                    const SizedBox(height: AppSpacing.lg),
                    const AuthDivider(),
                    const SizedBox(height: AppSpacing.lg),
                    const SocialLoginButtons(),
                    const SizedBox(height: AppSpacing.lg),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Text('Аккаунтыңыз жоқ па?'),
                        TextButton(
                          onPressed: () => context.push('/register'),
                          child: const Text('Тіркелу'),
                        ),
                      ],
                    ),
                    TextButton(
                      onPressed: () => context.go('/guest-setup'),
                      child: const Text('Қонақ ретінде'),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
