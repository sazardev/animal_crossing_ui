import 'package:flutter/widgets.dart';
import 'package:animal_crossing_ui/animal_crossing_ui.dart';
import '../widgets/demo_layout.dart';

class FormsPage extends StatefulWidget {
  const FormsPage({super.key});

  @override
  State<FormsPage> createState() => _FormsPageState();
}

class _FormsPageState extends State<FormsPage> {
  bool _checkboxValue = false;
  bool _switchValue = false;
  double _sliderValue = 0.5;
  final _textController = TextEditingController();

  @override
  void dispose() {
    _textController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = ACUITheme.of(context);

    return DemoScroll(
      maxWidth: 680,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const DemoPageHeader(
            title: 'Forms',
            subtitle: 'Text fields, toggles, sliders and pickers.',
          ),
          const SizedBox(height: ACUISpacing.sm),
          ACUISection(
            title: 'Text Fields',
            description: 'Single line, password, multiline and clearable.',
            content: ACUICard(
              child: Column(
                children: [
                  ACUITextField(
                    controller: _textController,
                    placeholder: 'Enter your name...',
                    allowClear: true,
                  ),
                  const SizedBox(height: ACUISpacing.sm),
                  const ACUITextField(
                    placeholder: 'Password',
                    obscureText: true,
                  ),
                  const SizedBox(height: ACUISpacing.sm),
                  const ACUITextField(
                    placeholder: 'Multiline text...',
                    maxLines: 3,
                  ),
                ],
              ),
            ),
          ),
          ACUISection(
            title: 'Checkboxes & Switches',
            description: 'List tiles with native toggle controls.',
            content: ACUICard(
              padding: const EdgeInsets.symmetric(
                horizontal: ACUISpacing.sm,
                vertical: ACUISpacing.xs,
              ),
              child: Column(
                children: [
                  ACUIListTile(
                    title: Text(
                      'Checkbox',
                      style: ACUITextStyles.bodyMedium.copyWith(
                        color: theme.textColor,
                      ),
                    ),
                    trailing: ACUICheckbox(
                      value: _checkboxValue,
                      onChanged: (value) =>
                          setState(() => _checkboxValue = value),
                    ),
                    onTap: () =>
                        setState(() => _checkboxValue = !_checkboxValue),
                  ),
                  const ACUIDivider(),
                  ACUIListTile(
                    title: Text(
                      'Switch',
                      style: ACUITextStyles.bodyMedium.copyWith(
                        color: theme.textColor,
                      ),
                    ),
                    trailing: ACUISwitch(
                      value: _switchValue,
                      onChanged: (value) =>
                          setState(() => _switchValue = value),
                    ),
                    onTap: () => setState(() => _switchValue = !_switchValue),
                  ),
                ],
              ),
            ),
          ),
          ACUISection(
            title: 'Slider',
            description: 'Native island slider with live value.',
            content: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ACUISlider(
                  value: _sliderValue,
                  onChanged: (value) => setState(() => _sliderValue = value),
                ),
                const SizedBox(height: ACUISpacing.xs),
                Text(
                  'Value: ${(_sliderValue * 100).toStringAsFixed(0)}%',
                  style: ACUITextStyles.bodyMedium.copyWith(
                    color: theme.textSecondaryColor,
                  ),
                ),
              ],
            ),
          ),
          ACUISection(
            title: 'Pickers',
            description: 'Date and time pickers with native dialogs.',
            content: Wrap(
              spacing: ACUISpacing.md,
              runSpacing: ACUISpacing.sm,
              children: [
                ACUIButton(
                  onPressed: () async {
                    final date = await showACUIDatePicker(
                      context: context,
                      initialDate: DateTime.now(),
                    );
                    if (date != null && context.mounted) {
                      showACUISnackbar(
                        context: context,
                        message:
                            'Selected: ${date.year}-${date.month}-${date.day}',
                      );
                    }
                  },
                  child: const Text('Show Date Picker'),
                ),
                ACUIButton(
                  variant: ACUIButtonVariant.secondary,
                  onPressed: () async {
                    final time = await showACUITimePicker(
                      context: context,
                      initialTime: const TimeOfDay(hour: 12, minute: 0),
                    );
                    if (time != null && context.mounted) {
                      showACUISnackbar(
                        context: context,
                        message: 'Selected: ${time.format12Hour()}',
                      );
                    }
                  },
                  child: const Text('Show Time Picker'),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
