import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/providers/locale_provider.dart';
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

  Future<void> _submit(bool isKazakh) async {
    if (_controller.text.trim().isEmpty) return;
    setState(() => _isLoading = true);
    await Future.delayed(const Duration(milliseconds: 1000));
    setState(() => _isLoading = false);
    if (!mounted) return;
    await showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(isKazakh ? 'Нұсқаулық жіберілді' : 'Инструкция отправлена'),
        content: Text(
          isKazakh
              ? 'Егер аккаунт табылса, парольді қалпына келтіру нұсқаулығы жіберіледі.'
              : 'Если аккаунт найден, инструкция по восстановлению пароля будет отправлена.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: Text(isKazakh ? 'Жарайды' : 'Хорошо'),
          ),
        ],
      ),
    );
    if (mounted) context.pop();
  }

  @override
  Widget build(BuildContext context) {
    final isKazakh = ref.watch(localeProvider).languageCode == 'kk';

    return Scaffold(
      appBar: AppBar(
        title: Text(isKazakh ? 'Парольді ұмыттыңыз ба?' : 'Забыли пароль?'),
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
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.screenHorizontal),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                isKazakh
                    ? 'Тіркелген email немесе телефон нөміріңізді енгізіңіз'
                    : 'Введите зарегистрированный email или номер телефона',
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
                label: isKazakh ? 'Жіберу' : 'Отправить',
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