import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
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

  Future<void> _submit() async {
    if (_newPass.text != _confirm.text) {
      setState(() => _error = 'Парольдер сәйкес келмейді');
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
          ScaffoldMessenger.of(context)
              .showSnackBar(const SnackBar(content: Text('Пароль өзгертілді')));
          context.pop();
        }
      },
      failure: (e) => setState(() => _error = 'Ағымдағы пароль қате'),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Парольді өзгерту')),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.screenHorizontal),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              PasswordField(label: 'Ағымдағы пароль', controller: _current),
              const SizedBox(height: AppSpacing.md),
              PasswordField(
                label: 'Жаңа пароль',
                controller: _newPass,
                onChanged: (_) => setState(() {}),
              ),
              const SizedBox(height: AppSpacing.sm),
              PasswordStrengthIndicator(password: _newPass.text),
              const SizedBox(height: AppSpacing.md),
              PasswordField(label: 'Жаңа парольді қайталау', controller: _confirm),
              if (_error != null) ...[
                const SizedBox(height: AppSpacing.sm),
                Text(_error!, style: TextStyle(color: Theme.of(context).colorScheme.error)),
              ],
              const SizedBox(height: AppSpacing.lg),
              AppButton(label: 'Сақтау', isLoading: _isLoading, onPressed: _submit),
            ],
          ),
        ),
      ),
    );
  }
}
