import 'package:flutter/widgets.dart';
import 'package:animal_crossing_ui/animal_crossing_ui.dart';

class ButtonsPage extends StatelessWidget {
  const ButtonsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = ACUITheme.of(context);

    return SingleChildScrollView(
      padding: const EdgeInsets.all(ACUISpacing.lg),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            'Button Variants',
            style: ACUITextStyles.headlineMedium.copyWith(
              color: theme.textColor,
            ),
          ),
          const SizedBox(height: ACUISpacing.md),

          ACUIButton(
            onPressed: () => showACUISnackbar(
              context: context,
              message: 'Primary button pressed!',
            ),
            child: const Text('Primary Button'),
          ),
          const SizedBox(height: ACUISpacing.sm),

          ACUIButton(
            variant: ACUIButtonVariant.secondary,
            onPressed: () => showACUISnackbar(
              context: context,
              message: 'Secondary button pressed!',
            ),
            child: const Text('Secondary Button'),
          ),
          const SizedBox(height: ACUISpacing.sm),

          ACUIButton(
            variant: ACUIButtonVariant.text,
            onPressed: () => showACUISnackbar(
              context: context,
              message: 'Text button pressed!',
            ),
            child: const Text('Text Button'),
          ),

          const SizedBox(height: ACUISpacing.xl),
          const ACUIDivider(),
          const SizedBox(height: ACUISpacing.xl),

          Text(
            'Button Sizes',
            style: ACUITextStyles.headlineMedium.copyWith(
              color: theme.textColor,
            ),
          ),
          const SizedBox(height: ACUISpacing.md),

          ACUIButton(
            size: ACUIButtonSize.small,
            onPressed: () {},
            child: const Text('Small'),
          ),
          const SizedBox(height: ACUISpacing.sm),

          ACUIButton(
            size: ACUIButtonSize.medium,
            onPressed: () {},
            child: const Text('Medium'),
          ),
          const SizedBox(height: ACUISpacing.sm),

          ACUIButton(
            size: ACUIButtonSize.large,
            onPressed: () {},
            child: const Text('Large'),
          ),

          const SizedBox(height: ACUISpacing.xl),
          const ACUIDivider(),
          const SizedBox(height: ACUISpacing.xl),

          Text(
            'Button States',
            style: ACUITextStyles.headlineMedium.copyWith(
              color: theme.textColor,
            ),
          ),
          const SizedBox(height: ACUISpacing.md),

          const ACUIButton(onPressed: null, child: Text('Disabled Button')),
          const SizedBox(height: ACUISpacing.sm),

          ACUIButton(
            fullWidth: true,
            onPressed: () {},
            child: const Text('Full Width Button'),
          ),
        ],
      ),
    );
  }
}
