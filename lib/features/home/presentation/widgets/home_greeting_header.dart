import 'package:flutter/material.dart';

class HomeGreetingHeader extends StatelessWidget {
  final String name;

  const HomeGreetingHeader({super.key, required this.name});

  String get _greeting {
    final hour = DateTime.now().hour;
    if (hour < 12) return 'Қайырлы таң';
    if (hour < 18) return 'Қайырлы күн';
    return 'Қайырлы кеш';
  }

  @override
  Widget build(BuildContext context) {
    return Text(
      '$_greeting, $name!',
      style: Theme.of(context).textTheme.headlineMedium,
    );
  }
}
