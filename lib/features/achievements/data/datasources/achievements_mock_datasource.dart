import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../../../../core/constants/storage_keys.dart';
import '../../domain/entities/achievement_entity.dart';

class AchievementsMockDatasource {
  Future<List<AchievementEntity>> getAll() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(StorageKeys.achievements);
    final Map<String, dynamic> unlockedMap =
        raw != null ? jsonDecode(raw) as Map<String, dynamic> : {};

    return AchievementEntity.mockCatalog
        .map((a) => a.copyWith(unlocked: unlockedMap[a.id] == true))
        .toList();
  }

  Future<bool> unlock(String id) async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(StorageKeys.achievements);
    final Map<String, dynamic> unlockedMap =
        raw != null ? jsonDecode(raw) as Map<String, dynamic> : {};
    if (unlockedMap[id] == true) return false; // already unlocked
    unlockedMap[id] = true;
    await prefs.setString(StorageKeys.achievements, jsonEncode(unlockedMap));
    return true;
  }
}
