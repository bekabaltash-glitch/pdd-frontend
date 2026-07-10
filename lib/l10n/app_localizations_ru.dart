// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Russian (`ru`).
class AppLocalizationsRu extends AppLocalizations {
  AppLocalizationsRu([String locale = 'ru']) : super(locale);

  @override
  String get appName => 'PDD PRO';

  @override
  String get pointsCurrency => 'Жол балы';

  @override
  String get commonOk => 'Хорошо';

  @override
  String get commonCancel => 'Отмена';

  @override
  String get commonRetry => 'Повторить';

  @override
  String get commonLoading => 'Загрузка';

  @override
  String get errorGeneric => 'Произошла ошибка';

  @override
  String get errorNoInternet => 'Нет интернет-соединения';

  @override
  String get errorAuthFailed => 'Неверный email/телефон или пароль';

  @override
  String get errorInsufficientPoints => 'Недостаточно баллов';

  @override
  String get onboardingSkip => 'Пропустить';

  @override
  String get onboardingNext => 'Далее';

  @override
  String get onboardingStart => 'Начать';

  @override
  String get guestWelcomeTitle => 'Добро пожаловать!';

  @override
  String get guestWelcomeSubtitle => 'Выберите язык и тему';

  @override
  String get continueAsGuest => 'Продолжить как гость';

  @override
  String get loginTitle => 'Вход';

  @override
  String get registerTitle => 'Регистрация';

  @override
  String get forgotPasswordTitle => 'Забыли пароль?';

  @override
  String get demoMode => 'Демо режим';

  @override
  String get examMode => 'Режим экзамена';

  @override
  String get buyViaWhatsapp => 'Оплата через WhatsApp';

  @override
  String get passwordWeak => 'Слабый пароль';

  @override
  String get passwordMedium => 'Средний пароль';

  @override
  String get passwordStrong => 'Надёжный пароль';

  @override
  String get phoneInvalid => 'Неверный номер телефона';

  @override
  String get emailInvalid => 'Неверный Email';

  @override
  String get nameInvalid => 'Неверное имя';

  @override
  String get passwordMismatch => 'Пароли не совпадают';

  @override
  String get navHome => 'Главная';

  @override
  String get navTests => 'Тесты';

  @override
  String get navStatistics => 'Статистика';

  @override
  String get navProfile => 'Профиль';
}
