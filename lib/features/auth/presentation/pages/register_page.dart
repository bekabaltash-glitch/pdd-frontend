import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../shared/widgets/app_button.dart';
import '../providers/register_provider.dart';
import '../widgets/register_form.dart';

class RegisterPage extends ConsumerWidget {
  const RegisterPage({super.key});

  Future<void> _showWelcomeDialog(BuildContext context) async {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => const AlertDialog(
        content: Text('+100 Жол балы — қош келдіңіз!'),
      ),
    );
    await Future.delayed(const Duration(seconds: 2));
    if (context.mounted) Navigator.of(context, rootNavigator: true).pop();
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(registerProvider);

    return Scaffold(
      appBar: AppBar(),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(AppSpacing.screenHorizontal),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text('Тіркелу', style: Theme.of(context).textTheme.headlineLarge),
              const SizedBox(height: AppSpacing.lg),
              const RegisterForm(),
              const SizedBox(height: AppSpacing.lg),
              if (state.errorMessageKey != null)
                Padding(
                  padding: const EdgeInsets.only(bottom: AppSpacing.md),
                  child: Text(
                    state.errorMessageKey == 'errorAccountExists'
                        ? 'Бұл email немесе телефон бұрын тіркелген'
                        : 'Бір қате пайда болды',
                    style: TextStyle(color: Theme.of(context).colorScheme.error),
                  ),
                ),
              AppButton(
                label: 'Тіркелу',
                isLoading: state.isLoading,
                onPressed: state.isFormValid
                    ? () async {
                        final ok =
                            await ref.read(registerProvider.notifier).submit();
                        if (ok && context.mounted) {
                          await _showWelcomeDialog(context);
                          if (context.mounted) context.go('/home');
                        }
                      }
                    : null,
              ),
              const SizedBox(height: AppSpacing.md),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text('Аккаунтыңыз бар ма?'),
                  TextButton(
                    onPressed: () => context.pushReplacement('/login'),
                    child: const Text('Кіру'),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
