import 'package:flutter/material.dart';

class BalanceHeader extends StatelessWidget {
  final int balance;

  const BalanceHeader({super.key, required this.balance});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Сіздің балансыңыз', style: Theme.of(context).textTheme.bodyMedium),
        const SizedBox(height: 4),
        Text(
          '🪙 $balance Жол балы',
          style: Theme.of(context).textTheme.displayLarge,
        ),
      ],
    );
  }
}
