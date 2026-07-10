import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../../../core/constants/storage_keys.dart';
import '../../../tests/domain/entities/test_result_entity.dart';
import '../../../tests/presentation/providers/tests_list_provider.dart';

class HomeData {
  final int streakDays;
  final TestResultEntity? lastResult;

  const HomeData({required this.streakDays, this.lastResult});
}

final homeDataProvider = FutureProvider.autoDispose<HomeData>((ref) async {
  final prefs = await SharedPreferences.getInstance();
  final streak = prefs.getInt(StorageKeys.dailyStreak) ?? 0;

  final history = await ref.read(testRepositoryProvider).getHistory();
  final last = history.isNotEmpty ? history.first : null;

  return HomeData(streakDays: streak, lastResult: last);
});

final dailyTipsKk = [
  'Жаңбырлы күні тежеу жолы 2 есе ұзарады — қашықтықты сақтаңыз.',
  'Айналма жол белгісінде негізгі жолдағы көлікке жол беріңіз.',
  'Қараңғыда жаяу жүргіншілер зонасына жақындағанда жылдамдықты азайтыңыз.',
  'Қиылыста бірінші тоқтаған көлік бірінші жүреді (тең жағдайда — оң жақтағы).',
];
