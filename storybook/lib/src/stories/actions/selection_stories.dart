import 'package:animal_crossing_ui/animal_crossing_ui.dart';
import 'package:flutter/widgets.dart';
import 'package:widgetbook/widgetbook.dart';

import '../../storybook_canvas.dart';

WidgetbookComponent buildSwitchStories() {
  return WidgetbookComponent(
    name: 'ACUISwitch',
    useCases: [
      WidgetbookUseCase(
        name: 'Playground',
        builder: (context) {
          final loading = context.knobs.boolean(
            label: 'Loading',
            initialValue: false,
          );
          final enabled = context.knobs.boolean(
            label: 'Enabled',
            initialValue: true,
          );
          final inlineLabels = context.knobs.boolean(
            label: 'Inline labels',
            initialValue: false,
          );
          return StoryCanvas(
            child: _SwitchPlayground(
              loading: loading,
              enabled: enabled,
              inlineLabels: inlineLabels,
            ),
          );
        },
      ),
      WidgetbookUseCase(
        name: 'States',
        builder: (context) {
          return StoryCanvas(
            child: StoryWrap(
              spacing: 32,
              runSpacing: 24,
              children: [
                const ACUISwitch(value: true, onChanged: _noop),
                const ACUISwitch(value: false, onChanged: _noop),
                const ACUISwitch(
                  value: true,
                  activeText: 'ON',
                  inactiveText: 'OFF',
                  onChanged: _noop,
                ),
                const ACUISwitch(value: false, loading: true, onChanged: _noop),
                const ACUISwitch(value: true, onChanged: null),
                const ACUISwitch(value: false, onChanged: null),
                const ACUISwitch(
                  value: true,
                  width: 38,
                  height: 20,
                  onChanged: _noop,
                ),
              ],
            ),
          );
        },
      ),
    ],
  );
}

void _noop(bool value) {}

class _SwitchPlayground extends StatefulWidget {
  const _SwitchPlayground({
    required this.loading,
    required this.enabled,
    required this.inlineLabels,
  });

  final bool loading;
  final bool enabled;
  final bool inlineLabels;

  @override
  State<_SwitchPlayground> createState() => _SwitchPlaygroundState();
}

class _SwitchPlaygroundState extends State<_SwitchPlayground> {
  bool _value = true;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        ACUISwitch(
          value: _value,
          loading: widget.loading,
          activeText: widget.inlineLabels ? 'ON' : null,
          inactiveText: widget.inlineLabels ? 'OFF' : null,
          semanticLabel: 'Island notifications',
          onChanged: widget.enabled
              ? (value) => setState(() => _value = value)
              : null,
        ),
        const SizedBox(height: 16),
        StoryCaption(_value ? 'Notifications on' : 'Notifications off'),
      ],
    );
  }
}

WidgetbookComponent buildCheckboxStories() {
  return WidgetbookComponent(
    name: 'ACUICheckbox',
    useCases: [
      WidgetbookUseCase(
        name: 'Playground',
        builder: (context) {
          final label = context.knobs.string(
            label: 'Label',
            initialValue: 'Receive island news',
          );
          final enabled = context.knobs.boolean(
            label: 'Enabled',
            initialValue: true,
          );
          final showSplash = context.knobs.boolean(
            label: 'Show splash',
            initialValue: true,
          );
          return StoryCanvas(
            child: _CheckboxPlayground(
              label: label,
              enabled: enabled,
              showSplash: showSplash,
            ),
          );
        },
      ),
      WidgetbookUseCase(
        name: 'States',
        builder: (context) {
          return StoryCanvas(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                ACUICheckbox(
                  value: true,
                  onChanged: _noop,
                  label: const Text('Checked'),
                ),
                ACUICheckbox(
                  value: false,
                  onChanged: _noop,
                  label: const Text('Unchecked'),
                ),
                const ACUICheckbox(
                  value: true,
                  onChanged: null,
                  label: Text('Checked disabled'),
                ),
                const ACUICheckbox(
                  value: false,
                  onChanged: null,
                  label: Text('Unchecked disabled'),
                ),
                const ACUICheckbox(
                  value: true,
                  onChanged: null,
                  semanticLabel: 'Standalone checkbox',
                ),
              ],
            ),
          );
        },
      ),
    ],
  );
}

class _CheckboxPlayground extends StatefulWidget {
  const _CheckboxPlayground({
    required this.label,
    required this.enabled,
    required this.showSplash,
  });

  final String label;
  final bool enabled;
  final bool showSplash;

  @override
  State<_CheckboxPlayground> createState() => _CheckboxPlaygroundState();
}

class _CheckboxPlaygroundState extends State<_CheckboxPlayground> {
  bool _value = true;

  @override
  Widget build(BuildContext context) {
    return ACUICheckbox(
      value: _value,
      showSplash: widget.showSplash,
      label: widget.label.isEmpty ? null : Text(widget.label),
      onChanged: widget.enabled
          ? (value) => setState(() => _value = value)
          : null,
    );
  }
}

