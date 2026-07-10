import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../shared/widgets/app_empty_state.dart';
import '../../domain/entities/point_transaction_entity.dart';
import '../providers/points_provider.dart';

class TransactionHistoryPage extends ConsumerWidget {
  const TransactionHistoryPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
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
