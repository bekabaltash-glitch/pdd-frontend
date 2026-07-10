import '../entities/point_transaction_entity.dart';

abstract class PointsRepository {
  Future<int> getBalance();
  Future<List<PointTransactionEntity>> getLedger();
  Future<void> earn({
    required int amount,
    required String descriptionKk,
    required String descriptionRu,
  });
  Future<bool> spend({
    required int amount,
    required String descriptionKk,
    required String descriptionRu,
  });
  Future<void> createPendingRequest({
    required int points,
    required int priceTenge,
  });
}
