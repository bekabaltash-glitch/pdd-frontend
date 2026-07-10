import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../../../core/constants/storage_keys.dart';
import '../../../../core/network/token_storage.dart';

enum SplashStatus { loading, offline, ready }

class SplashResult {
  final SplashStatus status;
  final String nextRoute;
  const SplashResult(this.status, this.nextRoute);
}

final splashProvider = FutureProvider.autoDispose<SplashResult>((ref) async {
  final connectivity = await Connectivity().checkConnectivity();
  if (connectivity.contains(ConnectivityResult.none)) {
    return const SplashResult(SplashStatus.offline, '/');
  }

  await Future.wait([
    Future.delayed(const Duration(milliseconds: 2000)),
    _resolveDestination(),
  ]).then((results) => results[1]);

  final destination = await _resolveDestination();
  return SplashResult(SplashStatus.ready, destination);
});

Future<String> _resolveDestination() async {
  final prefs = await SharedPreferences.getInstance();
  final onboardingDone = prefs.getBool(StorageKeys.onboardingCompleted) ?? false;
  if (!onboardingDone) return '/onboarding';

  final token = await TokenStorage().read();
  if (token == null) return '/phone-login';

  return '/home';
}
