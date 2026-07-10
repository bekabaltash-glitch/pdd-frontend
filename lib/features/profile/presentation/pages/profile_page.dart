import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../auth/presentation/providers/phone_auth_provider.dart';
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
      await ref.read(currentUserProvider.notifier).logout();
      if (context.mounted) context.go('/login');
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final user = ref.watch(profileProvider);
    if (user == null) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }

    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(AppSpacing.screenHorizontal),
          child: Column(
            children: [
              ProfileHeader(user: user),
              const SizedBox(height: AppSpacing.lg),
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
                icon: Icons.settings_outlined,
                label: 'Баптаулар',
                onTap: () => context.push('/settings'),
              ),
              ProfileMenuTile(
                icon: Icons.help_outline_rounded,
                label: 'Жиі қойылатын сұрақтар',
                onTap: () => context.push('/faq'),
              ),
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
