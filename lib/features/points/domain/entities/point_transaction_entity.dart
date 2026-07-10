enum PointDirection { earn, spend }

class PointTransactionEntity {
  final String id;
  final PointDirection direction;
  final int amount;
  final String descriptionKk;
  final String descriptionRu;
  final DateTime createdAt;
  final int balanceAfter;

  const PointTransactionEntity({
    required this.id,
    required this.direction,
    required this.amount,
    required this.descriptionKk,
    required this.descriptionRu,
    required this.createdAt,
    required this.balanceAfter,
  });

  Map<String, dynamic> toJson() => {
        'id': id,
        'direction': direction.name,
        'amount': amount,
        'descriptionKk': descriptionKk,
        'descriptionRu': descriptionRu,
        'createdAt': createdAt.toIso8601String(),
        'balanceAfter': balanceAfter,
      };

  factory PointTransactionEntity.fromJson(Map<String, dynamic> json) =>
      PointTransactionEntity(
        id: json['id'] as String,
        direction: PointDirection.values.byName(json['direction'] as String),
        amount: json['amount'] as int,
        descriptionKk: json['descriptionKk'] as String,
        descriptionRu: json['descriptionRu'] as String,
        createdAt: DateTime.parse(json['createdAt'] as String),
        balanceAfter: json['balanceAfter'] as int,
      );
}
