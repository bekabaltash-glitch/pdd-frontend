import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/providers/locale_provider.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../shared/widgets/app_text_field.dart';
import '../../../../shared/widgets/password_strength_indicator.dart';
import '../providers/register_provider.dart';
import 'email_field.dart';
import 'password_field.dart';
import 'phone_field.dart';

class RegisterForm extends ConsumerStatefulWidget {
  const RegisterForm({super.key});

  @override
  ConsumerState<RegisterForm> createState() => _RegisterFormState();
}

class _RegisterFormState extends ConsumerState<RegisterForm> {
  final _firstName = TextEditingController();
  final _phone = TextEditingController();
  final _email = TextEditingController();
  final _password = TextEditingController();
  final _confirmPassword = TextEditingController();

  @override
  void dispose() {
    _firstName.dispose();
    _phone.dispose();
    _email.dispose();
    _password.dispose();
    _confirmPassword.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final notifier = ref.read(registerProvider.notifier);
    final state = ref.watch(registerProvider);
    final isKazakh = ref.watch(localeProvider).languageCode == 'kk';

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        AppTextField(
          label: isKazakh ? 'Аты' : 'Имя',
          controller: _firstName,
          onChanged: notifier.setFirstName,
        ),
        const SizedBox(height: AppSpacing.md),
        PhoneField(controller: _phone, onChanged: notifier.setPhone),
        const SizedBox(height: AppSpacing.md),
        EmailField(controller: _email, onChanged: notifier.setEmail),
        const SizedBox(height: AppSpacing.md),
        PasswordField(
          label: isKazakh ? 'Пароль' : 'Пароль',
          controller: _password,
          onChanged: (v) {
            notifier.setPassword(v);
            setState(() {});
          },
        ),
        const SizedBox(height: AppSpacing.sm),
        PasswordStrengthIndicator(password: _password.text, isKazakh: isKazakh),
        const SizedBox(height: AppSpacing.md),
        PasswordField(
          label: isKazakh ? 'Парольді қайталау' : 'Повторите пароль',
          controller: _confirmPassword,
          errorText: _confirmPassword.text.isNotEmpty &&
                  _confirmPassword.text != _password.text
              ? (isKazakh ? 'Парольдер сәйкес келмейді' : 'Пароли не совпадают')
              : null,
          onChanged: (v) {
            notifier.setConfirmPassword(v);
            setState(() {});
          },
        ),
        const SizedBox(height: AppSpacing.md),
        Row(
          children: [
            Checkbox(
              value: state.termsAccepted,
              onChanged: (v) => notifier.setTermsAccepted(v ?? false),
            ),
            Expanded(
              child: Text(isKazakh
                  ? 'Пайдалану шарттарымен келісемін'
                  : 'Согласен с условиями использования'),
            ),
          ],
        ),
      ],
    );
  }
}