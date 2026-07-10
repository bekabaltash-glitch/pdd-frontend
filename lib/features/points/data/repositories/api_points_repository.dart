import '../../../../core/constants/api_constants.dart';
import '../../../../core/network/api_client.dart';
import '../../domain/entities/point_transaction_entity.dart';
import '../../domain/repositories/points_repository.dart';

/// Talks to the real backend's /points/* endpoints (see backend v1.1).
/// Drop-in replacement for PointsRepositoryImpl (mock) — same interface.
class ApiPointsRepository implements PointsRepository {
  final ApiClient api;

  ApiPointsRepository(this.api);

  @override
  Future<int> getBalance() {
    return api.get<int>(
      ApiConstants.pointsBalance,
      (data) => data['balance'] as int,
    );
  }

  @override
  Future<List<PointTransactionEntity>> getLedger() {
    return api.get<List<PointTransactionEntity>>(
      ApiConstants.pointsHistory,
      (data) => (data as List)
          .map((json) => PointTransactionEntity(
                id: json['id'].toString(),
                direction: json['direction'] == 'earn'
                    ? PointDirection.earn
                    : PointDirection.spend,
                amount: json['amount'] as int,
                descriptionKk: json['description_kk'] as String,
                descriptionRu: json['description_ru'] as String,
                createdAt: DateTime.parse(json['created_at'] as String),
                balanceAfter: json['balance_after'] as int,
              ))
          .toList(),
    );
  }

  @override
  Future<void> earn({
    required int amount,
    required String descriptionKk,
    required String descriptionRu,
  }) async {
    // Server-side only (awarded automatically on exam submit / achievement
    // unlock) — no client-callable "earn" endpoint by design, to prevent
    // a modified client from awarding itself points.
    throw UnimplementedError(
      'Points are awarded server-side. Nothing to call from the client.',
    );
  }

  @override
  Future<bool> spend({
    required int amount,
    required String descriptionKk,
    required String descriptionRu,
  }) async {
    try {
      await api.post(
        ApiConstants.pointsSpend,
        (data) => data,
        body: {
          'amount': amount,
          'description_kk': descriptionKk,
          'description_ru': descriptionRu,
        },
      );
      return true;
    } catch (_) {
      return false;
    }
  }

  @override
  Future<void> createPendingRequest({
    required int points,
    required int priceTenge,
  }) async {
    await api.post(
      ApiConstants.pointsPurchaseRequest,
      (data) => data,
      body: {'points': points, 'price_tenge': priceTenge},
    );
  }
}
