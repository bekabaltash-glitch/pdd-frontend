abstract class Validators {
  Validators._();

  static final _phoneRegex = RegExp(r'^\+7[0-9]{10}$');
  static final _emailRegex =
      RegExp(r'^[\w.+-]+@[\w-]+\.[a-zA-Z]{2,}$');
  static final _nameRegex = RegExp(r"^[a-zA-Zа-яА-ЯәғқңөұүһіӘҒҚҢӨҰҮҺІ\-\s]{2,}$");

  static String? phone(String? value) {
    if (value == null || value.isEmpty) return 'phoneInvalid';
    return _phoneRegex.hasMatch(value) ? null : 'phoneInvalid';
  }

  static String? email(String? value) {
    if (value == null || value.isEmpty) return 'emailInvalid';
    return _emailRegex.hasMatch(value) ? null : 'emailInvalid';
  }

  static String? name(String? value) {
    if (value == null || value.trim().length < 2) return 'nameInvalid';
    return _nameRegex.hasMatch(value.trim()) ? null : 'nameInvalid';
  }

  static String? password(String? value) {
    if (value == null || value.length < 8) return 'passwordTooShort';
    final hasUpper = value.contains(RegExp(r'[A-Z]'));
    final hasLower = value.contains(RegExp(r'[a-z]'));
    final hasDigit = value.contains(RegExp(r'[0-9]'));
    final hasSpecial = value.contains(RegExp(r'[!@#\$%\^&\*(),.?":{}|<>_\-]'));
    if (hasUpper && hasLower && hasDigit && hasSpecial) return null;
    return 'passwordWeakRules';
  }

  static String? confirmPassword(String? value, String original) {
    if (value != original) return 'passwordMismatch';
    return null;
  }

  static String? required(String? value) {
    if (value == null || value.trim().isEmpty) return 'fieldRequired';
    return null;
  }

  /// Formats raw digits into +7 (___) ___ __ __ storage format +7XXXXXXXXXX
  static String normalizePhone(String raw) {
    final digits = raw.replaceAll(RegExp(r'[^0-9]'), '');
    final trimmed = digits.startsWith('7') || digits.startsWith('8')
        ? digits.substring(1)
        : digits;
    return '+7$trimmed';
  }
}
