import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../shared/widgets/app_button.dart';
import '../widgets/email_field.dart';
import '../widgets/phone_field.dart';

enum _ResetMethod { email, phone }

class ForgotPasswordPage extends ConsumerStatefulWidget {
  const ForgotPasswordPage({super.key});

  @override
  ConsumerState<ForgotPasswordPage> createState() =>
      _ForgotPasswordPageState();
}

class _ForgotPasswordPageState extends ConsumerState<ForgotPasswordPage> {
  final _controller = TextEditingController();
  _ResetMethod _method = _ResetMethod.email;
  bool _isLoading = false;

  Future<void> _submit() async {
    if (_controller.text.trim().isEmpty) return;
    setState(() => _isLoading = true);
    await Future.delayed(const Duration(milliseconds: 1000));
    setState(() => _isLoading = false);
    if (!mounted) return;
    await showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Нұсқаулық жіберілді'),
        content: const Text(
          'Егер аккаунт табылса, парольді қалпына келтіру нұсқаулығы жіберіледі.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Жарайды'),
          ),
        ],
      ),
    );
    if (mounted) context.pop();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Парольді ұмыттыңыз ба?')),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.screenHorizontal),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                'Тіркелген email немесе телефон нөміріңізді енгізіңіз',
                style: Theme.of(context).textTheme.bodyLarge,
              ),
              const SizedBox(height: AppSpacing.lg),
              SegmentedButton<_ResetMethod>(
                segments: const [
                  ButtonSegment(value: _ResetMethod.email, label: Text('Email')),
                  ButtonSegment(value: _ResetMethod.phone, label: Text('Телефон')),
                ],
                selected: {_method},
                onSelectionChanged: (s) => setState(() => _method = s.first),
              ),
              const SizedBox(height: AppSpacing.md),
              if (_method == _ResetMethod.email)
                EmailField(controller: _controller)
              else
                PhoneField(controller: _controller),
              const SizedBox(height: AppSpacing.lg),
              AppButton(
                label: 'Жіберу',
                isLoading: _isLoading,
                onPressed: _submit,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
