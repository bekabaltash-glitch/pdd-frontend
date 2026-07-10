enum LoginMethod { email, phone }

class LoginState {
  final LoginMethod method;
  final String identifier;
  final String password;
  final bool rememberMe;
  final bool isLoading;
  final String? errorMessageKey;

  const LoginState({
    this.method = LoginMethod.email,
    this.identifier = '',
    this.password = '',
    this.rememberMe = false,
    this.isLoading = false,
    this.errorMessageKey,
  });

  bool get isFormValid =>
      identifier.trim().isNotEmpty && password.trim().length >= 8;

  LoginState copyWith({
    LoginMethod? method,
    String? identifier,
    String? password,
    bool? rememberMe,
    bool? isLoading,
    String? errorMessageKey,
    bool clearError = false,
  }) {
    return LoginState(
      method: method ?? this.method,
      identifier: identifier ?? this.identifier,
      password: password ?? this.password,
      rememberMe: rememberMe ?? this.rememberMe,
      isLoading: isLoading ?? this.isLoading,
      errorMessageKey:
          clearError ? null : (errorMessageKey ?? this.errorMessageKey),
    );
  }
}
