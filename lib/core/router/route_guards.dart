import 'package:shared_preferences/shared_preferences.dart';
import '../constants/storage_keys.dart';
import '../network/token_storage.dart';
import 'app_routes.dart';

/// Routes that require a logged-in (token-bearing) account.
const protectedRoutes = <String>{
  AppRoutes.editProfile,
  AppRoutes.changePassword,
  AppRoutes.buyPoints,
  AppRoutes.pointHistory,
  AppRoutes.examApi,
  AppRoutes.achievements,
};

class AuthGate {
  static final _tokenStorage = TokenStorage();

  static Future<String?> decide(String location) async {
    final prefs = await SharedPreferences.getInstance();
    final onboardingDone = prefs.getBool(StorageKeys.onboardingCompleted) ?? false;
    final token = await _tokenStorage.read();
    final isLoggedIn = token != null;

    final isAuthFlow = location == AppRoutes.onboarding ||
        location == AppRoutes.login ||
        location == AppRoutes.register ||
        location == AppRoutes.phoneLogin ||
        location == AppRoutes.phoneRegister ||
        location == AppRoutes.forgotPassword ||
        location == AppRoutes.guestSetup ||
        location == AppRoutes.splash;

    // Splash page owns its own routing decision (Section SPLASH_001) —
    // don't preempt it here.
    if (location == AppRoutes.splash) return null;

    if (!onboardingDone && location != AppRoutes.onboarding) {
      return AppRoutes.onboarding;
    }

    if (onboardingDone && !isLoggedIn && !isAuthFlow) {
      return AppRoutes.phoneLogin;
    }

    if (protectedRoutes.contains(location) && !isLoggedIn) {
      return AppRoutes.phoneLogin;
    }

    return null;
  }
}
