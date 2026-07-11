import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../points/presentation/providers/points_provider.dart';
import '../../data/datasources/achievements_mock_datasource.dart';
import '../../domain/entities/achievement_entity.dart';

final achievementsDatasourceProvider =
    Provider((ref) => AchievementsMockDatasource());

final achievementsProvider =
    AsyncNotifierProvider<AchievementsNotifier, List<AchievementEntity>>(
        AchievementsNotifier.new);

class AchievementsNotifier extends AsyncNotifier<List<AchievementEntity>> {
  @override
  Future<List<AchievementEntity>> build() =>
      ref.read(achievementsDatasourceProvider).getAll();

  /// Call after relevant events (test finished, streak updated, etc).
  /// Awards points once per achievement id.
  Future<void> tryUnlock(String id) async {
    final ds = ref.read(achievementsDatasourceProvider);
    final justUnlocked = await ds.unlock(id);
    if (justUnlocked) {
      final achievement =
          AchievementEntity.mockCatalog.firstWhere((a) => a.id == id);
      await ref.read(pointsBalanceProvider.notifier).earn(
            amount: achievement.reward,
            descriptionKk: 'Жетістік: ${achievement.titleKk}',
            descriptionRu: 'Достижение: ${achievement.titleRu}',
          );
      state = AsyncData(await ds.getAll());
    }
  }

  Future<void> refresh() async {
    state = AsyncData(await ref.read(achievementsDatasourceProvider).getAll());
  }
}
