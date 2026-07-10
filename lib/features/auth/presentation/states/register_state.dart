class RegisterState {
  final String firstName;
  final String lastName;
  final DateTime? birthDate;
  final String? gender;
  final String phone;
  final String email;
  final String password;
  final String confirmPassword;
  final String inviteCode;
  final bool termsAccepted;
  final bool isLoading;
  final String? errorMessageKey;

  const RegisterState({
    this.firstName = '',
    this.lastName = '',
    this.birthDate,
    this.gender,
    this.phone = '',
    this.email = '',
    this.password = '',
    this.confirmPassword = '',
    this.inviteCode = '',
    this.termsAccepted = false,
    this.isLoading = false,
    this.errorMessageKey,
  });

  bool get isFormValid =>
      firstName.trim().length >= 2 &&
      lastName.trim().length >= 2 &&
      phone.isNotEmpty &&
      email.isNotEmpty &&
      password.length >= 8 &&
      password == confirmPassword &&
      termsAccepted;

  RegisterState copyWith({
    String? firstName,
    String? lastName,
    DateTime? birthDate,
    String? gender,
    String? phone,
    String? email,
    String? password,
    String? confirmPassword,
    String? inviteCode,
    bool? termsAccepted,
    bool? isLoading,
    String? errorMessageKey,
    bool clearError = false,
  }) {
    return RegisterState(
      firstName: firstName ?? this.firstName,
      lastName: lastName ?? this.lastName,
      birthDate: birthDate ?? this.birthDate,
      gender: gender ?? this.gender,
      phone: phone ?? this.phone,
      email: email ?? this.email,
      password: password ?? this.password,
      confirmPassword: confirmPassword ?? this.confirmPassword,
      inviteCode: inviteCode ?? this.inviteCode,
      termsAccepted: termsAccepted ?? this.termsAccepted,
      isLoading: isLoading ?? this.isLoading,
      errorMessageKey:
          clearError ? null : (errorMessageKey ?? this.errorMessageKey),
    );
  }
}
