/// Base URL for the real PDD Kazakhstan FastAPI backend.
/// TODO: replace with your Railway production URL, and consider
/// moving this to a build-time --dart-define for dev/prod split.
abstract class ApiConstants {
  ApiConstants._();

  static const String baseUrl = 'https://your-app.up.railway.app';

  // Auth
  static const String register = '/auth/register';
  static const String login = '/auth/login';
  static const String verifySms = '/auth/verify-sms';
  static const String me = '/auth/me';

  // Questions / Exam
  static const String questionsRandom = '/questions/random';
  static const String questionsAll = '/questions/all';
  static const String examStart = '/exam/start';
  static const String examSubmit = '/exam/submit';
  static const String examHistory = '/exam/history';

  // Stats
  static const String statsMe = '/stats/me';

  // Points
  static const String pointsBalance = '/points/balance';
  static const String pointsHistory = '/points/history';
  static const String pointsSpend = '/points/spend';
  static const String pointsPurchaseRequest = '/points/purchase-request';

  // Achievements
  static const String achievements = '/achievements/';
  static String achievementUnlock(String id) => '/achievements/$id/unlock';
}
