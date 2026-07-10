import 'dart:convert';
import 'package:crypto/crypto.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:uuid/uuid.dart';
import '../../../../core/constants/storage_keys.dart';
import '../models/user_model.dart';

/// Mock local auth datasource. No backend — all data lives in
/// SharedPreferences on-device. Replace with a real API-backed
/// implementation behind the same AuthRepository interface in Phase 2
/// backend integration (see Section 29 future hooks).
class AuthLocalDatasource {
  static const _uuid = Uuid();

  Future<UserModel?> getCurrentUser() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(StorageKeys.currentUser);
    if (raw == null) return null;
    return UserModel.decode(raw);
  }

  Future<void> saveCurrentUser(UserModel user) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(StorageKeys.currentUser, UserModel.encode(user));
    await prefs.setBool(StorageKeys.isGuest, user.isGuest);
  }

  Future<void> clearCurrentUser() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(StorageKeys.currentUser);
    await prefs.setBool(StorageKeys.isGuest, false);
  }

  Future<List<UserModel>> _getRegisteredUsers() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getStringList(StorageKeys.registeredUsers) ?? [];
    return raw.map(UserModel.decode).toList();
  }

  Future<void> _saveRegisteredUsers(List<UserModel> users) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList(
      StorageKeys.registeredUsers,
      users.map(UserModel.encode).toList(),
    );
  }

  // TODO: secure hash with backend — this SHA256 is for MVP demonstration only.
  String hashPassword(String password) =>
      sha256.convert(utf8.encode(password)).toString();

  Future<UserModel?> findByIdentifier(String identifier) async {
    final users = await _getRegisteredUsers();
    for (final u in users) {
      if (u.email == identifier || u.phone == identifier) return u;
    }
    return null;
  }

  Future<bool> identifierExists(String email, String phone) async {
    final users = await _getRegisteredUsers();
    return users.any((u) => u.email == email || u.phone == phone);
  }

  Future<UserModel> register({
    required String name,
    required String surname,
    required String phone,
    required String email,
    required String password,
    DateTime? birthDate,
    String? gender,
  }) async {
    final user = UserModel(
      id: 'USR-${_uuid.v4().substring(0, 8).toUpperCase()}',
      name: name,
      surname: surname,
      email: email,
      phone: phone,
      birthDate: birthDate,
      gender: gender,
      isGuest: false,
      pointsBalance: 100, // welcome bonus
      language: 'kk',
      theme: 'system',
      createdAt: DateTime.now(),
      passwordHash: hashPassword(password),
    );
    final users = await _getRegisteredUsers();
    users.add(user);
    await _saveRegisteredUsers(users);
    await saveCurrentUser(user);
    return user;
  }

  Future<UserModel> createGuest({
    required String language,
    required String theme,
  }) async {
    final user = UserModel(
      id: 'guest-${_uuid.v4().substring(0, 8)}',
      name: 'Қонақ',
      isGuest: true,
      pointsBalance: 150,
      language: language,
      theme: theme,
      createdAt: DateTime.now(),
    );
    await saveCurrentUser(user);
    return user;
  }

  Future<void> updateStoredUser(UserModel user) async {
    final users = await _getRegisteredUsers();
    final idx = users.indexWhere((u) => u.id == user.id);
    if (idx != -1) {
      users[idx] = user;
      await _saveRegisteredUsers(users);
    }
    await saveCurrentUser(user);
  }
}
