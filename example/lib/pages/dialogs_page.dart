import 'package:flutter/widgets.dart';
import 'package:animal_crossing_ui/animal_crossing_ui.dart';
import '../widgets/demo_layout.dart';

class DialogsPage extends StatelessWidget {
  const DialogsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = ACUITheme.of(context);

    return DemoScroll(
      maxWidth: 840,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const DemoPageHeader(
            title: 'Dialogs & Overlays',
            subtitle: 'Dialogs, alerts, snackbars and tooltips.',
          ),
          const SizedBox(height: ACUISpacing.sm),
          ACUISection(
            title: 'Dialogs',
            description: 'Modal dialog and confirmation alert helpers.',
            content: Wrap(
              spacing: ACUISpacing.md,
              runSpacing: ACUISpacing.sm,
              children: [
                ACUIButton(
                  onPressed: () {
                    showACUIDialog<void>(
                      context: context,
                      builder: (context) => ACUIDialog(
                        title: const Text('Simple Dialog'),
                        content: const Text(
                          'This is a simple dialog with a message.',
                        ),
                        actions: [
                          ACUIButton(
                            variant: ACUIButtonVariant.text,
                            onPressed: () => Navigator.of(context).pop(),
                            child: const Text('Close'),
                          ),
                        ],
                      ),
                    );
                  },
                  child: const Text('Show Dialog'),
                ),
                ACUIButton(
                  variant: ACUIButtonVariant.secondary,
                  onPressed: () async {
                    final result = await showACUIAlert(
                      context: context,
                      title: 'Confirm Action',
                      message: 'Are you sure you want to continue?',
                      confirmText: 'Yes',
                      cancelText: 'No',
                    );
                    if (context.mounted) {
                      showACUISnackbar(
                        context: context,
                        message: result == true ? 'Confirmed!' : 'Cancelled',
                      );
                    }
                  },
                  child: const Text('Show Alert'),
                ),
              ],
            ),
          ),
          ACUISection(
            title: 'Snackbars',
            description: 'Transient messages with theme colors.',
            content: Wrap(
              spacing: ACUISpacing.md,
              runSpacing: ACUISpacing.sm,
              children: [
                ACUIButton(
                  variant: ACUIButtonVariant.secondary,
                  onPressed: () {
                    showACUISnackbar(
                      context: context,
                      message: 'This is a snackbar message!',
                    );
                  },
                  child: const Text('Show Snackbar'),
                ),
                ACUIButton(
                  variant: ACUIButtonVariant.secondary,
                  onPressed: () {
                    showACUISnackbar(
                      context: context,
                      message: 'Success message',
                      backgroundColor: theme.successColor,
                    );
                  },
                  child: const Text('Success Snackbar'),
                ),
                ACUIButton(
                  variant: ACUIButtonVariant.secondary,
                  onPressed: () {
                    showACUISnackbar(
                      context: context,
                      message: 'Error occurred!',
                      backgroundColor: theme.errorColor,
                    );
                  },
                  child: const Text('Error Snackbar'),
                ),
              ],
            ),
          ),
          ACUISection(
            title: 'Tooltips',
            description: 'Hover or focus a button to reveal its tooltip.',
            content: Wrap(
              spacing: ACUISpacing.md,
              runSpacing: ACUISpacing.sm,
              children: [
                ACUITooltip(
                  message: 'This is a tooltip!',
                  child: ACUIButton(
                    variant: ACUIButtonVariant.secondary,
                    onPressed: () {},
                    child: const Text('Hover me'),
                  ),
                ),
                ACUITooltip(
                  message: 'Another tooltip',
                  child: ACUIButton(
                    variant: ACUIButtonVariant.secondary,
                    onPressed: () {},
                    child: const Text('Or me'),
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
