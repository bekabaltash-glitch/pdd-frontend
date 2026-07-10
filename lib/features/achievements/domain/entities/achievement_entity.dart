class AchievementEntity {
  final String id;
  final String titleKk;
  final String titleRu;
  final String descriptionKk;
  final String descriptionRu;
  final int reward;
  final bool unlocked;
  final double progress; // 0..1

  const AchievementEntity({
    required this.id,
    required this.titleKk,
    required this.titleRu,
    required this.descriptionKk,
    required this.descriptionRu,
    required this.reward,
    this.unlocked = false,
    this.progress = 0,
  });

  AchievementEntity copyWith({bool? unlocked, double? progress}) =>
      AchievementEntity(
        id: id,
        titleKk: titleKk,
        titleRu: titleRu,
        descriptionKk: descriptionKk,
        descriptionRu: descriptionRu,
        reward: reward,
        unlocked: unlocked ?? this.unlocked,
        progress: progress ?? this.progress,
      );

  static const List<AchievementEntity> mockCatalog = [
    AchievementEntity(
      id: 'ach_first',
      titleKk: 'Алғашқы қадам',
      titleRu: 'Первый шаг',
      descriptionKk: '1 тест тапсыру',
      descriptionRu: 'Пройти 1 тест',
      reward: 50,
    ),
    AchievementEntity(
      id: 'ach_flawless',
      titleKk: 'Қатесіз',
      titleRu: 'Без ошибок',
      descriptionKk: 'Демо тесттегі 0 қате',
      descriptionRu: '0 ошибок в демо-тесте',
      reward: 100,
    ),
    AchievementEntity(
      id: 'ach_streak7',
      titleKk: 'Жүйелі',
      titleRu: 'Постоянство',
      descriptionKk: '7 күн қатарынан',
      descriptionRu: '7 дней подряд',
      reward: 200,
    ),
    AchievementEntity(
      id: 'ach_master',
      titleKk: 'Санат шебері',
      titleRu: 'Мастер категории',
      descriptionKk: 'Бір санатта 100%',
      descriptionRu: '100% в одной категории',
      reward: 300,
    ),
    AchievementEntity(
      id: 'ach_exam5',
      titleKk: 'Емтиханға дайын',
      titleRu: 'Готов к экзамену',
      descriptionKk: '5 емтихан режимін өту',
      descriptionRu: 'Пройти 5 экзаменов',
      reward: 500,
    ),
  ];
}
