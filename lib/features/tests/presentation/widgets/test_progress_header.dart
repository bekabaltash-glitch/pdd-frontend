import 'package:flutter/material.dart';

class TestTimerWidget extends StatelessWidget {
  final int remainingSeconds;

  const TestTimerWidget({super.key, required this.remainingSeconds});

  @override
  Widget build(BuildContext context) {
    final minutes = remainingSeconds ~/ 60;
    final seconds = remainingSeconds % 60;
    final isLow = remainingSeconds < 5 * 60;
    return Text(
      '${minutes.toString().padLeft(2, '0')}:${seconds.toString().padLeft(2, '0')}',
      style: Theme.of(context).textTheme.titleLarge?.copyWith(
            color: isLow ? Theme.of(context).colorScheme.error : null,
            fontWeight: FontWeight.w700,
          ),
    );
  }
}

class TestProgressHeader extends StatelessWidget {
  final int current;
  final int total;
  final int? remainingSeconds;

  const TestProgressHeader({
    super.key,
    required this.current,
    required this.total,
    this.remainingSeconds,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Сұрақ ${current + 1}/$total',
                  style: Theme.of(context).textTheme.titleLarge),
              if (remainingSeconds != null)
                TestTimerWidget(remainingSeconds: remainingSeconds!),
            ],
          ),
          const SizedBox(height: 8),
          ClipRRect(
            borderRadius: BorderRadius.circular(4),
            child: LinearProgressIndicator(
              value: (current + 1) / total,
              minHeight: 6,
            ),
          ),
        ],
      ),
    );
  }
}
