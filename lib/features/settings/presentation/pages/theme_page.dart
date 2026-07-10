import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/providers/theme_provider.dart';

class ThemePage extends ConsumerWidget {
  const ThemePage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final mode = ref.watch(themeModeProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Тема')),
      body: SafeArea(
        child: Column(
          children: [
            RadioListTile<ThemeMode>(
              title: const Text('Жарық'),
              value: ThemeMode.light,
              groupValue: mode,
              onChanged: (v) =>
                  ref.read(themeModeProvider.notifier).setThemeMode(v!),
            ),
            RadioListTile<ThemeMode>(
              title: const Text('Қараңғы'),
              value: ThemeMode.dark,
              groupValue: mode,
              onChanged: (v) =>
                  ref.read(themeModeProvider.notifier).setThemeMode(v!),
            ),
            RadioListTile<ThemeMode>(
              title: const Text('Жүйелік'),
              value: ThemeMode.system,
              groupValue: mode,
              onChanged: (v) =>
                  ref.read(themeModeProvider.notifier).setThemeMode(v!),
            ),
          ],
        ),
      ),
    );
  }
}
