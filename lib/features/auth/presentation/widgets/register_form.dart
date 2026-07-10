import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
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
  final _lastName = TextEditingController();
  final _phone = TextEditingController();
  final _email = TextEditingController();
  final _password = TextEditingController();
  final _confirmPassword = TextEditingController();
  final _inviteCode = TextEditingController();
  String? _gender;

  @override
  void dispose() {
    _firstName.dispose();
    _lastName.dispose();
    _phone.dispose();
    _email.dispose();
    _password.dispose();
    _confirmPassword.dispose();
    _inviteCode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final notifier = ref.read(registerProvider.notifier);
    final state = ref.watch(registerProvider);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        AppTextField(
          label: 'Аты',
          controller: _firstName,
          onChanged: notifier.setFirstName,
        ),
        const SizedBox(height: AppSpacing.md),
        AppTextField(
          label: 'Тегі',
          controller: _lastName,
          onChanged: notifier.setLastName,
        ),
        const SizedBox(height: AppSpacing.md),
        InkWell(
          onTap: () async {
            final picked = await showDatePicker(
              context: context,
              firstDate: DateTime(1940),
              lastDate: DateTime.now(),
              initialDate: DateTime(2000),
            );
            if (picked != null) notifier.setBirthDate(picked);
          },
          child: InputDecorator(
            decoration: const InputDecoration(labelText: 'Туған күні'),
            child: Text(
              state.birthDate == null
                  ? 'Таңдалмаған'
                  : '${state.birthDate!.day}.${state.birthDate!.month}.${state.birthDate!.year}',
            ),
          ),
        ),
        const SizedBox(height: AppSpacing.md),
        DropdownButtonFormField<String>(
          initialValue: _gender,
          decoration: const InputDecoration(labelText: 'Жынысы'),
          items: const [
            DropdownMenuItem(value: 'male', child: Text('Ер')),
            DropdownMenuItem(value: 'female', child: Text('Әйел')),
            DropdownMenuItem(value: 'unspecified', child: Text('Көрсетпеу')),
          ],
          onChanged: (v) {
            setState(() => _gender = v);
            notifier.setGender(v);
          },
        ),
        const SizedBox(height: AppSpacing.md),
        PhoneField(controller: _phone, onChanged: notifier.setPhone),
        const SizedBox(height: AppSpacing.md),
        EmailField(controller: _email, onChanged: notifier.setEmail),
        const SizedBox(height: AppSpacing.md),
        PasswordField(
          label: 'Пароль',
          controller: _password,
          onChanged: (v) {
            notifier.setPassword(v);
            setState(() {});
          },
        ),
        const SizedBox(height: AppSpacing.sm),
        PasswordStrengthIndicator(password: _password.text),
        const SizedBox(height: AppSpacing.md),
        PasswordField(
          label: 'Парольді қайталау',
          controller: _confirmPassword,
          errorText: _confirmPassword.text.isNotEmpty &&
                  _confirmPassword.text != _password.text
              ? 'Парольдер сәйкес келмейді'
              : null,
          onChanged: (v) {
            notifier.setConfirmPassword(v);
            setState(() {});
          },
        ),
        const SizedBox(height: AppSpacing.md),
        AppTextField(
          label: 'Шақыру коды (міндетті емес)',
          controller: _inviteCode,
          onChanged: notifier.setInviteCode,
        ),
        const SizedBox(height: AppSpacing.md),
        Row(
          children: [
            Checkbox(
              value: state.termsAccepted,
              onChanged: (v) => notifier.setTermsAccepted(v ?? false),
            ),
            const Expanded(
              child: Text('Пайдалану шарттарымен келісемін'),
            ),
          ],
        ),
      ],
    );
  }
}