WidgetbookComponent buildRadioStories() {
  return WidgetbookComponent(
    name: 'ACUIRadio',
    useCases: [
      WidgetbookUseCase(
        name: 'Playground',
        builder: (context) {
          final enabled = context.knobs.boolean(
            label: 'Enabled',
            initialValue: true,
          );
          return StoryCanvas(child: _RadioPlayground(enabled: enabled));
        },
      ),
      WidgetbookUseCase(
        name: 'States',
        builder: (context) {
          return StoryCanvas(
            child: StoryWrap(
              spacing: 32,
              runSpacing: 24,
              children: [
                ACUIRadio<String>(
                  value: 'apple',
                  groupValue: 'apple',
                  label: const Text('Selected'),
                  onChanged: _noopRadio,
                ),
                ACUIRadio<String>(
                  value: 'pear',
                  groupValue: 'apple',
                  label: const Text('Unselected'),
                  onChanged: _noopRadio,
                ),
                const ACUIRadio<String>(
                  value: 'peach',
                  groupValue: 'peach',
                  label: Text('Disabled selected'),
                  onChanged: null,
                ),
                const ACUIRadio<String>(
                  value: 'orange',
                  groupValue: 'peach',
                  label: Text('Disabled unselected'),
                  onChanged: null,
                ),
              ],
            ),
          );
        },
      ),
    ],
  );
}

WidgetbookComponent buildRadioListTileStories() {
  return WidgetbookComponent(
    name: 'ACUIRadioListTile',
    useCases: [
      WidgetbookUseCase(
        name: 'Playground',
        builder: (context) {
          final enabled = context.knobs.boolean(
            label: 'Enabled',
            initialValue: true,
          );
          final showSubtitle = context.knobs.boolean(
            label: 'Show subtitles',
            initialValue: true,
          );
          final radioSize = context.knobs.double.slider(
            label: 'Radio size',
            initialValue: 22,
            min: 16,
            max: 32,
            divisions: 8,
            precision: 0,
          );
          return StoryCanvas(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 420),
              child: _RadioListTilePlayground(
                enabled: enabled,
                showSubtitle: showSubtitle,
                radioSize: radioSize,
              ),
            ),
          );
        },
      ),
      WidgetbookUseCase(
        name: 'States',
        builder: (context) {
          return StoryCanvas(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 420),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                mainAxisSize: MainAxisSize.min,
                children: [
                  const StorySection(
                    label: 'SELECTED & UNSELECTED',
                    child: Column(
                      children: [
                        ACUIRadioListTile<String>(
                          value: 'apple',
                          groupValue: 'apple',
                          title: Text('Apple'),
                          subtitle: Text('Sweet and crisp'),
                          onChanged: _noopRadio,
                        ),
                        ACUIRadioListTile<String>(
                          value: 'pear',
                          groupValue: 'apple',
                          title: Text('Pear'),
                          subtitle: Text('Soft and juicy'),
                          onChanged: _noopRadio,
                        ),
                      ],
                    ),
                  ),
                  const StorySection(
                    label: 'DISABLED GROUP',
                    child: Column(
                      children: [
                        ACUIRadioListTile<String>(
                          value: 'peach',
                          groupValue: 'peach',
                          title: Text('Peach'),
                          subtitle: Text('Selected but locked'),
                          onChanged: null,
                        ),
                        ACUIRadioListTile<String>(
                          value: 'orange',
                          groupValue: 'peach',
                          title: Text('Orange'),
                          subtitle: Text('Unselected and locked'),
                          onChanged: null,
                        ),
                      ],
                    ),
                  ),
                  const StorySection(
                    label: 'WITHOUT SUBTITLE · CUSTOM SIZE',
                    child: Column(
                      children: [
                        ACUIRadioListTile<String>(
                          value: 'cherry',
                          groupValue: 'cherry',
                          title: Text('Cherry'),
                          radioSize: 28,
                          onChanged: _noopRadio,
                        ),
                        ACUIRadioListTile<String>(
                          value: 'peach',
                          groupValue: 'cherry',
                          title: Text('Peach'),
                          radioSize: 16,
                          onChanged: _noopRadio,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    ],
  );
}

void _noopRadio(String? value) {}

class _RadioListTilePlayground extends StatefulWidget {
  const _RadioListTilePlayground({
    required this.enabled,
    required this.showSubtitle,
    required this.radioSize,
  });

  final bool enabled;
  final bool showSubtitle;
  final double radioSize;

  @override
  State<_RadioListTilePlayground> createState() =>
      _RadioListTilePlaygroundState();
}

class _RadioListTilePlaygroundState extends State<_RadioListTilePlayground> {
  static const _options = [
    ('Apple', 'Sweet and crisp'),
    ('Pear', 'Soft and juicy'),
    ('Peach', 'Fragrant and fuzzy'),
  ];
  String _selected = 'Apple';

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      children: [
        for (final option in _options)
          ACUIRadioListTile<String>(
            value: option.$1,
            groupValue: _selected,
            title: Text(option.$1),
            subtitle: widget.showSubtitle ? Text(option.$2) : null,
            radioSize: widget.radioSize,
            onChanged: widget.enabled
                ? (value) {
                    if (value != null) {
                      setState(() => _selected = value);
                    }
                  }
                : null,
          ),
        const SizedBox(height: 12),
        StoryCaption('Selected: $_selected'),
      ],
    );
  }
}

class _RadioPlayground extends StatefulWidget {
  const _RadioPlayground({required this.enabled});

  final bool enabled;

  @override
  State<_RadioPlayground> createState() => _RadioPlaygroundState();
}

class _RadioPlaygroundState extends State<_RadioPlayground> {
  static const _options = ['Apple', 'Orange', 'Pear'];
  String _selected = 'Apple';

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        for (final option in _options)
          ACUIRadio<String>(
            value: option,
            groupValue: _selected,
            label: Text(option),
            onChanged: widget.enabled
                ? (value) {
                    if (value != null) {
                      setState(() => _selected = value);
                    }
                  }
                : null,
          ),
        const SizedBox(height: 12),
        StoryCaption('Selected: $_selected'),
      ],
    );
  }
}
