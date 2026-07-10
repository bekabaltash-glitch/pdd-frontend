import '../../../../core/constants/api_constants.dart';
import '../../../../core/network/api_client.dart';
import '../../domain/entities/achievement_entity.dart';

class ApiAchievementsRepository {
  final ApiClient api;

  ApiAchievementsRepository(this.api);

  Future<List<AchievementEntity>> getAll() {
    return api.get<List<AchievementEntity>>(
      ApiConstants.achievements,
      (data) => (data as List)
          .map((json) => AchievementEntity(
                id: json['id'] as String,
                titleKk: json['title_kk'] as String,
                titleRu: json['title_ru'] as String,
                descriptionKk: json['description_kk'] as String,
                descriptionRu: json['description_ru'] as String,
                reward: json['reward'] as int,
                unlocked: json['unlocked'] as bool,
              ))
          .toList(),
    );
  }

  /// Idempotent — safe to call even if already unlocked (server no-ops).
  /// Returns true if this call is what triggered the unlock (and thus
  /// awarded points server-side).
  Future<bool> unlock(String id) {
    return api.post<bool>(
      ApiConstants.achievementUnlock(id),
      (data) => data['newly_unlocked'] as bool? ?? false,
    );
  }
}
