enum PointRequestStatus { pending, confirmed, cancelled }

class PointRequestEntity {
  final String id;
  final int points;
  final int priceTenge;
  final PointRequestStatus status;
  final DateTime createdAt;

  const PointRequestEntity({
    required this.id,
    required this.points,
    required this.priceTenge,
    required this.status,
    required this.createdAt,
  });
}
