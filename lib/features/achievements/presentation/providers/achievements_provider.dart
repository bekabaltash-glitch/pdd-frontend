import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/network/network_providers.dart';
import '../../../points/presentation/providers/points_provider.dart';
import '../../data/repositories/api_achievements_repository.dart';
import '../../domain/entities/achievement_entity.dart';

final achievementsRepositoryProvider = Provider((ref) {
  return ApiAchievementsRepository(ref.watch(apiClientProvider));
});

final achievementsProvider =
    AsyncNotifierProvider<AchievementsNotifier, List<AchievementEntity>>(
        AchievementsNotifier.new);

class AchievementsNotifier extends AsyncNotifier<List<AchievementEntity>> {
  @override
  Future<List<AchievementEntity>> build() =>
      ref.read(achievementsRepositoryProvider).getAll();

  /// Calls the server unlock endpoint (idempotent). If this call is what
  /// triggers the unlock, the server has already credited the points —
  /// refresh both lists so the UI reflects it.
  Future<void> tryUnlock(String id) async {
    final justUnlocked = await ref.read(achievementsRepositoryProvider).unlock(id);
    if (justUnlocked) {
      state = AsyncData(await ref.read(achievementsRepositoryProvider).getAll());
      await ref.read(pointsBalanceProvider.notifier).refresh();
    }
  }

  Future<void> refresh() async {
    state = AsyncData(await ref.read(achievementsRepositoryProvider).getAll());
  }
}
