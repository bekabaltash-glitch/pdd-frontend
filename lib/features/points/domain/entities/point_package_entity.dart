class PointPackageEntity {
  final String id;
  final int points;
  final int priceTenge;
  final int bonus;

  const PointPackageEntity({
    required this.id,
    required this.points,
    required this.priceTenge,
    this.bonus = 0,
  });

  int get totalPoints => points + bonus;

  static const List<PointPackageEntity> mockPackages = [
    PointPackageEntity(id: 'pkg_500', points: 500, priceTenge: 2500),
    PointPackageEntity(id: 'pkg_1500', points: 1500, priceTenge: 6500, bonus: 100),
    PointPackageEntity(id: 'pkg_5000', points: 5000, priceTenge: 19900, bonus: 500),
  ];
}
