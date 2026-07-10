abstract class AppRoutes {
  AppRoutes._();

  static const splash = '/';
  static const onboarding = '/onboarding';
  static const login = '/login';
  static const register = '/register';
  static const forgotPassword = '/forgot-password';
  static const guestSetup = '/guest-setup';

  static const home = '/home';
  static const tests = '/tests';
  static const testSession = '/tests/session/:categoryId';
  static const testResult = '/tests/result/:sessionId';
  static const testReview = '/tests/review/:sessionId';
  static const statistics = '/statistics';

  static const profile = '/profile';
  static const editProfile = '/profile/edit';

  static const settings = '/settings';
  static const changePassword = '/settings/password';
  static const language = '/settings/language';
  static const theme = '/settings/theme';

  static const buyPoints = '/points/buy';
  static const pointHistory = '/points/history';
  static const purchaseConfirm = '/points/confirm';

  static const examApi = '/exam-api';
  static const phoneLogin = '/phone-login';
  static const phoneRegister = '/phone-register';

  static const achievements = '/achievements';
  static const premiumCatalog = '/premium';
  static const faq = '/faq';

  static String testSessionPath(String categoryId, {String mode = 'demo'}) =>
      '/tests/session/$categoryId?mode=$mode';
  static String testResultPath(String sessionId) => '/tests/result/$sessionId';
  static String testReviewPath(String sessionId) => '/tests/review/$sessionId';
}
