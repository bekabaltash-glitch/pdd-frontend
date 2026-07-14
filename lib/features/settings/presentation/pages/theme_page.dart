import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/providers/locale_provider.dart';
import '../../../../core/providers/theme_provider.dart';

class ThemePage extends ConsumerWidget {
  const ThemePage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final mode = ref.watch(themeModeProvider);
    final isKazakh = ref.watch(localeProvider).languageCode == 'kk';

    return Scaffold(
      appBar: AppBar(title: Text(isKazakh ? 'Тема' : 'Тема')),
      body: SafeArea(
        child: Column(
          children: [
            RadioListTile<ThemeMode>(
              title: Text(isKazakh ? 'Жарық' : 'Светлая'),
              value: ThemeMode.light,
              groupValue: mode,
              onChanged: (v) => ref.read(themeModeProvider.notifier).setThemeMode(v!),
            ),
            RadioListTile<ThemeMode>(
              title: Text(isKazakh ? 'Қараңғы' : 'Тёмная'),
              value: ThemeMode.dark,
              groupValue: mode,
              onChanged: (v) => ref.read(themeModeProvider.notifier).setThemeMode(v!),
            ),
            RadioListTile<ThemeMode>(
              title: Text(isKazakh ? 'Жүйелік' : 'Системная'),
              value: ThemeMode.system,
              groupValue: mode,
              onChanged: (v) => ref.read(themeModeProvider.notifier).setThemeMode(v!),
            ),
          ],
        ),
      ),
    );
  }
}