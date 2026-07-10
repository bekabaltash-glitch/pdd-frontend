import 'package:flutter/material.dart';
import '../../domain/entities/test_session_entity.dart';

class ModeToggle extends StatelessWidget {
  final TestMode mode;
  final ValueChanged<TestMode> onChanged;

  const ModeToggle({super.key, required this.mode, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    return SegmentedButton<TestMode>(
      segments: const [
        ButtonSegment(value: TestMode.demo, label: Text('Демо режим')),
        ButtonSegment(value: TestMode.exam, label: Text('Емтихан режимі')),
      ],
      selected: {mode},
      onSelectionChanged: (s) => onChanged(s.first),
    );
  }
}
