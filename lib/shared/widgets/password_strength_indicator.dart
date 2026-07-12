import 'package:flutter/material.dart';
import '../../core/utils/password_strength.dart';

class PasswordStrengthIndicator extends StatelessWidget {
  final String password;
  final bool isKazakh;

  const PasswordStrengthIndicator({
    super.key,
    required this.password,
    this.isKazakh = true,
  });

  @override
  Widget build(BuildContext context) {
    final criteria = PasswordStrengthUtil.evaluate(password);
    final strength = criteria.strength;
    final color = PasswordStrengthUtil.colorFor(strength);

    final checks = <(bool, String)>[
      (criteria.minLength, isKazakh ? '8+ таңба' : '8+ символов'),
      (criteria.hasUpper, isKazakh ? 'Бас әріп (A-Z)' : 'Заглавная буква (A-Z)'),
      (criteria.hasLower, isKazakh ? 'Кіші әріп (a-z)' : 'Строчная буква (a-z)'),
      (criteria.hasDigit, isKazakh ? 'Сан (0-9)' : 'Цифра (0-9)'),
      (criteria.hasSpecial, isKazakh ? 'Арнайы таңба (!@#...)' : 'Спецсимвол (!@#...)'),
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
          _label(strength),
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

  String _label(PasswordStrength strength) {
    if (isKazakh) {
      return switch (strength) {
        PasswordStrength.weak => 'Әлсіз пароль',
        PasswordStrength.medium => 'Орташа пароль',
        PasswordStrength.strong => 'Жақсы пароль',
      };
    }
    return switch (strength) {
      PasswordStrength.weak => 'Слабый пароль',
      PasswordStrength.medium => 'Средний пароль',
      PasswordStrength.strong => 'Надёжный пароль',
    };
  }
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