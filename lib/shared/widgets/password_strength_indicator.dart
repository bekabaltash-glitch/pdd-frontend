import 'package:flutter/material.dart';
import '../../core/utils/password_strength.dart';

class PasswordStrengthIndicator extends StatelessWidget {
  final String password;

  const PasswordStrengthIndicator({super.key, required this.password});

  @override
  Widget build(BuildContext context) {
    final criteria = PasswordStrengthUtil.evaluate(password);
    final strength = criteria.strength;
    final color = PasswordStrengthUtil.colorFor(strength);
    final labelKey = PasswordStrengthUtil.labelKeyFor(strength);

    final checks = <(bool, String)>[
      (criteria.minLength, '8+ таңба'),
      (criteria.hasUpper, 'Бас әріп (A-Z)'),
      (criteria.hasLower, 'Кіші әріп (a-z)'),
      (criteria.hasDigit, 'Сан (0-9)'),
      (criteria.hasSpecial, 'Арнайы таңба (!@#...)'),
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(4),
          child: LinearProgressIndicator(
            value: criteria.score / 5,
            minHeight: 6,
            backgroundColor: Theme.of(context).colorScheme.outline,
            valueColor: AlwaysStoppedAnimation(color),
          ),
        ),
        const SizedBox(height: 6),
        Text(
          _label(labelKey),
          style: Theme.of(context)
              .textTheme
              .bodySmall
              ?.copyWith(color: color, fontWeight: FontWeight.w600),
        ),
        const SizedBox(height: 8),
        Wrap(
          spacing: 12,
          runSpacing: 4,
          children: checks
              .map((c) => _CheckItem(passed: c.$1, label: c.$2))
              .toList(),
        ),
      ],
    );
  }

  String _label(String key) => switch (key) {
        'passwordWeak' => 'Әлсіз пароль',
        'passwordMedium' => 'Орташа пароль',
        'passwordStrong' => 'Жақсы пароль',
        _ => '',
      };
}

class _CheckItem extends StatelessWidget {
  final bool passed;
  final String label;

  const _CheckItem({required this.passed, required this.label});

  @override
  Widget build(BuildContext context) {
    final color = passed
        ? Theme.of(context).colorScheme.primary
        : Theme.of(context).colorScheme.outline;
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(
          passed ? Icons.check_circle_rounded : Icons.circle_outlined,
          size: 14,
          color: color,
        ),
        const SizedBox(width: 4),
        Text(label, style: Theme.of(context).textTheme.bodySmall?.copyWith(color: color)),
      ],
    );
  }
}
