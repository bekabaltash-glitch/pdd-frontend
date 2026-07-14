import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/providers/locale_provider.dart';
import '../../domain/entities/test_session_entity.dart';

class ModeToggle extends ConsumerWidget {
  final TestMode mode;
  final ValueChanged<TestMode> onChanged;

  const ModeToggle({super.key, required this.mode, required this.onChanged});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isKazakh = ref.watch(localeProvider).languageCode == 'kk';
    return SegmentedButton<TestMode>(
      segments: [
        ButtonSegment(
          value: TestMode.demo,
          label: Text(isKazakh ? 'Демо режим' : 'Демо режим'),
        ),
        ButtonSegment(
          value: TestMode.exam,
          label: Text(isKazakh ? 'Емтихан режимі' : 'Режим экзамена'),
        ),
      ],
      selected: {mode},
      onSelectionChanged: (s) => onChanged(s.first),
    );
  }
}