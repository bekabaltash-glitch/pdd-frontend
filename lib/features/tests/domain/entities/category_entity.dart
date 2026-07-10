class CategoryEntity {
  final String id;
  final String nameKk;
  final String nameRu;
  final int questionCount;
  final bool isPremium;
  final int pricePoints;

  const CategoryEntity({
    required this.id,
    required this.nameKk,
    required this.nameRu,
    required this.questionCount,
    this.isPremium = false,
    this.pricePoints = 0,
  });

  static const List<CategoryEntity> mockCategories = [
    CategoryEntity(
      id: 'cat_basics',
      nameKk: 'Негізгі ережелер',
      nameRu: 'Основные правила',
      questionCount: 40,
    ),
    CategoryEntity(
      id: 'cat_signs',
      nameKk: 'Жол белгілері',
      nameRu: 'Дорожные знаки',
      questionCount: 40,
    ),
    CategoryEntity(
      id: 'cat_markings',
      nameKk: 'Жол разметкасы',
      nameRu: 'Разметка',
      questionCount: 40,
      isPremium: true,
      pricePoints: 500,
    ),
    CategoryEntity(
      id: 'cat_safety',
      nameKk: 'Қауіпсіздік',
      nameRu: 'Безопасность',
      questionCount: 40,
      isPremium: true,
      pricePoints: 800,
    ),
    CategoryEntity(
      id: 'cat_exam_sim',
      nameKk: 'Емтихан симуляциясы',
      nameRu: 'Симуляция экзамена',
      questionCount: 40,
      isPremium: true,
      pricePoints: 1500,
    ),
  ];
}
