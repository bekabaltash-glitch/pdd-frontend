import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

Future<void> showRegisterRequiredGuard(BuildContext context) async {
  final go = await showDialog<bool>(
    context: context,
    builder: (context) => AlertDialog(
      title: const Text('Тіркелу керек'),
      content: const Text('Бұл бөлімді пайдалану үшін тіркелу қажет'),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(false),
          child: const Text('Болдырмау'),
        ),
        TextButton(
          onPressed: () => Navigator.of(context).pop(true),
          child: const Text('Тіркелу'),
        ),
      ],
    ),
  );
  if (!context.mounted) return;
  if (go == true) {
    context.push('/register');
  } else {
    context.pop();
  }
}