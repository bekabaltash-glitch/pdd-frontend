import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../features/achievements/presentation/pages/achievements_page.dart';
import '../../features/auth/presentation/pages/forgot_password_page.dart';
import '../../features/auth/presentation/pages/guest_setup_page.dart';
import '../../features/auth/presentation/pages/login_page.dart';
import '../../features/auth/presentation/pages/phone_login_page.dart';
import '../../features/auth/presentation/pages/register_page.dart';
import '../../features/exam_api/presentation/pages/exam_api_page.dart';
import '../../features/faq/presentation/pages/faq_page.dart';
import '../../features/home/presentation/pages/home_page.dart';
import '../../features/onboarding/presentation/pages/onboarding_page.dart';
import '../../features/points/presentation/pages/buy_points_page.dart';
import '../../features/points/presentation/pages/purchase_confirm_page.dart';
import '../../features/points/presentation/pages/transaction_history_page.dart';
import '../../features/premium/presentation/pages/premium_catalog_page.dart';
import '../../features/profile/presentation/pages/edit_profile_page.dart';
import '../../features/profile/presentation/pages/profile_page.dart';
import '../../features/settings/presentation/pages/change_password_page.dart';
import '../../features/settings/presentation/pages/language_page.dart';
import '../../features/settings/presentation/pages/settings_page.dart';
import '../../features/settings/presentation/pages/theme_page.dart';
import '../../features/shell/presentation/pages/main_shell_page.dart';
import '../../features/splash/presentation/pages/splash_page.dart';
import '../../features/statistics/presentation/pages/statistics_page.dart';
import '../../features/tests/domain/entities/test_result_entity.dart';
import '../../features/tests/domain/entities/test_session_entity.dart';
import '../../features/tests/presentation/pages/test_result_page.dart';
import '../../features/tests/presentation/pages/test_review_page.dart';
import '../../features/tests/presentation/pages/test_session_page.dart';
import '../../features/tests/presentation/pages/tests_list_page.dart';
import 'app_routes.dart';
import 'route_guards.dart';

