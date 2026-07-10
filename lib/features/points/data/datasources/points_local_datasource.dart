import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:uuid/uuid.dart';
import '../../../../core/constants/storage_keys.dart';
import '../../../auth/data/datasources/auth_local_datasource.dart';
import '../../../auth/data/models/user_model.dart';
import '../../domain/entities/point_transaction_entity.dart';

class PointsLocalDatasource {
  static const _uuid = Uuid();
  final AuthLocalDatasource authLocal;

  PointsLocalDatasource(this.authLocal);

  Future<int> getBalance() async {
    final user = await authLocal.getCurrentUser();
    return user?.pointsBalance ?? 0;
  }

  Future<List<PointTransactionEntity>> getLedger() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getStringList(StorageKeys.pointsLedger) ?? [];
    final list = raw
        .map((s) => PointTransactionEntity.fromJson(
            jsonDecode(s) as Map<String, dynamic>))
        .toList();
    list.sort((a, b) => b.createdAt.compareTo(a.createdAt));
    return list;
  }

  Future<void> _appendLedger(PointTransactionEntity tx) async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getStringList(StorageKeys.pointsLedger) ?? [];
    raw.add(jsonEncode(tx.toJson()));
    await prefs.setStringList(StorageKeys.pointsLedger, raw);
  }

  Future<void> _updateUserBalance(int newBalance) async {
    final user = await authLocal.getCurrentUser();
    if (user == null) return;
    final updated = UserModel.fromEntity(
      user.copyWith(pointsBalance: newBalance),
      passwordHash: user.passwordHash,
    );
    await authLocal.updateStoredUser(updated);
  }

  Future<void> earn({
    required int amount,
    required String descriptionKk,
    required String descriptionRu,
  }) async {
    final current = await getBalance();
    final newBalance = current + amount;
    await _updateUserBalance(newBalance);
    await _appendLedger(PointTransactionEntity(
      id: _uuid.v4(),
      direction: PointDirection.earn,
      amount: amount,
      descriptionKk: descriptionKk,
      descriptionRu: descriptionRu,
      createdAt: DateTime.now(),
      balanceAfter: newBalance,
    ));
  }

  Future<bool> spend({
    required int amount,
    required String descriptionKk,
    required String descriptionRu,
  }) async {
    final current = await getBalance();
    if (current < amount) return false;
    final newBalance = current - amount;
    await _updateUserBalance(newBalance);
    await _appendLedger(PointTransactionEntity(
      id: _uuid.v4(),
      direction: PointDirection.spend,
      amount: amount,
      descriptionKk: descriptionKk,
      descriptionRu: descriptionRu,
      createdAt: DateTime.now(),
      balanceAfter: newBalance,
    ));
    return true;
  }
}
