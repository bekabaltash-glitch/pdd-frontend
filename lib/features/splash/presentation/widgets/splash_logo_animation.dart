import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

class SplashLogoAnimation extends StatelessWidget {
  const SplashLogoAnimation({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 120,
          height: 120,
          decoration: BoxDecoration(
            color: Theme.of(context).colorScheme.primary,
            borderRadius: BorderRadius.circular(28),
          ),
          alignment: Alignment.center,
          child: const Icon(
            Icons.directions_car_filled_rounded,
            color: Colors.white,
            size: 56,
          ),
        )
            .animate()
            .fadeIn(duration: 600.ms)
            .scale(begin: const Offset(0.8, 0.8), end: const Offset(1, 1))
            .then()
            .custom(
              duration: 600.ms,
              builder: (context, value, child) => Opacity(
                opacity: 0.3 + (0.3 * value),
                child: child,
              ),
            ),
        const SizedBox(height: 16),
        Text(
          'PDD PRO',
          style: Theme.of(context).textTheme.displayLarge,
        ).animate().fadeIn(delay: 200.ms, duration: 600.ms),
      ],
    );
  }
}
