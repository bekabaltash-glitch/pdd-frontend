import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../data/datasources/auth_local_datasource.dart';
import '../../data/repositories/auth_repository_impl.dart';
import '../../domain/entities/user_entity.dart';
import '../../domain/repositories/auth_repository.dart';

final authLocalDatasourceProvider = Provider((ref) => AuthLocalDatasource());

final authRepositoryProvider = Provider<AuthRepository>((ref) {
  return AuthRepositoryImpl(ref.watch(authLocalDatasourceProvider));
});

/// Holds the current logged-in / guest user. Null = not authenticated.
final authProvider =
    AsyncNotifierProvider<AuthNotifier, UserEntity?>(AuthNotifier.new);

class AuthNotifier extends AsyncNotifier<UserEntity?> {
  @override
  Future<UserEntity?> build() {
    return ref.read(authRepositoryProvider).getCurrentUser();
  }

  Future<bool> login(String identifier, String password) async {
    final repo = ref.read(authRepositoryProvider);
    final result = await repo.login(identifier: identifier, password: password);
    return result.when(
      success: (user) {
        state = AsyncData(user);
        return true;
      },
      failure: (_) => false,
    );
  }

  Future<String?> register({
    required String name,
    required String surname,
    required String phone,
    required String email,
    required String password,
    DateTime? birthDate,
    String? gender,
  }) async {
    final repo = ref.read(authRepositoryProvider);
    final result = await repo.register(
      name: name,
      surname: surname,
      phone: phone,
      email: email,
      password: password,
      birthDate: birthDate,
      gender: gender,
    );
    return result.when(
      success: (user) {
        state = AsyncData(user);
        return null;
      },
      failure: (e) => e.messageKey,
    );
  }

  Future<void> continueAsGuest({
    required String language,
    required String theme,
  }) async {
    final user = await ref
        .read(authRepositoryProvider)
        .continueAsGuest(language: language, theme: theme);
    state = AsyncData(user);
  }

  Future<void> logout() async {
    await ref.read(authRepositoryProvider).logout();
    state = const AsyncData(null);
  }

  Future<void> refresh() async {
    state = const AsyncLoading();
    state = AsyncData(await ref.read(authRepositoryProvider).getCurrentUser());
  }
}

final isGuestProvider = Provider<bool>((ref) {
  final user = ref.watch(authProvider).valueOrNull;
  return user?.isGuest ?? false;
});
