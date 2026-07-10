import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../states/login_state.dart';
import 'auth_provider.dart';

final loginProvider =
    NotifierProvider<LoginNotifier, LoginState>(LoginNotifier.new);

class LoginNotifier extends Notifier<LoginState> {
  @override
  LoginState build() => const LoginState();

  void setMethod(LoginMethod method) =>
      state = state.copyWith(method: method, clearError: true);

  void setIdentifier(String value) =>
      state = state.copyWith(identifier: value, clearError: true);

  void setPassword(String value) =>
      state = state.copyWith(password: value, clearError: true);

  void toggleRememberMe(bool value) => state = state.copyWith(rememberMe: value);

  Future<bool> submit() async {
    if (!state.isFormValid) return false;
    state = state.copyWith(isLoading: true, clearError: true);
    final ok = await ref
        .read(authProvider.notifier)
        .login(state.identifier.trim(), state.password);
    if (!ok) {
      state = state.copyWith(
        isLoading: false,
        errorMessageKey: 'errorAuthFailed',
      );
      return false;
    }
    state = state.copyWith(isLoading: false);
    return true;
  }
}
