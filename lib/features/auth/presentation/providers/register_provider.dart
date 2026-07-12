import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/utils/validators.dart';
import '../states/register_state.dart';
import 'auth_provider.dart';

final registerProvider =
    NotifierProvider<RegisterNotifier, RegisterState>(RegisterNotifier.new);

class RegisterNotifier extends Notifier<RegisterState> {
  @override
  RegisterState build() => const RegisterState();

  void setFirstName(String v) => state = state.copyWith(firstName: v);
  void setPhone(String v) => state = state.copyWith(phone: v);
  void setEmail(String v) => state = state.copyWith(email: v);
  void setPassword(String v) => state = state.copyWith(password: v);
  void setConfirmPassword(String v) =>
      state = state.copyWith(confirmPassword: v);
  void setTermsAccepted(bool v) => state = state.copyWith(termsAccepted: v);

  Future<String?> submit() async {
    if (!state.isFormValid) return null;
    state = state.copyWith(isLoading: true, clearError: true);
    final errorKey = await ref.read(authProvider.notifier).register(
          name: state.firstName.trim(),
          surname: '',
          phone: Validators.normalizePhone(state.phone),
          email: state.email.trim(),
          password: state.password,
        );
    if (errorKey != null) {
      state = state.copyWith(isLoading: false, errorMessageKey: errorKey);
      return null;
    }
    state = state.copyWith(isLoading: false);
    return errorKey;
  }
}