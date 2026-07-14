import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/constants/app_constants.dart';
import '../../../../core/providers/locale_provider.dart';
import '../widgets/settings_tile.dart';

class SettingsPage extends ConsumerWidget {
  const SettingsPage({super.key});

  Future<void> _confirmDeleteAccount(BuildContext context, bool isKazakh) async {
    await showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(isKazakh ? 'Аккаунтты жою' : 'Удалить аккаунт'),
        content: Text(isKazakh
            ? 'Бұл әрекет барлық деректеріңізді өшіреді. Растайсыз ба?'
            : 'Это действие удалит все ваши данные. Подтверждаете?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: Text(isKazakh ? 'Болдырмау' : 'Отмена'),
          ),
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: Text(isKazakh ? 'Жою' : 'Удалить'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isKazakh = ref.watch(localeProvider).languageCode == 'kk';
    return Scaffold(
      appBar: AppBar(title: Text(isKazakh ? 'Баптаулар' : 'Настройки')),
      body: SafeArea(
        child: ListView(
          children: [
            SettingsTile(
              icon: Icons.language_rounded,
              label: isKazakh ? 'Тіл' : 'Язык',
              onTap: () => context.push('/settings/language'),
            ),
            SettingsTile(
              icon: Icons.dark_mode_outlined,
              label: isKazakh ? 'Тема' : 'Тема',
              onTap: () => context.push('/settings/theme'),
            ),
            SettingsTile(
              icon: Icons.lock_outline_rounded,
              label: isKazakh ? 'Парольді өзгерту' : 'Изменить пароль',
              onTap: () => context.push('/settings/password'),
            ),
            SettingsTile(
              icon: Icons.notifications_outlined,
              label: isKazakh ? 'Push хабарламалар' : 'Push-уведомления',
              enabled: false,
            ),
            SettingsTile(
              icon: Icons.delete_outline_rounded,
              label: isKazakh ? 'Аккаунтты жою' : 'Удалить аккаунт',
              onTap: () => _confirmDeleteAccount(context, isKazakh),
            ),
            SettingsTile(
              icon: Icons.info_outline_rounded,
              label: isKazakh ? 'Қосымша нұсқасы' : 'Версия приложения',
              value: AppConstants.appVersion,
              enabled: false,
            ),
          ],
        ),
      ),
    );
  }
}