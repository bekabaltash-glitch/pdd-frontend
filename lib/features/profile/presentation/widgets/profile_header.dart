import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/providers/locale_provider.dart';
import '../../../../core/theme/app_radius.dart';
import '../../../auth/domain/entities/user_entity.dart';

class ProfileHeader extends ConsumerWidget {
  final UserEntity user;

  const ProfileHeader({super.key, required this.user});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isKazakh = ref.watch(localeProvider).languageCode == 'kk';
    final scheme = Theme.of(context).colorScheme;
    return Column(
      children: [
        CircleAvatar(
          radius: 40,
          backgroundColor: scheme.primary.withOpacity(0.15),
          child: Icon(Icons.person_rounded, size: 40, color: scheme.primary),
        ),
        const SizedBox(height: 12),
        Text(user.fullName.isEmpty ? user.name : user.fullName,
            style: Theme.of(context).textTheme.headlineMedium),
        const SizedBox(height: 2),
        Text('ID: ${user.id}', style: Theme.of(context).textTheme.bodySmall),
        if (user.email != null || user.phone != null)
          Text(user.email ?? user.phone ?? '',
              style: Theme.of(context).textTheme.bodyMedium),
        if (user.isGuest)
          Container(
            margin: const EdgeInsets.only(top: 8),
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            decoration: BoxDecoration(
              color: scheme.secondary.withOpacity(0.2),
              borderRadius: BorderRadius.circular(AppRadius.full),
            ),
            child: Text(
              isKazakh ? 'Қонақ' : 'Гость',
              style: const TextStyle(fontWeight: FontWeight.w600),
            ),
          ),
        const SizedBox(height: 8),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          decoration: BoxDecoration(
            color: scheme.primary.withOpacity(0.1),
            borderRadius: BorderRadius.circular(AppRadius.full),
          ),
          child: Text(isKazakh
              ? '🪙 ${user.pointsBalance} Жол балы'
              : '🪙 ${user.pointsBalance} баллов'),
        ),
      ],
    );
  }
}