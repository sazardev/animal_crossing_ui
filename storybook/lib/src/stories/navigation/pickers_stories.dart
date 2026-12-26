import 'package:animal_crossing_ui/animal_crossing_ui.dart';
import 'package:flutter/widgets.dart';
import 'package:widgetbook/widgetbook.dart';

import '../../storybook_canvas.dart';

WidgetbookComponent buildDatePickerStories() {
  return WidgetbookComponent(
    name: 'ACUIDatePicker',
    useCases: [
      WidgetbookUseCase(
        name: 'Playground',
        builder: (context) {
          final year = context.knobs.int.slider(
            label: 'Initial year',
            initialValue: 2026,
            min: 2021,
            max: 2029,
          );
          return StoryCanvas(
            child: _DatePickerLauncher(initialDate: DateTime(year, 12, 19)),
          );
        },
      ),
      WidgetbookUseCase(
        name: 'States',
        builder: (context) {
          return StoryCanvas(
            maxWidth: 800,
            padding: const EdgeInsets.all(8),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              mainAxisSize: MainAxisSize.min,
              children: [
                Wrap(
                  spacing: 24,
                  runSpacing: 24,
                  alignment: WrapAlignment.center,
                  children: [
                    IgnorePointer(
                      child: ACUIDatePicker(
                        initialDate: _date1,
                        firstDate: _firstDate,
                        lastDate: _lastDate,
                      ),
                    ),
                    IgnorePointer(
                      child: ACUIDatePicker(
                        initialDate: _date2,
                        firstDate: _firstDate,
                        lastDate: _lastDate,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                const StoryCaption(
                  'Static previews (pointer ignored). Use Playground to open '
                  'the interactive modal picker.',
                ),
              ],
            ),
          );
        },
      ),
    ],
  );
}

final _firstDate = DateTime(2020);
final _lastDate = DateTime(2030, 12, 31);
final _date1 = DateTime(2026, 12, 19);
final _date2 = DateTime(2026, 2, 14);

class _DatePickerLauncher extends StatefulWidget {
  const _DatePickerLauncher({required this.initialDate});

  final DateTime initialDate;

  @override
  State<_DatePickerLauncher> createState() => _DatePickerLauncherState();
}

class _DatePickerLauncherState extends State<_DatePickerLauncher> {
  DateTime? _selected;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        ACUIButton(
          onPressed: () async {
            final date = await showACUIDatePicker(
              context: context,
              initialDate: _selected ?? widget.initialDate,
              firstDate: _firstDate,
              lastDate: _lastDate,
            );
            if (!mounted || date == null) return;
            setState(() => _selected = date);
          },
          child: const Text('Open date picker'),
        ),
        const SizedBox(height: 16),
        StoryCaption(
          _selected == null
              ? 'No date selected yet.'
              : 'Selected: ${_selected!.year}-'
                    '${_selected!.month.toString().padLeft(2, '0')}-'
                    '${_selected!.day.toString().padLeft(2, '0')}',
        ),
      ],
    );
  }
}

WidgetbookComponent buildTimePickerStories() {
  return WidgetbookComponent(
    name: 'ACUITimePicker',
    useCases: [
      WidgetbookUseCase(
        name: 'Playground',
        builder: (context) {
          final use24Hour = context.knobs.boolean(
            label: '24-hour format',
            initialValue: false,
          );
          final hour = context.knobs.int.slider(
            label: 'Initial hour',
            initialValue: 14,
            min: 0,
            max: 23,
          );
          final minute = context.knobs.int.slider(
            label: 'Initial minute',
            initialValue: 30,
            min: 0,
            max: 59,
          );
          return StoryCanvas(
            child: _TimePickerLauncher(
              use24HourFormat: use24Hour,
              initialTime: TimeOfDay(hour: hour, minute: minute),
            ),
          );
        },
      ),
      WidgetbookUseCase(
        name: 'States',
        builder: (context) {
          return StoryCanvas(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              mainAxisSize: MainAxisSize.min,
              children: [
                Wrap(
                  spacing: 24,
                  runSpacing: 24,
                  alignment: WrapAlignment.center,
                  children: const [
                    IgnorePointer(
                      child: ACUITimePicker(
                        initialTime: TimeOfDay(hour: 14, minute: 30),
                      ),
                    ),
                    IgnorePointer(
                      child: ACUITimePicker(
                        initialTime: TimeOfDay(hour: 9, minute: 5),
                        use24HourFormat: true,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                const StoryCaption(
                  'Static 12-hour and 24-hour previews. Use Playground to open '
                  'the interactive modal picker.',
                ),
              ],
            ),
          );
        },
      ),
    ],
  );
}

class _TimePickerLauncher extends StatefulWidget {
  const _TimePickerLauncher({
    required this.use24HourFormat,
    required this.initialTime,
  });

  final bool use24HourFormat;
  final TimeOfDay initialTime;

  @override
  State<_TimePickerLauncher> createState() => _TimePickerLauncherState();
}

class _TimePickerLauncherState extends State<_TimePickerLauncher> {
  TimeOfDay? _selected;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        ACUIButton(
          onPressed: () async {
            final time = await showACUITimePicker(
              context: context,
              initialTime: _selected ?? widget.initialTime,
              use24HourFormat: widget.use24HourFormat,
            );
            if (!mounted || time == null) return;
            setState(() => _selected = time);
          },
          child: const Text('Open time picker'),
        ),
        const SizedBox(height: 16),
        StoryCaption(
          _selected == null
              ? 'No time selected yet.'
              : 'Selected: ${_selected!.hour.toString().padLeft(2, '0')}:'
                    '${_selected!.minute.toString().padLeft(2, '0')}',
        ),
      ],
    );
  }
}
