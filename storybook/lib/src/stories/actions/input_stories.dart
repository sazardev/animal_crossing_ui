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
              child: _TextFieldPlayground(
                placeholder: placeholder,
                status: status,
                size: size,
                enabled: enabled,
                shadow: shadow,
                obscure: obscure,
                allowClear: allowClear,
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
        name: 'States',
        builder: (context) {
          return StoryCanvas(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 380),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                mainAxisSize: MainAxisSize.min,
                children: [
                  const StorySection(
                    label: 'DEFAULT & WITHOUT CLEAR',
                    child: Column(
                      children: [
                        ACUISearchBar(placeholder: 'Search the catalog'),
                        SizedBox(height: 12),
                        ACUISearchBar(
                          placeholder: 'Search without clear button',
                          showClearButton: false,
                        ),
                      ],
                    ),
                  ),
                  const StorySection(
                    label: 'PREFILLED',
                    child: _PrefilledSearchBar(),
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

class _PrefilledSearchBar extends StatefulWidget {
  const _PrefilledSearchBar();

  @override
  State<_PrefilledSearchBar> createState() => _PrefilledSearchBarState();
}

class _PrefilledSearchBarState extends State<_PrefilledSearchBar> {
  final TextEditingController _controller = TextEditingController(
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
      placeholder: 'Search villagers',
    );
  }
}

class _TextFieldPlayground extends StatefulWidget {
  const _TextFieldPlayground({
    required this.placeholder,
    required this.status,
    required this.size,
    required this.enabled,
    required this.shadow,
    required this.obscure,
    required this.allowClear,
  });

  final String placeholder;
  final ACUITextFieldStatus status;
  final ACUITextFieldSize size;
  final bool enabled;
  final bool shadow;
  final bool obscure;
  final bool allowClear;

  @override
  State<_TextFieldPlayground> createState() => _TextFieldPlaygroundState();
}

class _TextFieldPlaygroundState extends State<_TextFieldPlayground> {
  String _lastChange = '';
  int _submissions = 0;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      children: [
        ACUITextField(
          placeholder: widget.placeholder,
          status: widget.status,
          size: widget.size,
          enabled: widget.enabled,
          shadow: widget.shadow,
          obscureText: widget.obscure,
          allowClear: widget.allowClear,
          onChanged: (value) => setState(() => _lastChange = value),
          onSubmitted: (_) => setState(() => _submissions++),
          onClear: () => setState(() => _lastChange = ''),
        ),
        const SizedBox(height: 16),
        StoryCaption(
          _lastChange.isEmpty
              ? 'Type into the field to test focus, clear and status.'
              : 'Last change: "$_lastChange" · submissions: $_submissions',
        ),
      ],
    );
  }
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
  String _lastQuery = 'fishing rod';
  int _submissions = 0;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      children: [
        ACUISearchBar(
          controller: _controller,
          placeholder: widget.placeholder,
          showClearButton: widget.showClearButton,
          onChanged: (value) => setState(() => _lastQuery = value),
          onSubmitted: (_) => setState(() => _submissions++),
        ),
        const SizedBox(height: 16),
        StoryCaption('Query: "$_lastQuery" · submissions: $_submissions'),
      ],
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
