import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/utils/price_calculator.dart';
import '../../../../core/utils/whatsapp_launcher.dart';
import '../../../../shared/widgets/register_required_guard.dart';
import '../../../auth/presentation/providers/auth_provider.dart';
import '../../domain/entities/point_package_entity.dart';
import '../providers/points_provider.dart';
import '../widgets/balance_header.dart';
import '../widgets/custom_amount_field.dart';
import '../widgets/package_card.dart';
import '../widgets/whatsapp_pay_button.dart';

class BuyPointsPage extends ConsumerStatefulWidget {
  const BuyPointsPage({super.key});

  @override
  ConsumerState<BuyPointsPage> createState() => _BuyPointsPageState();
}

class _BuyPointsPageState extends ConsumerState<BuyPointsPage> {
  String? _selectedPackageId;
  int? _customAmount;
  final _customController = TextEditingController();
  bool _isSubmitting = false;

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
  void dispose() {
    _customController.dispose();
    super.dispose();
  }

  bool get _canSubmit => _selectedPackageId != null || (_customAmount ?? 0) >= 100;

  Future<void> _submit() async {
    final user = ref.read(authProvider).valueOrNull;
    if (user == null) return;
    setState(() => _isSubmitting = true);

    try {
      int points;
      int price;
      int bonus = 0;
      if (_selectedPackageId != null) {
        final pkg = PointPackageEntity.mockPackages
            .firstWhere((p) => p.id == _selectedPackageId);
        points = pkg.points;
        price = pkg.priceTenge;
        bonus = pkg.bonus;
      } else {
        points = _customAmount!;
        price = PriceCalculator.calculatePrice(points);
      }

      await WhatsappLauncher.sendPointsRequest(
        userId: user.id,
        userName: user.fullName,
        currentBalance: ref.read(pointsBalanceProvider).valueOrNull ?? 0,
        requestedPoints: points,
        priceTenge: price,
        bonus: bonus,
      );

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
          content: Text('Сұраныс жіберілді. Расталғаннан кейін балл қосылады.'),
        ));
      }
    } finally {
      if (mounted) {
        setState(() => _isSubmitting = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final balance = ref.watch(pointsBalanceProvider).valueOrNull ?? 0;

    return Scaffold(
      appBar: AppBar(title: const Text('Жол балы сатып алу')),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(AppSpacing.screenHorizontal),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              BalanceHeader(balance: balance),
              const SizedBox(height: AppSpacing.xl),
              Text('Дайын пакеттер', style: Theme.of(context).textTheme.headlineMedium),
              const SizedBox(height: AppSpacing.sm),
              ...PointPackageEntity.mockPackages.map((pkg) => PackageCard(
                    package: pkg,
                    selected: _selectedPackageId == pkg.id,
                    onTap: () => setState(() {
                      _selectedPackageId = pkg.id;
                      _customAmount = null;
                      _customController.clear();
                    }),
                  )),
              const SizedBox(height: AppSpacing.lg),
              Text('Немесе өзіңіз жазыңыз',
                  style: Theme.of(context).textTheme.headlineMedium),
              const SizedBox(height: AppSpacing.sm),
              CustomAmountField(
                controller: _customController,
                onChanged: (v) => setState(() {
                  _customAmount = v;
                  if (v != null) _selectedPackageId = null;
                }),
              ),
              const SizedBox(height: AppSpacing.xl),
              WhatsAppPayButton(
                isLoading: _isSubmitting,
                onPressed: _canSubmit ? _submit : null,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
