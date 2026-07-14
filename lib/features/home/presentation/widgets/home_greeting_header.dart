import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/providers/locale_provider.dart';

class HomeGreetingHeader extends ConsumerWidget {
  final String name;

  const HomeGreetingHeader({super.key, required this.name});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isKazakh = ref.watch(localeProvider).languageCode == 'kk';
    final hour = DateTime.now().hour;
    String greeting;
    if (isKazakh) {
      greeting = hour < 12 ? 'Қайырлы таң' : (hour < 18 ? 'Қайырлы күн' : 'Қайырлы кеш');
    } else {
      greeting = hour < 12 ? 'Доброе утро' : (hour < 18 ? 'Добрый день' : 'Добрый вечер');
    }
    return Text('$greeting, $name!', style: Theme.of(context).textTheme.headlineMedium);
  }
}