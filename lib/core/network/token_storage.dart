import 'package:flutter_secure_storage/flutter_secure_storage.dart';

/// Stores the JWT access token securely (Keychain on iOS, Keystore on
/// Android) instead of SharedPreferences, since this token authenticates
/// every API call.
class TokenStorage {
  static const _key = 'access_token';
  final _storage = const FlutterSecureStorage();

  Future<void> save(String token) => _storage.write(key: _key, value: token);

  Future<String?> read() => _storage.read(key: _key);

  Future<void> clear() => _storage.delete(key: _key);
}
