import 'package:shared_preferences/shared_preferences.dart';
import '../constants/storage_keys.dart';
import 'app_routes.dart';

/// Routes that require a real (non-guest) account.
const protectedRoutes = <String>{
  AppRoutes.editProfile,
  AppRoutes.changePassword,
  AppRoutes.buyPoints,
  AppRoutes.pointHistory,
};

class AuthGate {
  static Future<String?> decide(String location) async {
    final prefs = await SharedPreferences.getInstance();
    final onboardingDone = prefs.getBool(StorageKeys.onboardingCompleted) ?? false;
    final isGuest = prefs.getBool(StorageKeys.isGuest) ?? false;
    final hasUser = prefs.getString(StorageKeys.currentUser) != null;

    final isAuthFlow = location == AppRoutes.onboarding ||
        location == AppRoutes.login ||
        location == AppRoutes.register ||
        location == AppRoutes.forgotPassword ||
        location == AppRoutes.guestSetup ||
        location == AppRoutes.splash;

    // Splash page owns its own routing decision (Section SPLASH_001) —
    // don't preempt it here.
    if (location == AppRoutes.splash) return null;

    if (!onboardingDone && location != AppRoutes.onboarding) {
      return AppRoutes.onboarding;
    }

    if (onboardingDone && !hasUser && !isGuest && !isAuthFlow) {
      return AppRoutes.login;
    }

    if (protectedRoutes.contains(location) && isGuest) {
      // UI layer shows "Тіркелу керек" dialog instead of a hard redirect;
      // router still allows navigation, the page itself checks guest state.
      return null;
    }

    return null;
  }
}
