import '../../../../core/constants/api_constants.dart';
import '../../../../core/error/app_exception.dart';
import '../../../../core/error/app_result.dart';
import '../../../../core/network/api_client.dart';
import '../models/user_model.dart';

/// Talks to the real FastAPI backend's phone+SMS auth flow:
///   POST /auth/register {phone_number, name}  → sends SMS
///   POST /auth/login {phone_number}           → sends SMS
///   POST /auth/verify-sms {phone_number, code} → {access_token, user}
///   GET  /auth/me                              → current user (session restore)
///
/// This REPLACES the mock email/password AuthRepository for any build
/// that talks to a real backend. The UI (login/register pages) needs to
/// collect phone + SMS code instead of email + password — see the
/// PhoneAuthNotifier for the 2-step flow this implies.
class PhoneAuthRepository {
  final ApiClient api;

  PhoneAuthRepository(this.api);

  /// Step 1a — new user. Backend creates the account and "sends" an SMS code.
  Future<AppResult<void>> register({
    required String phoneNumber,
    required String name,
  }) async {
    try {
      await api.post(
        ApiConstants.register,
        (data) => data,
        body: {'phone_number': phoneNumber, 'name': name},
      );
      return const AppSuccess(null);
    } on AppException catch (e) {
      return AppFailure(e);
    }
  }

  /// Step 1b — existing user. Backend "sends" an SMS code.
  Future<AppResult<void>> login({required String phoneNumber}) async {
    try {
      await api.post(
        ApiConstants.login,
        (data) => data,
        body: {'phone_number': phoneNumber},
      );
      return const AppSuccess(null);
    } on AppException catch (e) {
      return AppFailure(e);
    }
  }

  /// Step 2 — verify the SMS code. On success, persists the JWT and
  /// returns the logged-in user.
  Future<AppResult<UserModel>> verifySms({
    required String phoneNumber,
    required String code,
  }) async {
    try {
      final data = await api.postRaw(
        ApiConstants.verifySms,
        body: {'phone_number': phoneNumber, 'code': code},
      );
      final token = data['access_token'] as String;
      await api.tokenStorage.save(token);
      final user = UserModel.fromApiJson(data['user'] as Map<String, dynamic>);
      return AppSuccess(user);
    } on AppException catch (e) {
      return AppFailure(e);
    }
  }

  /// Restores the session on cold start using the stored token.
  Future<UserModel?> getMe() async {
    final token = await api.tokenStorage.read();
    if (token == null) return null;
    try {
      return await api.get<UserModel>(
        ApiConstants.me,
        (data) => UserModel.fromApiJson(data as Map<String, dynamic>),
      );
    } on AppException {
      return null;
    }
  }

  Future<void> logout() => api.tokenStorage.clear();
}
