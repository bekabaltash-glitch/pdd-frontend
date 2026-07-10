import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/network/network_providers.dart';
import '../../data/models/user_model.dart';
import '../../data/repositories/phone_auth_repository.dart';

final phoneAuthRepositoryProvider = Provider((ref) {
  return PhoneAuthRepository(ref.watch(apiClientProvider));
});

enum PhoneAuthStep { enterPhone, enterCode }

class PhoneAuthState {
  final PhoneAuthStep step;
  final String phone;
  final String name; // only used for register
  final bool isRegister;
  final bool isLoading;
  final String? error;

  const PhoneAuthState({
    this.step = PhoneAuthStep.enterPhone,
    this.phone = '',
    this.name = '',
    this.isRegister = false,
    this.isLoading = false,
    this.error,
  });

  PhoneAuthState copyWith({
    PhoneAuthStep? step,
    String? phone,
    String? name,
    bool? isRegister,
    bool? isLoading,
    String? error,
    bool clearError = false,
  }) {
    return PhoneAuthState(
      step: step ?? this.step,
      phone: phone ?? this.phone,
      name: name ?? this.name,
      isRegister: isRegister ?? this.isRegister,
      isLoading: isLoading ?? this.isLoading,
      error: clearError ? null : (error ?? this.error),
    );
  }
}

/// Current app user, restored from the stored JWT on cold start.
final currentUserProvider =
    AsyncNotifierProvider<CurrentUserNotifier, UserModel?>(
        CurrentUserNotifier.new);

class CurrentUserNotifier extends AsyncNotifier<UserModel?> {
  @override
  Future<UserModel?> build() {
    return ref.read(phoneAuthRepositoryProvider).getMe();
  }

  void setUser(UserModel user) => state = AsyncData(user);

  Future<void> logout() async {
    await ref.read(phoneAuthRepositoryProvider).logout();
    state = const AsyncData(null);
  }

  Future<void> refresh() async {
    state = AsyncData(await ref.read(phoneAuthRepositoryProvider).getMe());
  }
}

final phoneAuthProvider =
    NotifierProvider<PhoneAuthNotifier, PhoneAuthState>(PhoneAuthNotifier.new);

class PhoneAuthNotifier extends Notifier<PhoneAuthState> {
  @override
  PhoneAuthState build() => const PhoneAuthState();

  void start({required bool isRegister}) =>
      state = PhoneAuthState(isRegister: isRegister);

  void setPhone(String v) => state = state.copyWith(phone: v, clearError: true);
  void setName(String v) => state = state.copyWith(name: v, clearError: true);

  /// Step 1 — request an SMS code.
  Future<bool> requestCode() async {
    state = state.copyWith(isLoading: true, clearError: true);
    final repo = ref.read(phoneAuthRepositoryProvider);
    final result = state.isRegister
        ? await repo.register(phoneNumber: state.phone, name: state.name)
        : await repo.login(phoneNumber: state.phone);
    return result.when(
      success: (_) {
        state = state.copyWith(isLoading: false, step: PhoneAuthStep.enterCode);
        return true;
      },
      failure: (e) {
        state = state.copyWith(isLoading: false, error: e.messageKey);
        return false;
      },
    );
  }

  /// Step 2 — verify the 4-digit code.
  Future<bool> verifyCode(String code) async {
    state = state.copyWith(isLoading: true, clearError: true);
    final repo = ref.read(phoneAuthRepositoryProvider);
    final result = await repo.verifySms(phoneNumber: state.phone, code: code);
    return result.when(
      success: (user) {
        ref.read(currentUserProvider.notifier).setUser(user);
        state = state.copyWith(isLoading: false);
        return true;
      },
      failure: (e) {
        state = state.copyWith(isLoading: false, error: 'Код қате');
        return false;
      },
    );
  }

  void backToPhoneStep() =>
      state = state.copyWith(step: PhoneAuthStep.enterPhone, clearError: true);
}
