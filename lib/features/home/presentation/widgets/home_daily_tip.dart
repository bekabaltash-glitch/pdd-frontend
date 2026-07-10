import 'package:flutter/material.dart';
import '../../../../shared/widgets/app_card.dart';
import '../providers/home_provider.dart';

class HomeDailyTip extends StatelessWidget {
  const HomeDailyTip({super.key});

  @override
  Widget build(BuildContext context) {
    final dayIndex = DateTime.now().day % dailyTipsKk.length;
    return AppCard(
      child: Row(
        children: [
          const Text('💡', style: TextStyle(fontSize: 24)),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              dailyTipsKk[dayIndex],
              style: Theme.of(context).textTheme.bodyMedium,
            ),
          ),
        ],
      ),
    );
  }
}
