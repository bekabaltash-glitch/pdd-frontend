import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../auth/presentation/providers/auth_provider.dart';
import '../../data/datasources/points_local_datasource.dart';
import '../../data/repositories/points_repository_impl.dart';
import '../../domain/entities/point_transaction_entity.dart';
import '../../domain/repositories/points_repository.dart';

final pointsLocalDatasourceProvider = Provider((ref) {
  return PointsLocalDatasource(ref.watch(authLocalDatasourceProvider));
});

final pointsRepositoryProvider = Provider<PointsRepository>((ref) {
  return PointsRepositoryImpl(ref.watch(pointsLocalDatasourceProvider));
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
