import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/constants/app_constants.dart';
import '../widgets/settings_tile.dart';

class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  Future<void> _confirmDeleteAccount(BuildContext context) async {
    await showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Аккаунтты жою'),
        content: const Text(
          'Бұл әрекет барлық деректеріңізді өшіреді. Растайсыз ба?',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Болдырмау'),
          ),
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Жою'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Баптаулар')),
      body: SafeArea(
        child: ListView(
          children: [
            SettingsTile(
              icon: Icons.language_rounded,
              label: 'Тіл',
              onTap: () => context.push('/settings/language'),
            ),
            SettingsTile(
              icon: Icons.dark_mode_outlined,
              label: 'Тема',
              onTap: () => context.push('/settings/theme'),
            ),
            SettingsTile(
              icon: Icons.lock_outline_rounded,
              label: 'Парольді өзгерту',
              onTap: () => context.push('/settings/password'),
            ),
            const SettingsTile(
              icon: Icons.notifications_outlined,
              label: 'Push хабарламалар',
              enabled: false,
            ),
            SettingsTile(
              icon: Icons.delete_outline_rounded,
              label: 'Аккаунтты жою',
              onTap: () => _confirmDeleteAccount(context),
            ),
            SettingsTile(
              icon: Icons.info_outline_rounded,
              label: 'Қосымша нұсқасы',
              value: AppConstants.appVersion,
              enabled: false,
            ),
          ],
        ),
      ),
    );
  }
}
