import 'package:flutter/material.dart';
import '../../../../core/theme/app_radius.dart';
import '../../domain/entities/point_package_entity.dart';

class PackageCard extends StatelessWidget {
  final PointPackageEntity package;
  final bool selected;
  final VoidCallback onTap;

  const PackageCard({
    super.key,
    required this.package,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: InkWell(
        borderRadius: BorderRadius.circular(AppRadius.lg),
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: selected ? scheme.primary.withOpacity(0.08) : scheme.surface,
            borderRadius: BorderRadius.circular(AppRadius.lg),
            border: Border.all(
              color: selected ? scheme.primary : scheme.outline,
              width: selected ? 2 : 1,
            ),
          ),
          child: Row(
            children: [
              Radio<bool>(
                value: true,
                groupValue: selected ? true : null,
                onChanged: (_) => onTap(),
              ),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '${package.points} балл — ${package.priceTenge} ₸',
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                    if (package.bonus > 0)
                      Text(
                        '+${package.bonus} бонус',
                        style: Theme.of(context)
                            .textTheme
                            .bodyMedium
                            ?.copyWith(color: scheme.primary),
                      ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
