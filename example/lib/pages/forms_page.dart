import 'package:flutter/widgets.dart';
import 'package:animal_crossing_ui/animal_crossing_ui.dart';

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

    return SingleChildScrollView(
      padding: const EdgeInsets.all(ACUISpacing.lg),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Text Fields',
            style: ACUITextStyles.headlineMedium.copyWith(
              color: theme.textColor,
            ),
          ),
          const SizedBox(height: ACUISpacing.md),

          ACUITextField(
            controller: _textController,
            placeholder: 'Enter your name...',
          ),
          const SizedBox(height: ACUISpacing.sm),

          ACUITextField(placeholder: 'Password', obscureText: true),
          const SizedBox(height: ACUISpacing.sm),

          ACUITextField(placeholder: 'Multiline text...', maxLines: 3),

          const SizedBox(height: ACUISpacing.xl),
          const ACUIDivider(),
          const SizedBox(height: ACUISpacing.xl),

          Text(
            'Checkboxes & Switches',
            style: ACUITextStyles.headlineMedium.copyWith(
              color: theme.textColor,
            ),
          ),
          const SizedBox(height: ACUISpacing.md),

          Row(
            children: [
              ACUICheckbox(
                value: _checkboxValue,
                onChanged: (value) => setState(() => _checkboxValue = value),
              ),
              const SizedBox(width: ACUISpacing.sm),
              Text(
                'Checkbox',
                style: ACUITextStyles.bodyMedium.copyWith(
                  color: theme.textColor,
                ),
              ),
            ],
          ),
          const SizedBox(height: ACUISpacing.md),

          Row(
            children: [
              ACUISwitch(
                value: _switchValue,
                onChanged: (value) => setState(() => _switchValue = value),
              ),
              const SizedBox(width: ACUISpacing.sm),
              Text(
                'Switch',
                style: ACUITextStyles.bodyMedium.copyWith(
                  color: theme.textColor,
                ),
              ),
            ],
          ),

          const SizedBox(height: ACUISpacing.xl),
          const ACUIDivider(),
          const SizedBox(height: ACUISpacing.xl),

          Text(
            'Slider',
            style: ACUITextStyles.headlineMedium.copyWith(
              color: theme.textColor,
            ),
          ),
          const SizedBox(height: ACUISpacing.md),

          ACUISlider(
            value: _sliderValue,
            onChanged: (value) => setState(() => _sliderValue = value),
          ),
          const SizedBox(height: ACUISpacing.sm),
          Text(
            'Value: ${(_sliderValue * 100).toStringAsFixed(0)}%',
            style: ACUITextStyles.bodyMedium.copyWith(
              color: theme.textSecondaryColor,
            ),
          ),

          const SizedBox(height: ACUISpacing.xl),
          const ACUIDivider(),
          const SizedBox(height: ACUISpacing.xl),

          Text(
            'Pickers',
            style: ACUITextStyles.headlineMedium.copyWith(
              color: theme.textColor,
            ),
          ),
          const SizedBox(height: ACUISpacing.md),

          ACUIButton(
            onPressed: () async {
              final date = await showACUIDatePicker(
                context: context,
                initialDate: DateTime.now(),
              );
              if (date != null && context.mounted) {
                showACUISnackbar(
                  context: context,
                  message: 'Selected: ${date.year}-${date.month}-${date.day}',
                );
              }
            },
            child: const Text('Show Date Picker'),
          ),
          const SizedBox(height: ACUISpacing.sm),

          ACUIButton(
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
    );
  }
}
