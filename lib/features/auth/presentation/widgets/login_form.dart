import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/providers/locale_provider.dart';
import '../providers/login_provider.dart';
import '../states/login_state.dart';
import 'email_field.dart';
import 'password_field.dart';
import 'phone_field.dart';

class LoginForm extends ConsumerStatefulWidget {
  const LoginForm({super.key});

  @override
  ConsumerState<LoginForm> createState() => _LoginFormState();
}

class _LoginFormState extends ConsumerState<LoginForm> {
  final _identifierController = TextEditingController();
  final _passwordController = TextEditingController();

  @override
  void dispose() {
    _identifierController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(loginProvider);
    final notifier = ref.read(loginProvider.notifier);
    final isKazakh = ref.watch(localeProvider).languageCode == 'kk';

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SegmentedButton<LoginMethod>(
          segments: const [
            ButtonSegment(value: LoginMethod.email, label: Text('Email')),
            ButtonSegment(value: LoginMethod.phone, label: Text('Телефон')),
          ],
          selected: {state.method},
          onSelectionChanged: (s) => notifier.setMethod(s.first),
        ),
        const SizedBox(height: 16),
        if (state.method == LoginMethod.email)
          EmailField(
            controller: _identifierController,
            onChanged: notifier.setIdentifier,
          )
        else
          PhoneField(
            controller: _identifierController,
            onChanged: notifier.setIdentifier,
          ),
        const SizedBox(height: 16),
        PasswordField(
          label: isKazakh ? 'Пароль' : 'Пароль',
          controller: _passwordController,
          errorText: state.errorMessageKey != null
              ? (isKazakh
                  ? 'Қате email/телефон немесе пароль'
                  : 'Неверный email/телефон или пароль')
              : null,
          onChanged: notifier.setPassword,
        ),
        const SizedBox(height: 8),
        Row(
          children: [
            Checkbox(
              value: state.rememberMe,
              onChanged: (v) => notifier.toggleRememberMe(v ?? false),
            ),
            Text(isKazakh ? 'Есте сақтау' : 'Запомнить меня'),
            const Spacer(),
            TextButton(
              onPressed: () => context.push('/forgot-password'),
              child: Text(isKazakh ? 'Парольді ұмыттыңыз ба?' : 'Забыли пароль?'),
            ),
          ],
        ),
      ],
    );
  }
}