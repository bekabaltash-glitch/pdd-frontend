import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../shared/widgets/app_points_chip.dart';
import '../../../auth/presentation/providers/auth_provider.dart';
import '../../../points/presentation/providers/points_provider.dart';
import '../providers/home_provider.dart';
import '../widgets/home_continue_card.dart';
import '../widgets/home_daily_tip.dart';
import '../widgets/home_greeting_header.dart';
import '../widgets/home_points_banner.dart';
import '../widgets/home_quick_actions.dart';
import '../widgets/home_streak_card.dart';

class HomePage extends ConsumerWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final user = ref.watch(authProvider).valueOrNull;
    final balance = ref.watch(pointsBalanceProvider).valueOrNull ?? 0;
    final homeData = ref.watch(homeDataProvider);

    return Scaffold(
      appBar: AppBar(
        title: HomeGreetingHeader(name: user?.name ?? 'Қонақ'),
        actions: [
          IconButton(
            icon: const Icon(Icons.notifications_outlined),
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Хабарландырулар жақында қосылады')),
              );
            },
          ),
          Padding(
            padding: const EdgeInsets.only(right: 16),
            child: Center(child: AppPointsChip(balance: balance)),
          ),
        ],
      ),
      body: SafeArea(
        child: RefreshIndicator(
          onRefresh: () async {
            ref.invalidate(homeDataProvider);
            await ref.read(pointsBalanceProvider.notifier).refresh();
          },
          child: SingleChildScrollView(
            physics: const AlwaysScrollableScrollPhysics(),
            padding: const EdgeInsets.symmetric(
                horizontal: AppSpacing.screenHorizontal, vertical: AppSpacing.md),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                HomePointsBanner(
                  balance: balance,
                  nextTarget: 4000,
                  onTap: () {},
                ),
                const SizedBox(height: AppSpacing.md),
                homeData.when(
                  loading: () => const SizedBox.shrink(),
                  error: (e, st) => const SizedBox.shrink(),
                  data: (data) => Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      HomeStreakCard(streakDays: data.streakDays),
                      const SizedBox(height: AppSpacing.md),
                    ],
                  ),
                ),
                const HomeQuickActions(),
                const SizedBox(height: AppSpacing.md),
                homeData.when(
                  loading: () => const SizedBox.shrink(),
                  error: (e, st) => const SizedBox.shrink(),
                  data: (data) => const HomeContinueCard(),
                ),
                const SizedBox(height: AppSpacing.md),
                const HomeDailyTip(),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
