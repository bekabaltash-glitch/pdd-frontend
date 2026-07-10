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
  void setLastName(String v) => state = state.copyWith(lastName: v);
  void setBirthDate(DateTime? v) => state = state.copyWith(birthDate: v);
  void setGender(String? v) => state = state.copyWith(gender: v);
  void setPhone(String v) => state = state.copyWith(phone: v);
  void setEmail(String v) => state = state.copyWith(email: v);
  void setPassword(String v) => state = state.copyWith(password: v);
  void setConfirmPassword(String v) =>
      state = state.copyWith(confirmPassword: v);
  void setInviteCode(String v) => state = state.copyWith(inviteCode: v);
  void setTermsAccepted(bool v) => state = state.copyWith(termsAccepted: v);

  Future<bool> submit() async {
    if (!state.isFormValid) return false;
    state = state.copyWith(isLoading: true, clearError: true);
    final errorKey = await ref.read(authProvider.notifier).register(
          name: state.firstName.trim(),
          surname: state.lastName.trim(),
          phone: Validators.normalizePhone(state.phone),
          email: state.email.trim(),
          password: state.password,
          birthDate: state.birthDate,
          gender: state.gender,
        );
    if (errorKey != null) {
      state = state.copyWith(isLoading: false, errorMessageKey: errorKey);
      return false;
    }
    state = state.copyWith(isLoading: false);
    return true;
  }
}
