import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_kk.dart';
import 'app_localizations_ru.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
      : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
    delegate,
    GlobalMaterialLocalizations.delegate,
    GlobalCupertinoLocalizations.delegate,
    GlobalWidgetsLocalizations.delegate,
  ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('kk'),
    Locale('ru')
  ];

  /// No description provided for @appName.
  ///
  /// In kk, this message translates to:
  /// **'PDD PRO'**
  String get appName;

  /// No description provided for @pointsCurrency.
  ///
  /// In kk, this message translates to:
  /// **'Жол балы'**
  String get pointsCurrency;

  /// No description provided for @commonOk.
  ///
  /// In kk, this message translates to:
  /// **'Жарайды'**
  String get commonOk;

  /// No description provided for @commonCancel.
  ///
  /// In kk, this message translates to:
  /// **'Болдырмау'**
  String get commonCancel;

  /// No description provided for @commonRetry.
  ///
  /// In kk, this message translates to:
  /// **'Қайталау'**
  String get commonRetry;

  /// No description provided for @commonLoading.
  ///
  /// In kk, this message translates to:
  /// **'Жүктелуде'**
  String get commonLoading;

  /// No description provided for @errorGeneric.
  ///
  /// In kk, this message translates to:
  /// **'Бір қате пайда болды'**
  String get errorGeneric;

  /// No description provided for @errorNoInternet.
  ///
  /// In kk, this message translates to:
  /// **'Интернет байланысы жоқ'**
  String get errorNoInternet;

  /// No description provided for @errorAuthFailed.
  ///
  /// In kk, this message translates to:
  /// **'Қате email/телефон немесе пароль'**
  String get errorAuthFailed;

  /// No description provided for @errorInsufficientPoints.
  ///
  /// In kk, this message translates to:
  /// **'Жеткіліксіз балл'**
  String get errorInsufficientPoints;

  /// No description provided for @onboardingSkip.
  ///
  /// In kk, this message translates to:
  /// **'Өткізу'**
  String get onboardingSkip;

  /// No description provided for @onboardingNext.
  ///
  /// In kk, this message translates to:
  /// **'Келесі'**
  String get onboardingNext;

  /// No description provided for @onboardingStart.
  ///
  /// In kk, this message translates to:
  /// **'Бастау'**
  String get onboardingStart;

  /// No description provided for @guestWelcomeTitle.
  ///
  /// In kk, this message translates to:
  /// **'Қош келдіңіз!'**
  String get guestWelcomeTitle;

  /// No description provided for @guestWelcomeSubtitle.
  ///
  /// In kk, this message translates to:
  /// **'Тіл мен теманы таңдаңыз'**
  String get guestWelcomeSubtitle;

  /// No description provided for @continueAsGuest.
  ///
  /// In kk, this message translates to:
  /// **'Қонақ ретінде жалғастыру'**
  String get continueAsGuest;

  /// No description provided for @loginTitle.
  ///
  /// In kk, this message translates to:
  /// **'Кіру'**
  String get loginTitle;

  /// No description provided for @registerTitle.
  ///
  /// In kk, this message translates to:
  /// **'Тіркелу'**
  String get registerTitle;

  /// No description provided for @forgotPasswordTitle.
  ///
  /// In kk, this message translates to:
  /// **'Парольді ұмыттыңыз ба?'**
  String get forgotPasswordTitle;

  /// No description provided for @demoMode.
  ///
  /// In kk, this message translates to:
  /// **'Демо режим'**
  String get demoMode;

  /// No description provided for @examMode.
  ///
  /// In kk, this message translates to:
  /// **'Емтихан режимі'**
  String get examMode;

  /// No description provided for @buyViaWhatsapp.
  ///
  /// In kk, this message translates to:
  /// **'WhatsApp арқылы төлеу'**
  String get buyViaWhatsapp;

  /// No description provided for @passwordWeak.
  ///
  /// In kk, this message translates to:
  /// **'Әлсіз пароль'**
  String get passwordWeak;

  /// No description provided for @passwordMedium.
  ///
  /// In kk, this message translates to:
  /// **'Орташа пароль'**
  String get passwordMedium;

  /// No description provided for @passwordStrong.
  ///
  /// In kk, this message translates to:
  /// **'Жақсы пароль'**
  String get passwordStrong;

  /// No description provided for @phoneInvalid.
  ///
  /// In kk, this message translates to:
  /// **'Телефон нөмірі дұрыс емес'**
  String get phoneInvalid;

  /// No description provided for @emailInvalid.
  ///
  /// In kk, this message translates to:
  /// **'Email дұрыс емес'**
  String get emailInvalid;

  /// No description provided for @nameInvalid.
  ///
  /// In kk, this message translates to:
  /// **'Аты-жөні дұрыс емес'**
  String get nameInvalid;

  /// No description provided for @passwordMismatch.
  ///
  /// In kk, this message translates to:
  /// **'Парольдер сәйкес келмейді'**
  String get passwordMismatch;

  /// No description provided for @navHome.
  ///
  /// In kk, this message translates to:
  /// **'Басты'**
  String get navHome;

  /// No description provided for @navTests.
  ///
  /// In kk, this message translates to:
  /// **'Тесттер'**
  String get navTests;

  /// No description provided for @navStatistics.
  ///
  /// In kk, this message translates to:
  /// **'Статистика'**
  String get navStatistics;

  /// No description provided for @navProfile.
  ///
  /// In kk, this message translates to:
  /// **'Профиль'**
  String get navProfile;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['kk', 'ru'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'kk':
      return AppLocalizationsKk();
    case 'ru':
      return AppLocalizationsRu();
  }

  throw FlutterError(
      'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
      'an issue with the localizations generation tool. Please file an issue '
      'on GitHub with a reproducible sample app and the gen-l10n configuration '
      'that was used.');
}
