import '../../../../core/error/app_exception.dart';
import '../../../../core/error/app_result.dart';
import '../../domain/entities/user_entity.dart';
import '../../domain/repositories/auth_repository.dart';
import '../datasources/auth_local_datasource.dart';
import '../models/user_model.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthLocalDatasource local;

  AuthRepositoryImpl(this.local);

  @override
  Future<UserEntity?> getCurrentUser() => local.getCurrentUser();

  @override
  Future<AppResult<UserEntity>> login({
    required String identifier,
    required String password,
  }) async {
    await Future.delayed(const Duration(milliseconds: 800));
    final user = await local.findByIdentifier(identifier);
    if (user == null) {
      return AppFailure(AppException.auth());
    }
    final hash = local.hashPassword(password);
    if (user.passwordHash != hash) {
      return AppFailure(AppException.auth());
    }
    await local.saveCurrentUser(user);
    return AppSuccess(user);
  }

  @override
  Future<AppResult<UserEntity>> register({
    required String name,
    required String surname,
    required String phone,
    required String email,
    required String password,
    DateTime? birthDate,
    String? gender,
    String? inviteCode,
  }) async {
    await Future.delayed(const Duration(milliseconds: 800));
    final exists = await local.identifierExists(email, phone);
    if (exists) {
      return AppFailure(AppException.validation('errorAccountExists'));
    }
    final user = await local.register(
      name: name,
      surname: surname,
      phone: phone,
      email: email,
      password: password,
      birthDate: birthDate,
      gender: gender,
    );
    return AppSuccess(user);
  }

  @override
  Future<UserEntity> continueAsGuest({
    required String language,
    required String theme,
  }) {
    return local.createGuest(language: language, theme: theme);
  }

  @override
  Future<AppResult<void>> updateProfile(UserEntity updated) async {
    final current = await local.getCurrentUser();
    final model = UserModel.fromEntity(
      updated,
      passwordHash: current?.passwordHash,
    );
    await local.updateStoredUser(model);
    return const AppSuccess(null);
  }

  @override
  Future<AppResult<void>> changePassword({
    required String currentPassword,
    required String newPassword,
  }) async {
    final current = await local.getCurrentUser();
    if (current == null) return AppFailure(AppException.auth());
    if (current.passwordHash != local.hashPassword(currentPassword)) {
      return AppFailure(AppException.auth());
    }
    final updated = UserModel.fromEntity(
      current,
      passwordHash: local.hashPassword(newPassword),
    );
    await local.updateStoredUser(updated);
    return const AppSuccess(null);
  }

  @override
  Future<AppResult<void>> requestPasswordReset(String identifier) async {
    await Future.delayed(const Duration(milliseconds: 800));
    final user = await local.findByIdentifier(identifier);
    if (user == null) {
      return AppFailure(AppException.validation('errorAccountNotFound'));
    }
    // MVP: no real email/SMS sent — UI shows success message only.
    return const AppSuccess(null);
  }

  @override
  Future<void> logout() => local.clearCurrentUser();

  @override
  Future<void> deleteAccount() => local.clearCurrentUser();
}
