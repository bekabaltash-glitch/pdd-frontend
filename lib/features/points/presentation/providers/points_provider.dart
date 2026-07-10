import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/network/network_providers.dart';
import '../../data/repositories/api_points_repository.dart';
import '../../domain/entities/point_transaction_entity.dart';
import '../../domain/repositories/points_repository.dart';

/// Real backend build — points balance/history/spend now come from the
/// FastAPI server (see backend v1.1's /points/* routes). Earning happens
/// server-side only (exam submit, achievement unlock), so
/// PointsBalanceNotifier.earn() is intentionally unavailable here; call
/// refresh() after any action that might have changed the balance server-side.
final pointsRepositoryProvider = Provider<PointsRepository>((ref) {
  return ApiPointsRepository(ref.watch(apiClientProvider));
});

final pointsBalanceProvider =
    AsyncNotifierProvider<PointsBalanceNotifier, int>(PointsBalanceNotifier.new);

class PointsBalanceNotifier extends AsyncNotifier<int> {
  @override
  Future<int> build() => ref.read(pointsRepositoryProvider).getBalance();

  Future<void> earn({
    required int amount,
    required String descriptionKk,
    required String descriptionRu,
  }) async {
    await ref.read(pointsRepositoryProvider).earn(
        amount: amount, descriptionKk: descriptionKk, descriptionRu: descriptionRu);
    state = AsyncData(await ref.read(pointsRepositoryProvider).getBalance());
    ref.invalidate(pointsLedgerProvider);
  }

  Future<bool> spend({
    required int amount,
    required String descriptionKk,
    required String descriptionRu,
  }) async {
    final ok = await ref.read(pointsRepositoryProvider).spend(
        amount: amount, descriptionKk: descriptionKk, descriptionRu: descriptionRu);
    if (ok) {
      state = AsyncData(await ref.read(pointsRepositoryProvider).getBalance());
      ref.invalidate(pointsLedgerProvider);
    }
    return ok;
  }

  Future<void> refresh() async {
    state = AsyncData(await ref.read(pointsRepositoryProvider).getBalance());
  }
}

final pointsLedgerProvider =
    FutureProvider.autoDispose<List<PointTransactionEntity>>((ref) {
  return ref.watch(pointsRepositoryProvider).getLedger();
});
