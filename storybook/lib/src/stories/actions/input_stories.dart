import 'package:animal_crossing_ui/animal_crossing_ui.dart';
import 'package:flutter/widgets.dart';
import 'package:widgetbook/widgetbook.dart';

import '../../storybook_canvas.dart';

WidgetbookComponent buildTextFieldStories() {
  return WidgetbookComponent(
    name: 'ACUITextField',
    useCases: [
      WidgetbookUseCase(
        name: 'Playground',
        builder: (context) {
          final placeholder = context.knobs.string(
            label: 'Placeholder',
            initialValue: 'Island name',
          );
          final status = context.knobs.object.dropdown<ACUITextFieldStatus>(
            label: 'Status',
            options: ACUITextFieldStatus.values,
            initialOption: ACUITextFieldStatus.none,
            labelBuilder: (status) => switch (status) {
              ACUITextFieldStatus.none => 'None',
              ACUITextFieldStatus.error => 'Error',
              ACUITextFieldStatus.warning => 'Warning',
            },
          );
          final size = context.knobs.object.dropdown<ACUITextFieldSize>(
            label: 'Size',
            options: ACUITextFieldSize.values,
            initialOption: ACUITextFieldSize.middle,
            labelBuilder: (size) => switch (size) {
              ACUITextFieldSize.small => 'Small',
              ACUITextFieldSize.middle => 'Middle',
              ACUITextFieldSize.large => 'Large',
            },
          );
          final enabled = context.knobs.boolean(
            label: 'Enabled',
            initialValue: true,
          );
          final shadow = context.knobs.boolean(
            label: 'Shadow',
            initialValue: false,
          );
          final obscure = context.knobs.boolean(
            label: 'Obscure text',
            initialValue: false,
          );
          final allowClear = context.knobs.boolean(
            label: 'Allow clear',
            initialValue: false,
          );

          return StoryCanvas(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 380),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                mainAxisSize: MainAxisSize.min,
                children: [
                  ACUITextField(
                    placeholder: placeholder,
                    status: status,
                    size: size,
                    enabled: enabled,
                    shadow: shadow,
                    obscureText: obscure,
                    allowClear: allowClear,
                  ),
                  const SizedBox(height: 16),
                  const StoryCaption(
                    'Type into the field to test focus, clear and status.',
                  ),
                ],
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
              constraints: BoxConstraints(maxWidth: 380),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                mainAxisSize: MainAxisSize.min,
                children: [
                  StorySection(
                    label: 'SIZES',
                    child: Column(
                      children: [
                        ACUITextField(
                          placeholder: 'Small field',
                          size: ACUITextFieldSize.small,
                        ),
                        SizedBox(height: 12),
                        ACUITextField(placeholder: 'Middle field'),
                        SizedBox(height: 12),
                        ACUITextField(
                          placeholder: 'Large field',
                          size: ACUITextFieldSize.large,
                        ),
                      ],
                    ),
                  ),
                  StorySection(
                    label: 'STATUS',
                    child: Column(
                      children: [
                        ACUITextField(
                          placeholder: 'Error message',
                          status: ACUITextFieldStatus.error,
                        ),
                        SizedBox(height: 12),
                        ACUITextField(
                          placeholder: 'Warning message',
                          status: ACUITextFieldStatus.warning,
                        ),
                        SizedBox(height: 12),
                        ACUITextField(
                          placeholder: 'With 3D shadow',
                          shadow: true,
                        ),
                      ],
                    ),
                  ),
                  StorySection(
                    label: 'DISABLED & MULTILINE',
                    child: Column(
                      children: [
                        ACUITextField(
                          placeholder: 'Disabled field',
                          enabled: false,
                        ),
                        SizedBox(height: 12),
                        ACUITextField(
                          placeholder: 'Write a message...',
                          maxLines: 3,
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

WidgetbookComponent buildSearchBarStories() {
  return WidgetbookComponent(
    name: 'ACUISearchBar',
    useCases: [
      WidgetbookUseCase(
        name: 'Playground',
        builder: (context) {
          final placeholder = context.knobs.string(
            label: 'Placeholder',
            initialValue: 'Search the catalog',
          );
          final showClear = context.knobs.boolean(
            label: 'Show clear button',
            initialValue: true,
          );
          return StoryCanvas(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 380),
              child: _SearchPlayground(
                placeholder: placeholder,
                showClearButton: showClear,
              ),
            ),
          );
        },
      ),
      WidgetbookUseCase(
        name: 'Empty',
        builder: (context) {
          return StoryCanvas(
            child: ConstrainedBox(
              constraints: BoxConstraints(maxWidth: 380),
              child: ACUISearchBar(placeholder: 'Search villagers'),
            ),
          );
        },
      ),
    ],
  );
}

class _SearchPlayground extends StatefulWidget {
  const _SearchPlayground({
    required this.placeholder,
    required this.showClearButton,
  });

  final String placeholder;
  final bool showClearButton;

  @override
  State<_SearchPlayground> createState() => _SearchPlaygroundState();
}

class _SearchPlaygroundState extends State<_SearchPlayground> {
  late final TextEditingController _controller = TextEditingController(
    text: 'fishing rod',
  );

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ACUISearchBar(
      controller: _controller,
      placeholder: widget.placeholder,
      showClearButton: widget.showClearButton,
    );
  }
}

WidgetbookComponent buildDropdownStories() {
  return WidgetbookComponent(
    name: 'ACUIDropdown',
    useCases: [
      WidgetbookUseCase(
        name: 'Playground',
        builder: (context) {
          final hint = context.knobs.string(
            label: 'Hint',
            initialValue: 'Choose a fruit',
          );
          final enabled = context.knobs.boolean(
            label: 'Enabled',
            initialValue: true,
          );
          return StoryCanvas(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 280),
              child: _DropdownPlayground(
                hint: hint,
                enabled: enabled,
                initialValue: 'Apple',
              ),
            ),
          );
        },
      ),
      WidgetbookUseCase(
        name: 'States',
        builder: (context) {
          return const StoryCanvas(
            child: StoryWrap(
              spacing: 24,
              runSpacing: 24,
              children: [
                SizedBox(
                  width: 240,
                  child: _DropdownPlayground(
                    hint: 'No selection',
                    enabled: true,
                    initialValue: null,
                  ),
                ),
                SizedBox(
                  width: 240,
                  child: _DropdownPlayground(
                    hint: 'Disabled menu',
                    enabled: false,
                    initialValue: 'Orange',
                  ),
                ),
              ],
            ),
          );
        },
      ),
    ],
  );
}

class _DropdownPlayground extends StatefulWidget {
  const _DropdownPlayground({
    required this.hint,
    required this.enabled,
    required this.initialValue,
  });

  final String hint;
  final bool enabled;
  final String? initialValue;

  @override
  State<_DropdownPlayground> createState() => _DropdownPlaygroundState();
}

class _DropdownPlaygroundState extends State<_DropdownPlayground> {
  static const _fruits = ['Apple', 'Orange', 'Pear', 'Peach', 'Cherry'];

  late String? _selected = widget.initialValue;

  @override
  void didUpdateWidget(covariant _DropdownPlayground oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.initialValue != widget.initialValue) {
      _selected = widget.initialValue;
    }
  }

  @override
  Widget build(BuildContext context) {
    return ACUIDropdown<String>(
      value: _selected,
      hint: Text(widget.hint),
      items: [
        for (final fruit in _fruits)
          ACUIDropdownItem<String>(value: fruit, child: Text(fruit)),
      ],
      onChanged: widget.enabled
          ? (value) => setState(() => _selected = value)
          : null,
    );
  }
}
