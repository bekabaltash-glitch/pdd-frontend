class RegisterState {
  final String firstName;
  final String phone;
  final String email;
  final String password;
  final String confirmPassword;
  final bool termsAccepted;
  final bool isLoading;
  final String? errorMessageKey;

  const RegisterState({
    this.firstName = '',
    this.phone = '',
    this.email = '',
    this.password = '',
    this.confirmPassword = '',
    this.termsAccepted = false,
    this.isLoading = false,
    this.errorMessageKey,
  });

  bool get isFormValid =>
      firstName.trim().length >= 2 &&
      phone.isNotEmpty &&
      email.isNotEmpty &&
      password.length >= 8 &&
      password == confirmPassword &&
      termsAccepted;

  RegisterState copyWith({
    String? firstName,
    String? phone,
    String? email,
    String? password,
    String? confirmPassword,
    bool? termsAccepted,
    bool? isLoading,
    String? errorMessageKey,
    bool clearError = false,
  }) {
    return RegisterState(
      firstName: firstName ?? this.firstName,
      phone: phone ?? this.phone,
      email: email ?? this.email,
      password: password ?? this.password,
      confirmPassword: confirmPassword ?? this.confirmPassword,
      termsAccepted: termsAccepted ?? this.termsAccepted,
      isLoading: isLoading ?? this.isLoading,
      errorMessageKey:
          clearError ? null : (errorMessageKey ?? this.errorMessageKey),
    );
  }
}
