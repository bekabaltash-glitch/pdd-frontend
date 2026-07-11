import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../auth/domain/entities/user_entity.dart';
import '../../../auth/presentation/providers/auth_provider.dart';

final profileProvider = Provider<UserEntity?>((ref) {
  return ref.watch(authProvider).valueOrNull;
});
