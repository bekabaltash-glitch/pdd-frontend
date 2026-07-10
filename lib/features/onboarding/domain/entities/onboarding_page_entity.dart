class OnboardingPageEntity {
  final String illustrationAsset;
  final String titleKk;
  final String bodyKk;
  final String titleRu;
  final String bodyRu;

  const OnboardingPageEntity({
    required this.illustrationAsset,
    required this.titleKk,
    required this.bodyKk,
    required this.titleRu,
    required this.bodyRu,
  });

  static const List<OnboardingPageEntity> pages = [
    OnboardingPageEntity(
      illustrationAsset: 'assets/images/onboarding/onboarding_1.svg',
      titleKk: 'Жол ережелерін оңай үйреніңіз',
      bodyKk: '1500+ сұрақ, 2 тілде, кез келген уақытта жаттығу',
      titleRu: 'Изучайте ПДД легко',
      bodyRu: '1500+ вопросов, на 2 языках, тренируйтесь в любое время',
    ),
    OnboardingPageEntity(
      illustrationAsset: 'assets/images/onboarding/onboarding_2.svg',
      titleKk: 'Прогрессіңізді бақылаңыз',
      bodyKk: 'Статистика, қателер, әлсіз санаттар — бәрі бір жерде',
      titleRu: 'Отслеживайте прогресс',
      bodyRu: 'Статистика, ошибки, слабые категории — всё в одном месте',
    ),
    OnboardingPageEntity(
      illustrationAsset: 'assets/images/onboarding/onboarding_3.svg',
      titleKk: 'Емтихан режимі',
      bodyKk: '40 сұрақ, нақты уақыт — ШЫН емтиханға дайындық',
      titleRu: 'Режим экзамена',
      bodyRu: '40 вопросов, реальное время — подготовка к настоящему экзамену',
    ),
    OnboardingPageEntity(
      illustrationAsset: 'assets/images/onboarding/onboarding_4.svg',
      titleKk: 'Жол балы жинаңыз',
      bodyKk: 'Жетістіктер орындаңыз, балл жинаңыз, премиум тесттер ашыңыз',
      titleRu: 'Собирайте Жол балы',
      bodyRu: 'Выполняйте достижения, копите баллы, открывайте премиум-тесты',
    ),
  ];
}
