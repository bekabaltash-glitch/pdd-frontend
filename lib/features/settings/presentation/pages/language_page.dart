import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/providers/locale_provider.dart';

class LanguagePage extends ConsumerWidget {
  const LanguagePage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final locale = ref.watch(localeProvider);
    final isKazakh = locale.languageCode == 'kk';

    return Scaffold(
      appBar: AppBar(title: Text(isKazakh ? 'Тіл' : 'Язык')),
      body: SafeArea(
        child: Column(
          children: [
            RadioListTile<String>(
              title: const Text('Қазақша'),
              value: 'kk',
              groupValue: locale.languageCode,
              onChanged: (v) =>
                  ref.read(localeProvider.notifier).setLocale(const Locale('kk')),
            ),
            RadioListTile<String>(
              title: const Text('Русский'),
              value: 'ru',
              groupValue: locale.languageCode,
              onChanged: (v) =>
                  ref.read(localeProvider.notifier).setLocale(const Locale('ru')),
            ),
          ],
        ),
      ),
    );
  }
}