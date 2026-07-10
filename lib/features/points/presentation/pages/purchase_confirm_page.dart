import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../shared/widgets/app_button.dart';
import '../providers/points_provider.dart';

class PurchaseConfirmPage extends ConsumerStatefulWidget {
  final String categoryNameKk;
  final int price;

  const PurchaseConfirmPage({
    super.key,
    required this.categoryNameKk,
    required this.price,
  });

  @override
  ConsumerState<PurchaseConfirmPage> createState() =>
      _PurchaseConfirmPageState();
}

class _PurchaseConfirmPageState extends ConsumerState<PurchaseConfirmPage> {
  bool _isLoading = false;

  Future<void> _confirm() async {
    setState(() => _isLoading = true);
    final ok = await ref.read(pointsBalanceProvider.notifier).spend(
          amount: widget.price,
          descriptionKk: '${widget.categoryNameKk} санаты ашылды',
          descriptionRu: 'Открыта категория ${widget.categoryNameKk}',
        );
    setState(() => _isLoading = false);
    if (mounted) context.pop(ok);
  }

  @override
  Widget build(BuildContext context) {
    final balance = ref.watch(pointsBalanceProvider).valueOrNull ?? 0;
    final after = balance - widget.price;

    return Scaffold(
      appBar: AppBar(title: const Text('Сатып алу')),
      body: Padding(
        padding: const EdgeInsets.all(AppSpacing.screenHorizontal),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const SizedBox(height: AppSpacing.lg),
            Text(
              '"${widget.categoryNameKk}" категориясын ${widget.price} Жол балыға ашасыз ба?',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: AppSpacing.md),
            Text(
              'Ашқаннан кейінгі баланс: $after',
              style: Theme.of(context).textTheme.bodyMedium,
            ),
            const SizedBox(height: AppSpacing.xl),
            AppButton(
              label: 'Растау',
              isLoading: _isLoading,
              onPressed: after >= 0 ? _confirm : null,
            ),
            const SizedBox(height: AppSpacing.sm),
            AppButton(
              label: 'Болдырмау',
              variant: AppButtonVariant.secondary,
              onPressed: () => context.pop(false),
            ),
          ],
        ),
      ),
    );
  }
}
