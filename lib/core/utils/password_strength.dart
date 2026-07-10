import 'package:flutter/material.dart';
import '../theme/app_colors.dart';

enum PasswordStrength { weak, medium, strong }

class PasswordCriteria {
  final bool minLength;
  final bool hasUpper;
  final bool hasLower;
  final bool hasDigit;
  final bool hasSpecial;

  const PasswordCriteria({
    required this.minLength,
    required this.hasUpper,
    required this.hasLower,
    required this.hasDigit,
    required this.hasSpecial,
  });

  int get score =>
      [minLength, hasUpper, hasLower, hasDigit, hasSpecial]
          .where((c) => c)
          .length;

  PasswordStrength get strength {
    if (score <= 2) return PasswordStrength.weak;
    if (score <= 4) return PasswordStrength.medium;
    return PasswordStrength.strong;
  }

  static const empty = PasswordCriteria(
    minLength: false,
    hasUpper: false,
    hasLower: false,
    hasDigit: false,
    hasSpecial: false,
  );
}

abstract class PasswordStrengthUtil {
  PasswordStrengthUtil._();

  static PasswordCriteria evaluate(String password) {
    return PasswordCriteria(
      minLength: password.length >= 8,
      hasUpper: password.contains(RegExp(r'[A-Z]')),
      hasLower: password.contains(RegExp(r'[a-z]')),
      hasDigit: password.contains(RegExp(r'[0-9]')),
      hasSpecial: password.contains(RegExp(r'[!@#\$%\^&\*(),.?":{}|<>_\-]')),
    );
  }

  static Color colorFor(PasswordStrength s) => switch (s) {
        PasswordStrength.weak => AppColors.strengthWeak,
        PasswordStrength.medium => AppColors.strengthMedium,
        PasswordStrength.strong => AppColors.strengthStrong,
      };

  static String labelKeyFor(PasswordStrength s) => switch (s) {
        PasswordStrength.weak => 'passwordWeak',
        PasswordStrength.medium => 'passwordMedium',
        PasswordStrength.strong => 'passwordStrong',
      };
}