final appRouterProvider = Provider<GoRouter>((ref) {
  return GoRouter(
    initialLocation: AppRoutes.splash,
    debugLogDiagnostics: false,
    redirect: (context, state) => AuthGate.decide(state.matchedLocation),
    routes: [
      GoRoute(
        path: AppRoutes.splash,
        builder: (context, state) => const SplashPage(),
      ),
      GoRoute(
        path: AppRoutes.onboarding,
        builder: (context, state) => const OnboardingPage(),
      ),
      GoRoute(
        path: AppRoutes.guestSetup,
        builder: (context, state) => const GuestSetupPage(),
      ),
      GoRoute(
        path: AppRoutes.login,
        pageBuilder: (context, state) => CustomTransitionPage(
          key: state.pageKey,
          child: const LoginPage(),
          transitionsBuilder: (context, animation, secondary, child) =>
              FadeTransition(opacity: animation, child: child),
          transitionDuration: const Duration(milliseconds: 250),
        ),
      ),
      GoRoute(
        path: AppRoutes.register,
        pageBuilder: (context, state) => CustomTransitionPage(
          key: state.pageKey,
          child: const RegisterPage(),
          transitionsBuilder: (context, animation, secondary, child) =>
              FadeTransition(opacity: animation, child: child),
          transitionDuration: const Duration(milliseconds: 250),
        ),
      ),
      GoRoute(
        path: AppRoutes.forgotPassword,
        builder: (context, state) => const ForgotPasswordPage(),
      ),

      // ── Bottom-nav shell ────────────────────────────────────────────
      StatefulShellRoute.indexedStack(
        builder: (context, state, navigationShell) => MainShellPage(
          child: navigationShell,
          currentIndex: navigationShell.currentIndex,
          onTabSelected: (i) => navigationShell.goBranch(
            i,
            initialLocation: i == navigationShell.currentIndex,
          ),
        ),
        branches: [
          StatefulShellBranch(routes: [
            GoRoute(
              path: AppRoutes.home,
              builder: (context, state) => const HomePage(),
            ),
          ]),
          StatefulShellBranch(routes: [
            GoRoute(
              path: AppRoutes.tests,
              builder: (context, state) => const TestsListPage(),
            ),
          ]),
          StatefulShellBranch(routes: [
            GoRoute(
              path: AppRoutes.statistics,
              builder: (context, state) => const StatisticsPage(),
            ),
          ]),
          StatefulShellBranch(routes: [
            GoRoute(
              path: AppRoutes.profile,
              builder: (context, state) => const ProfilePage(),
            ),
          ]),
        ],
      ),

      // ── Full-screen routes (outside shell) ─────────────────────────
      GoRoute(
        path: AppRoutes.testSession,
        pageBuilder: (context, state) {
          final categoryId = state.pathParameters['categoryId']!;
          final modeStr = state.uri.queryParameters['mode'] ?? 'demo';
          final mode = modeStr == 'exam' ? TestMode.exam : TestMode.demo;
          return CustomTransitionPage(
            key: state.pageKey,
            child: TestSessionPage(categoryId: categoryId, mode: mode),
            transitionsBuilder: (context, animation, secondary, child) =>
                SlideTransition(
              position: Tween(begin: const Offset(1, 0), end: Offset.zero)
                  .animate(animation),
              child: child,
            ),
            transitionDuration: const Duration(milliseconds: 300),
          );
        },
      ),
      GoRoute(
        path: AppRoutes.testResult,
        builder: (context, state) {
          final result = state.extra as TestResultEntity;
          return TestResultPage(result: result);
        },
      ),
      GoRoute(
        path: AppRoutes.testReview,
        builder: (context, state) {
          final result = state.extra as TestResultEntity;
          return TestReviewPage(result: result);
        },
      ),
      GoRoute(
        path: AppRoutes.editProfile,
        builder: (context, state) => const EditProfilePage(),
      ),
      GoRoute(
        path: AppRoutes.settings,
        builder: (context, state) => const SettingsPage(),
      ),
      GoRoute(
        path: AppRoutes.changePassword,
        builder: (context, state) => const ChangePasswordPage(),
      ),
      GoRoute(
        path: AppRoutes.language,
        builder: (context, state) => const LanguagePage(),
      ),
      GoRoute(
        path: AppRoutes.theme,
        builder: (context, state) => const ThemePage(),
      ),
      GoRoute(
        path: AppRoutes.buyPoints,
        builder: (context, state) => const BuyPointsPage(),
      ),
      GoRoute(
        path: AppRoutes.pointHistory,
        builder: (context, state) => const TransactionHistoryPage(),
      ),
      GoRoute(
        path: AppRoutes.purchaseConfirm,
        builder: (context, state) {
          final extra = state.extra as Map<String, dynamic>? ?? {};
          return PurchaseConfirmPage(
            categoryNameKk: extra['categoryNameKk'] as String? ?? '',
            price: extra['price'] as int? ?? 0,
          );
        },
      ),
      GoRoute(
        path: AppRoutes.achievements,
        builder: (context, state) => const AchievementsPage(),
      ),
      GoRoute(
        path: AppRoutes.premiumCatalog,
        builder: (context, state) => const PremiumCatalogPage(),
      ),
      GoRoute(
        path: AppRoutes.faq,
        builder: (context, state) => const FaqPage(),
      ),
      GoRoute(
        path: AppRoutes.examApi,
        builder: (context, state) => const ExamApiPage(),
      ),
      GoRoute(
        path: AppRoutes.phoneLogin,
        builder: (context, state) => const PhoneLoginPage(isRegister: false),
      ),
      GoRoute(
        path: AppRoutes.phoneRegister,
        builder: (context, state) => const PhoneLoginPage(isRegister: true),
      ),
    ],
  );
});
