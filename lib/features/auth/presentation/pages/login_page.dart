import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/providers/locale_provider.dart';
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
    final isKazakh = ref.watch(localeProvider).languageCode == 'kk';

    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 8),
            child: Center(
              child: SegmentedButton<String>(
                segments: const [
                  ButtonSegment(value: 'kk', label: Text('ҚАЗ')),
                  ButtonSegment(value: 'ru', label: Text('РУС')),
                ],
                selected: {isKazakh ? 'kk' : 'ru'},
                onSelectionChanged: (s) => ref
                    .read(localeProvider.notifier)
                    .setLocale(Locale(s.first)),
              ),
            ),
          ),
        ],
      ),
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
                      isKazakh ? 'Кіру' : 'Вход',
                      style: Theme.of(context).textTheme.headlineLarge,
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: AppSpacing.lg),
                    const LoginForm(),
                    const SizedBox(height: AppSpacing.lg),
                    AppButton(
                      label: isKazakh ? 'Кіру' : 'Войти',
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
                    AuthDivider(label: isKazakh ? 'немесе' : 'или'),
                    const SizedBox(height: AppSpacing.lg),
                    const SocialLoginButtons(),
                    const SizedBox(height: AppSpacing.lg),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(isKazakh ? 'Аккаунтыңыз жоқ па?' : 'Нет аккаунта?'),
                        TextButton(
                          onPressed: () => context.push('/register'),
                          child: Text(isKazakh ? 'Тіркелу' : 'Регистрация'),
                        ),
                      ],
                    ),
                    TextButton(
                      onPressed: () => context.go('/guest-setup'),
                      child: Text(isKazakh ? 'Қонақ ретінде' : 'Как гость'),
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