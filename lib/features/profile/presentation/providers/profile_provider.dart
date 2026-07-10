import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../auth/data/models/user_model.dart';
import '../../../auth/presentation/providers/phone_auth_provider.dart';

final profileProvider = Provider<UserModel?>((ref) {
  return ref.watch(currentUserProvider).valueOrNull;
});
