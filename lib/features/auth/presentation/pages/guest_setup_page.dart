import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/providers/locale_provider.dart';
import '../../../../core/providers/theme_provider.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../shared/widgets/app_button.dart';
import '../providers/auth_provider.dart';

class GuestSetupPage extends ConsumerStatefulWidget {
  const GuestSetupPage({super.key});

  @override
  ConsumerState<GuestSetupPage> createState() => _GuestSetupPageState();
}

class _GuestSetupPageState extends ConsumerState<GuestSetupPage> {
  String _lang = 'kk';
  ThemeMode _theme = ThemeMode.system;
  bool _isLoading = false;

  bool get _isKazakh => _lang == 'kk';

  Future<void> _applyPreferences() async {
    await ref.read(localeProvider.notifier).setLocale(Locale(_lang));
    await ref.read(themeModeProvider.notifier).setThemeMode(_theme);
  }

  Future<void> _continueAsGuest() async {
    setState(() => _isLoading = true);
    await _applyPreferences();
    await ref.read(authProvider.notifier).continueAsGuest(
          language: _lang,
          theme: _theme.name,
        );
    if (mounted) context.go('/home');
  }

  Future<void> _goToRegister() async {
    await _applyPreferences();
    if (mounted) context.push('/register');
  }

  Future<void> _goToLogin() async {
    await _applyPreferences();
    if (mounted) context.push('/login');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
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
                    const SizedBox(height: AppSpacing.xxl),
                    Icon(Icons.waving_hand_rounded,
                        size: 56, color: Theme.of(context).colorScheme.primary),
                    const SizedBox(height: AppSpacing.md),
                    Text(
                      _isKazakh ? 'Қош келдіңіз!' : 'Добро пожаловать!',
                      style: Theme.of(context).textTheme.headlineLarge,
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: AppSpacing.xs),
                    Text(
                      _isKazakh
                          ? 'Тіл мен теманы таңдаңыз'
                          : 'Выберите язык и тему',
                      style: Theme.of(context).textTheme.bodyMedium,
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: AppSpacing.xl),

                    Text(_isKazakh ? 'Тіл' : 'Язык',
                        style: Theme.of(context).textTheme.titleLarge),
                    const SizedBox(height: AppSpacing.sm),
                    SegmentedButton<String>(
                      segments: const [
                        ButtonSegment(value: 'kk', label: Text('Қазақша')),
                        ButtonSegment(value: 'ru', label: Text('Русский')),
                      ],
                      selected: {_lang},
                      onSelectionChanged: (s) => setState(() => _lang = s.first),
                    ),
                    const SizedBox(height: AppSpacing.lg),

                    Text(_isKazakh ? 'Тема' : 'Тема',
                        style: Theme.of(context).textTheme.titleLarge),
                    const SizedBox(height: AppSpacing.sm),
                    Wrap(
                      spacing: 8,
                      children: [
                        ChoiceChip(
                          label: Text(_isKazakh ? 'Жарық' : 'Светлая'),
                          selected: _theme == ThemeMode.light,
                          onSelected: (_) => setState(() => _theme = ThemeMode.light),
                        ),
                        ChoiceChip(
                          label: Text(_isKazakh ? 'Қараңғы' : 'Тёмная'),
                          selected: _theme == ThemeMode.dark,
                          onSelected: (_) => setState(() => _theme = ThemeMode.dark),
                        ),
                        ChoiceChip(
                          label: Text(_isKazakh ? 'Жүйелік' : 'Системная'),
                          selected: _theme == ThemeMode.system,
                          onSelected: (_) => setState(() => _theme = ThemeMode.system),
                        ),
                      ],
                    ),

                    const SizedBox(height: AppSpacing.xxl),
                    AppButton(
                      label: _isKazakh
                          ? 'Қонақ ретінде жалғастыру'
                          : 'Продолжить как гость',
                      isLoading: _isLoading,
                      onPressed: _continueAsGuest,
                    ),
                    const SizedBox(height: AppSpacing.sm),
                    AppButton(
                      label: _isKazakh ? 'Тіркелу' : 'Регистрация',
                      variant: AppButtonVariant.secondary,
                      onPressed: _goToRegister,
                    ),
                    const SizedBox(height: AppSpacing.xs),
                    TextButton(
                      onPressed: _goToLogin,
                      child: Text(_isKazakh ? 'Кіру' : 'Войти'),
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