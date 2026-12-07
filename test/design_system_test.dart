import 'package:fixed_width_record_inspector/design_system.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('app themes never lower density on either axis', () {
    for (final brightness in Brightness.values) {
      for (final style in [appDesignStyle, ...selectableAppearanceStyles]) {
        final theme = buildAppTheme(brightness, styleOverride: style);
        expect(theme.visualDensity.vertical, greaterThanOrEqualTo(0));
        expect(theme.visualDensity.horizontal, greaterThanOrEqualTo(0));
      }
    }
  });

  testWidgets('common controls keep 48 dp targets under the app theme', (
    tester,
  ) async {
    final handle = tester.ensureSemantics();
    await tester.pumpWidget(
      MaterialApp(
        theme: buildAppTheme(Brightness.light),
        home: Scaffold(
          body: Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                IconButton(
                  tooltip: 'Icon',
                  onPressed: () {},
                  icon: const Icon(Icons.add),
                ),
                TextButton(onPressed: () {}, child: const Text('Text')),
                OutlinedButton(onPressed: () {}, child: const Text('Outline')),
                FilledButton(onPressed: () {}, child: const Text('Filled')),
                SegmentedButton<int>(
                  segments: const [
                    ButtonSegment(value: 1, label: Text('One')),
                    ButtonSegment(value: 2, label: Text('Two')),
                  ],
                  selected: const {1},
                  onSelectionChanged: (_) {},
                ),
                Checkbox(value: true, onChanged: (_) {}),
                InputChip(
                  label: const Text('Chip'),
                  onDeleted: () {},
                  deleteButtonTooltipMessage: 'Remove',
                ),
                ChoiceChip(
                  label: const Text('Choice'),
                  selected: true,
                  onSelected: (_) {},
                ),
                RadioGroup<int>(
                  groupValue: 1,
                  onChanged: (_) {},
                  child: const Radio<int>(value: 1),
                ),
                Switch(value: true, onChanged: (_) {}),
                SizedBox(
                  width: 280,
                  child: CheckboxListTile(
                    dense: true,
                    value: true,
                    onChanged: (_) {},
                    title: const Text('Row'),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );

    await expectLater(tester, meetsGuideline(androidTapTargetGuideline));
    handle.dispose();
  });
}
