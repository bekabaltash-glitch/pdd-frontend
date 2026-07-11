import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/theme/app_radius.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../shared/widgets/app_button.dart';
import '../../../auth/presentation/providers/auth_provider.dart';
import '../providers/profile_provider.dart';
import '../widgets/profile_header.dart';
import '../widgets/profile_menu_tile.dart';

class ProfilePage extends ConsumerWidget {
  const ProfilePage({super.key});

  Future<void> _confirmLogout(BuildContext context, WidgetRef ref) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Шығу'),
        content: const Text('Аккаунттан шығуды растайсыз ба?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: const Text('Болдырмау'),
          ),
          TextButton(
            onPressed: () => Navigator.of(context).pop(true),
            child: const Text('Шығу'),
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
    // Anonymous covers both "no user at all" (edge case) and guest mode —
    // both need the "тіркеліп кіріңіз" prompt instead of a profile header.
    final isAnonymous = user == null || user.isGuest;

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
                  onLogin: () => context.push('/login'),
                  onRegister: () => context.push('/register'),
                )
              else
                ProfileHeader(user: user),
              const SizedBox(height: AppSpacing.lg),

              // Menu is always visible — signed in, guest, or not yet
              // loaded. Actions that need a real account are guarded by
              // route_guards.dart / individual page checks, not hidden here.
              ProfileMenuTile(
                icon: Icons.edit_outlined,
                label: 'Профильді өңдеу',
                onTap: () => context.push('/profile/edit'),
              ),
              ProfileMenuTile(
                icon: Icons.emoji_events_outlined,
                label: 'Жетістіктер',
                onTap: () => context.push('/achievements'),
              ),
              ProfileMenuTile(
                icon: Icons.receipt_long_outlined,
                label: 'Балл тарихы',
                onTap: () => context.push('/points/history'),
              ),
              ProfileMenuTile(
                icon: Icons.workspace_premium_outlined,
                label: 'Премиум тесттер',
                onTap: () => context.push('/premium'),
              ),
              ProfileMenuTile(
                icon: Icons.settings_outlined,
                label: 'Баптаулар',
                onTap: () => context.push('/settings'),
              ),
              ProfileMenuTile(
                icon: Icons.help_outline_rounded,
                label: 'Жиі қойылатын сұрақтар',
                onTap: () => context.push('/faq'),
              ),
              if (!isAnonymous)
                ProfileMenuTile(
                  icon: Icons.logout_rounded,
                  label: 'Шығу',
                  color: Theme.of(context).colorScheme.error,
                  onTap: () => _confirmLogout(context, ref),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

class _SignInPromptCard extends StatelessWidget {
  final VoidCallback onLogin;
  final VoidCallback onRegister;

  const _SignInPromptCard({required this.onLogin, required this.onRegister});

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
            'Аккаунтқа кіріңіз',
            style: Theme.of(context).textTheme.titleLarge,
          ),
          const SizedBox(height: 4),
          Text(
            'Прогресс пен баллдарыңызды сақтау үшін тіркеліңіз немесе кіріңіз',
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.bodyMedium,
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: AppButton(
                  label: 'Кіру',
                  variant: AppButtonVariant.secondary,
                  onPressed: onLogin,
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: AppButton(
                  label: 'Тіркелу',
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
