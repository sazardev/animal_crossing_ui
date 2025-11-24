import 'package:flutter/widgets.dart';
import 'package:animal_crossing_ui/animal_crossing_ui.dart';

class DialogsPage extends StatelessWidget {
  const DialogsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = ACUITheme.of(context);

    return SingleChildScrollView(
      padding: const EdgeInsets.all(ACUISpacing.lg),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            'Dialogs',
            style: ACUITextStyles.headlineMedium.copyWith(
              color: theme.textColor,
            ),
          ),
          const SizedBox(height: ACUISpacing.md),

          ACUIButton(
            onPressed: () {
              showACUIDialog(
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
          const SizedBox(height: ACUISpacing.sm),

          ACUIButton(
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

          const SizedBox(height: ACUISpacing.xl),
          const ACUIDivider(),
          const SizedBox(height: ACUISpacing.xl),

          Text(
            'Snackbars',
            style: ACUITextStyles.headlineMedium.copyWith(
              color: theme.textColor,
            ),
          ),
          const SizedBox(height: ACUISpacing.md),

          ACUIButton(
            onPressed: () {
              showACUISnackbar(
                context: context,
                message: 'This is a snackbar message!',
              );
            },
            child: const Text('Show Snackbar'),
          ),
          const SizedBox(height: ACUISpacing.sm),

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
          const SizedBox(height: ACUISpacing.sm),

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

          const SizedBox(height: ACUISpacing.xl),
          const ACUIDivider(),
          const SizedBox(height: ACUISpacing.xl),

          Text(
            'Tooltips',
            style: ACUITextStyles.headlineMedium.copyWith(
              color: theme.textColor,
            ),
          ),
          const SizedBox(height: ACUISpacing.md),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              ACUITooltip(
                message: 'This is a tooltip!',
                child: Container(
                  padding: const EdgeInsets.all(ACUISpacing.md),
                  decoration: BoxDecoration(
                    color: theme.primaryColor,
                    borderRadius: BorderRadius.circular(ACUIBorderRadius.md),
                  ),
                  child: Text(
                    'Hover me',
                    style: ACUITextStyles.bodyMedium.copyWith(
                      color: theme.surfaceColor,
                    ),
                  ),
                ),
              ),
              ACUITooltip(
                message: 'Another tooltip',
                child: Container(
                  padding: const EdgeInsets.all(ACUISpacing.md),
                  decoration: BoxDecoration(
                    color: ACUIColors.cherryBlossom,
                    borderRadius: BorderRadius.circular(ACUIBorderRadius.md),
                  ),
                  child: Text(
                    'Or me',
                    style: ACUITextStyles.bodyMedium.copyWith(
                      color: theme.surfaceColor,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
