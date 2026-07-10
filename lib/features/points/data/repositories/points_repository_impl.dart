import '../../domain/entities/point_transaction_entity.dart';
import '../../domain/repositories/points_repository.dart';
import '../datasources/points_local_datasource.dart';

class PointsRepositoryImpl implements PointsRepository {
  final PointsLocalDatasource local;

  PointsRepositoryImpl(this.local);

  @override
  Future<int> getBalance() => local.getBalance();

  @override
  Future<List<PointTransactionEntity>> getLedger() => local.getLedger();

  @override
  Future<void> earn({
    required int amount,
    required String descriptionKk,
    required String descriptionRu,
  }) =>
      local.earn(
          amount: amount, descriptionKk: descriptionKk, descriptionRu: descriptionRu);

  @override
  Future<bool> spend({
    required int amount,
    required String descriptionKk,
    required String descriptionRu,
  }) =>
      local.spend(
          amount: amount, descriptionKk: descriptionKk, descriptionRu: descriptionRu);

  @override
  Future<void> createPendingRequest({
    required int points,
    required int priceTenge,
  }) async {
    // MVP: request is only reflected via the WhatsApp deep link + snackbar;
    // no local persistence of pending requests needed beyond that (Section PTS_001).
  }
}
