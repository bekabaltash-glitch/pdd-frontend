import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/providers/locale_provider.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../shared/widgets/app_button.dart';
import '../providers/auth_provider.dart';
import '../providers/register_provider.dart';
import '../widgets/register_form.dart';

class RegisterPage extends ConsumerWidget {
  const RegisterPage({super.key});

  Future<void> _showWelcomeDialog(BuildContext context, String userId, bool isKazakh) async {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        content: Text(isKazakh
            ? '+100 Жол балы — қош келдіңіз!\nID: $userId'
            : '+100 баллов — добро пожаловать!\nID: $userId'),
      ),
    );
    await Future.delayed(const Duration(seconds: 2));
    if (context.mounted) Navigator.of(context, rootNavigator: true).pop();
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(registerProvider);
    final isKazakh = ref.watch(localeProvider).languageCode == 'kk';

    return Scaffold(
      appBar: AppBar(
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
                    Text(isKazakh ? 'Тіркелу' : 'Регистрация',
                        style: Theme.of(context).textTheme.headlineLarge),
                    const SizedBox(height: AppSpacing.lg),
                    const RegisterForm(),
                    const SizedBox(height: AppSpacing.lg),
                    if (state.errorMessageKey != null)
                      Padding(
                        padding: const EdgeInsets.only(bottom: AppSpacing.md),
                        child: Text(
                          state.errorMessageKey == 'errorAccountExists'
                              ? (isKazakh
                                  ? 'Бұл email немесе телефон бұрын тіркелген'
                                  : 'Этот email или телефон уже зарегистрирован')
                              : (isKazakh ? 'Бір қате пайда болды' : 'Произошла ошибка'),
                          style: TextStyle(color: Theme.of(context).colorScheme.error),
                        ),
                      ),
                    AppButton(
                      label: isKazakh ? 'Тіркелу' : 'Зарегистрироваться',
                      isLoading: state.isLoading,
                      onPressed: state.isFormValid
                          ? () async {
                              await ref.read(registerProvider.notifier).submit();
                              final user = ref.read(authProvider).valueOrNull;
                              if (user != null && context.mounted) {
                                await _showWelcomeDialog(context, user.id, isKazakh);
                                if (context.mounted) context.go('/home');
                              }
                            }
                          : null,
                    ),
                    const SizedBox(height: AppSpacing.md),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(isKazakh ? 'Аккаунтыңыз бар ма?' : 'Уже есть аккаунт?'),
                        TextButton(
                          onPressed: () => context.pushReplacement('/login'),
                          child: Text(isKazakh ? 'Кіру' : 'Войти'),
                        ),
                      ],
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