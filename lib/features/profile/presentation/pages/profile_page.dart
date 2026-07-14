import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/providers/locale_provider.dart';
import '../../../../core/theme/app_radius.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../shared/widgets/app_button.dart';
import '../../../auth/presentation/providers/auth_provider.dart';
import '../providers/profile_provider.dart';
import '../widgets/profile_header.dart';
import '../widgets/profile_menu_tile.dart';

class ProfilePage extends ConsumerWidget {
  const ProfilePage({super.key});

  Future<void> _confirmLogout(BuildContext context, WidgetRef ref, bool isKazakh) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(isKazakh ? 'Шығу' : 'Выход'),
        content: Text(isKazakh
            ? 'Аккаунттан шығуды растайсыз ба?'
            : 'Подтвердите выход из аккаунта'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: Text(isKazakh ? 'Болдырмау' : 'Отмена'),
          ),
          TextButton(
            onPressed: () => Navigator.of(context).pop(true),
            child: Text(isKazakh ? 'Шығу' : 'Выйти'),
          ),
        ],
      ),
    );
    if (confirmed == true) {
      await ref.read(authProvider.notifier).logout();
      if (context.mounted) context.go('/login');
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final authAsync = ref.watch(authProvider);
    final user = ref.watch(profileProvider);
    final isLoading = authAsync.isLoading && user == null;
    final isAnonymous = user == null || user.isGuest;
    final isKazakh = ref.watch(localeProvider).languageCode == 'kk';

    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(AppSpacing.screenHorizontal),
          child: Column(
            children: [
              if (isLoading)
                const Padding(
                  padding: EdgeInsets.symmetric(vertical: AppSpacing.xl),
                  child: CircularProgressIndicator(),
                )
              else if (isAnonymous)
                _SignInPromptCard(
                  isKazakh: isKazakh,
                  onLogin: () => context.push('/login'),
                  onRegister: () => context.push('/register'),
                )
              else
                ProfileHeader(user: user),
              const SizedBox(height: AppSpacing.lg),
              ProfileMenuTile(
                icon: Icons.edit_outlined,
                label: isKazakh ? 'Профильді өңдеу' : 'Редактировать профиль',
                onTap: () => context.push('/profile/edit'),
              ),
              ProfileMenuTile(
                icon: Icons.emoji_events_outlined,
                label: isKazakh ? 'Жетістіктер' : 'Достижения',
                onTap: () => context.push('/achievements'),
              ),
              ProfileMenuTile(
                icon: Icons.receipt_long_outlined,
                label: isKazakh ? 'Балл тарихы' : 'История баллов',
                onTap: () => context.push('/points/history'),
              ),
              ProfileMenuTile(
                icon: Icons.workspace_premium_outlined,
                label: isKazakh ? 'Премиум тесттер' : 'Премиум тесты',
                onTap: () => context.push('/premium'),
              ),
              ProfileMenuTile(
                icon: Icons.settings_outlined,
                label: isKazakh ? 'Баптаулар' : 'Настройки',
                onTap: () => context.push('/settings'),
              ),
              ProfileMenuTile(
                icon: Icons.help_outline_rounded,
                label: isKazakh ? 'Жиі қойылатын сұрақтар' : 'Частые вопросы',
                onTap: () => context.push('/faq'),
              ),
              if (!isAnonymous)
                ProfileMenuTile(
                  icon: Icons.logout_rounded,
                  label: isKazakh ? 'Шығу' : 'Выйти',
                  color: Theme.of(context).colorScheme.error,
                  onTap: () => _confirmLogout(context, ref, isKazakh),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

class _SignInPromptCard extends StatelessWidget {
  final bool isKazakh;
  final VoidCallback onLogin;
  final VoidCallback onRegister;

  const _SignInPromptCard({
    required this.isKazakh,
    required this.onLogin,
    required this.onRegister,
  });

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: scheme.primary.withOpacity(0.06),
        borderRadius: BorderRadius.circular(AppRadius.lg),
        border: Border.all(color: scheme.primary.withOpacity(0.2)),
      ),
      child: Column(
        children: [
          CircleAvatar(
            radius: 32,
            backgroundColor: scheme.primary.withOpacity(0.15),
            child: Icon(Icons.person_outline_rounded, size: 32, color: scheme.primary),
          ),
          const SizedBox(height: 12),
          Text(
            isKazakh ? 'Аккаунтқа кіріңіз' : 'Войдите в аккаунт',
            style: Theme.of(context).textTheme.titleLarge,
          ),
          const SizedBox(height: 4),
          Text(
            isKazakh
                ? 'Прогресс пен баллдарыңызды сақтау үшін тіркеліңіз немесе кіріңіз'
                : 'Зарегистрируйтесь или войдите, чтобы сохранить прогресс и баллы',
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.bodyMedium,
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: AppButton(
                  label: isKazakh ? 'Кіру' : 'Войти',
                  variant: AppButtonVariant.secondary,
                  onPressed: onLogin,
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: AppButton(
                  label: isKazakh ? 'Тіркелу' : 'Регистрация',
                  onPressed: onRegister,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}