import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../shared/widgets/app_empty_state.dart';
import '../../../../shared/widgets/register_required_guard.dart';
import '../../../auth/presentation/providers/auth_provider.dart';
import '../../domain/entities/point_transaction_entity.dart';
import '../providers/points_provider.dart';

class TransactionHistoryPage extends ConsumerStatefulWidget {
  const TransactionHistoryPage({super.key});

  @override
  ConsumerState<TransactionHistoryPage> createState() =>
      _TransactionHistoryPageState();
}

class _TransactionHistoryPageState extends ConsumerState<TransactionHistoryPage> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final user = ref.read(authProvider).valueOrNull;
      if (user != null && user.isGuest) {
        showRegisterRequiredGuard(context);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final ledger = ref.watch(pointsLedgerProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Балл тарихы')),
      body: ledger.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, st) => const Center(child: Text('Қате пайда болды')),
        data: (list) {
          if (list.isEmpty) {
            return const AppEmptyState(
              title: 'Тарих бос',
              subtitle: 'Балл қозғалысы осы жерде көрсетіледі',
            );
          }
          return ListView.separated(
            padding: const EdgeInsets.all(16),
            itemCount: list.length,
            separatorBuilder: (_, __) => const Divider(height: 1),
            itemBuilder: (context, i) {
              final tx = list[i];
              final isEarn = tx.direction == PointDirection.earn;
              return ListTile(
                leading: Icon(
                  isEarn ? Icons.arrow_upward_rounded : Icons.arrow_downward_rounded,
                  color: isEarn ? Colors.green : Colors.red,
                ),
                title: Text(tx.descriptionKk),
                subtitle: Text(
                  '${tx.createdAt.day}.${tx.createdAt.month}.${tx.createdAt.year}',
                ),
                trailing: Text(
                  '${isEarn ? '+' : '-'}${tx.amount}',
                  style: TextStyle(
                    color: isEarn ? Colors.green : Colors.red,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
