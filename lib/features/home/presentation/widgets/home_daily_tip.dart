import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/providers/locale_provider.dart';
import '../../../../shared/widgets/app_card.dart';
import '../providers/home_provider.dart';

final dailyTipsRu = [
  'В дождливую погоду тормозной путь увеличивается в 2 раза — соблюдайте дистанцию.',
  'На круговом перекрёстке уступайте дорогу транспорту на главной дороге.',
  'Снижайте скорость при приближении к пешеходной зоне в тёмное время суток.',
  'На перекрёстке первым едет тот, кто первым остановился (при равных условиях — справа).',
];

class HomeDailyTip extends ConsumerWidget {
  const HomeDailyTip({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isKazakh = ref.watch(localeProvider).languageCode == 'kk';
    final tips = isKazakh ? dailyTipsKk : dailyTipsRu;
    final dayIndex = DateTime.now().day % tips.length;
    return AppCard(
      child: Row(
        children: [
          const Text('💡', style: TextStyle(fontSize: 24)),
          const SizedBox(width: 12),
          Expanded(
            child: Text(tips[dayIndex], style: Theme.of(context).textTheme.bodyMedium),
          ),
        ],
      ),
    );
  }
}