import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/providers/locale_provider.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../shared/widgets/app_button.dart';
import '../../../../shared/widgets/password_strength_indicator.dart';
import '../../../auth/presentation/providers/auth_provider.dart';
import '../../../auth/presentation/widgets/password_field.dart';

class ChangePasswordPage extends ConsumerStatefulWidget {
  const ChangePasswordPage({super.key});

  @override
  ConsumerState<ChangePasswordPage> createState() =>
      _ChangePasswordPageState();
}

class _ChangePasswordPageState extends ConsumerState<ChangePasswordPage> {
  final _current = TextEditingController();
  final _newPass = TextEditingController();
  final _confirm = TextEditingController();
  bool _isLoading = false;
  String? _error;

  Future<void> _submit(bool isKazakh) async {
    if (_newPass.text != _confirm.text) {
      setState(() => _error = isKazakh ? 'Парольдер сәйкес келмейді' : 'Пароли не совпадают');
      return;
    }
    setState(() {
      _isLoading = true;
      _error = null;
    });
    final result = await ref.read(authRepositoryProvider).changePassword(
          currentPassword: _current.text,
          newPassword: _newPass.text,
        );
    setState(() => _isLoading = false);
    result.when(
      success: (_) {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(isKazakh ? 'Пароль өзгертілді' : 'Пароль изменён')),
          );
          context.pop();
        }
      },
      failure: (e) => setState(() =>
          _error = isKazakh ? 'Ағымдағы пароль қате' : 'Неверный текущий пароль'),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isKazakh = ref.watch(localeProvider).languageCode == 'kk';
    return Scaffold(
      appBar: AppBar(title: Text(isKazakh ? 'Парольді өзгерту' : 'Изменить пароль')),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.screenHorizontal),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              PasswordField(
                label: isKazakh ? 'Ағымдағы пароль' : 'Текущий пароль',
                controller: _current,
              ),
              const SizedBox(height: AppSpacing.md),
              PasswordField(
                label: isKazakh ? 'Жаңа пароль' : 'Новый пароль',
                controller: _newPass,
                onChanged: (_) => setState(() {}),
              ),
              const SizedBox(height: AppSpacing.sm),
              PasswordStrengthIndicator(password: _newPass.text, isKazakh: isKazakh),
              const SizedBox(height: AppSpacing.md),
              PasswordField(
                label: isKazakh ? 'Жаңа парольді қайталау' : 'Повторите новый пароль',
                controller: _confirm,
              ),
              if (_error != null) ...[
                const SizedBox(height: AppSpacing.sm),
                Text(_error!, style: TextStyle(color: Theme.of(context).colorScheme.error)),
              ],
              const SizedBox(height: AppSpacing.lg),
              AppButton(
                label: isKazakh ? 'Сақтау' : 'Сохранить',
                isLoading: _isLoading,
                onPressed: () => _submit(isKazakh),
              ),
            ],
          ),
        ),
      ),
    );
  }
}