import '../../../../core/error/app_result.dart';
import '../entities/user_entity.dart';

abstract class AuthRepository {
  Future<UserEntity?> getCurrentUser();

  Future<AppResult<UserEntity>> login({
    required String identifier, // email or phone
    required String password,
  });

  Future<AppResult<UserEntity>> register({
    required String name,
    required String surname,
    required String phone,
    required String email,
    required String password,
    DateTime? birthDate,
    String? gender,
    String? inviteCode,
  });

  Future<UserEntity> continueAsGuest({
    required String language,
    required String theme,
  });

  Future<AppResult<void>> updateProfile(UserEntity updated);

  Future<AppResult<void>> changePassword({
    required String currentPassword,
    required String newPassword,
  });

  Future<AppResult<void>> requestPasswordReset(String identifier);

  Future<void> logout();

  Future<void> deleteAccount();
}
