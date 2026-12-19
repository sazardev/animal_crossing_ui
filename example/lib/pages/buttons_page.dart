import 'package:flutter/widgets.dart';
import 'package:animal_crossing_ui/animal_crossing_ui.dart';
import '../widgets/demo_layout.dart';

class ButtonsPage extends StatelessWidget {
  const ButtonsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return DemoScroll(
      maxWidth: 920,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const DemoPageHeader(
            title: 'Buttons',
            subtitle: 'Variants, sizes and states.',
          ),
          const SizedBox(height: ACUISpacing.sm),
          ACUISection(
            title: 'Button Variants',
            description: 'Primary, secondary and text button styles.',
            content: Wrap(
              spacing: ACUISpacing.md,
              runSpacing: ACUISpacing.sm,
              children: [
                ACUIButton(
                  onPressed: () => showACUISnackbar(
                    context: context,
                    message: 'Primary button pressed!',
                  ),
                  child: const Text('Primary Button'),
                ),
                ACUIButton(
                  variant: ACUIButtonVariant.secondary,
                  onPressed: () => showACUISnackbar(
                    context: context,
                    message: 'Secondary button pressed!',
                  ),
                  child: const Text('Secondary Button'),
                ),
                ACUIButton(
                  variant: ACUIButtonVariant.text,
                  onPressed: () => showACUISnackbar(
                    context: context,
                    message: 'Text button pressed!',
                  ),
                  child: const Text('Text Button'),
                ),
              ],
            ),
          ),
          ACUISection(
            title: 'Button Sizes',
            description: 'Small, medium and large buttons.',
            content: Wrap(
              spacing: ACUISpacing.md,
              runSpacing: ACUISpacing.sm,
              crossAxisAlignment: WrapCrossAlignment.center,
              children: [
                ACUIButton(
                  size: ACUIButtonSize.small,
                  onPressed: () {},
                  child: const Text('Small'),
                ),
                ACUIButton(
                  size: ACUIButtonSize.medium,
                  onPressed: () {},
                  child: const Text('Medium'),
                ),
                ACUIButton(
                  size: ACUIButtonSize.large,
                  onPressed: () {},
                  child: const Text('Large'),
                ),
              ],
            ),
          ),
          ACUISection(
            title: 'Button States',
            description: 'Disabled, loading, danger and full-width states.',
            content: Wrap(
              spacing: ACUISpacing.md,
              runSpacing: ACUISpacing.sm,
              crossAxisAlignment: WrapCrossAlignment.center,
              children: [
                const ACUIButton(onPressed: null, child: Text('Disabled')),
                ACUIButton(
                  disabled: true,
                  onPressed: () {},
                  child: const Text('Disabled Prop'),
                ),
                ACUIButton(
                  loading: true,
                  onPressed: () {},
                  child: const Text('Loading'),
                ),
                ACUIButton(
                  danger: true,
                  onPressed: () {},
                  child: const Text('Danger'),
                ),
                ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 320),
                  child: ACUIButton(
                    fullWidth: true,
                    onPressed: () {},
                    child: const Text('Full Width'),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
