import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

/// Shows a "Тіркелу керек" dialog and pops the current route if the
/// person is a guest and lands on a page that needs a real account
/// (edit profile, points history, buy points, etc — Section 5.4).
/// Call from a page's initState/build via a post-frame callback.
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
