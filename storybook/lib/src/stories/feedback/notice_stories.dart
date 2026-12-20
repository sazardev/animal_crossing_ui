import 'package:animal_crossing_ui/animal_crossing_ui.dart';
import 'package:flutter/widgets.dart';
import 'package:widgetbook/widgetbook.dart';

import '../../storybook_canvas.dart';

WidgetbookComponent buildBannerStories() {
  return WidgetbookComponent(
    name: 'ACUIBanner',
    useCases: [
      WidgetbookUseCase(
        name: 'Playground',
        builder: (context) {
          final type = context.knobs.object.dropdown<ACUIBannerType>(
            label: 'Type',
            options: ACUIBannerType.values,
            initialOption: ACUIBannerType.info,
          );
          final title = context.knobs.string(
            label: 'Title',
            initialValue: 'Island announcement',
          );
          final message = context.knobs.string(
            label: 'Message',
            initialValue: 'The fireworks festival starts at 7 PM tonight.',
          );
          final dismissible = context.knobs.boolean(
            label: 'Dismissible',
            initialValue: true,
          );
          return StoryCanvas(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 520),
              child: ACUIBanner(
                type: type,
                title: title.isEmpty ? null : title,
                message: message.isEmpty ? 'Banner message' : message,
                onDismiss: dismissible ? () {} : null,
              ),
            ),
          );
        },
      ),
      WidgetbookUseCase(
        name: 'Types',
        builder: (context) {
          return StoryCanvas(
            child: ConstrainedBox(
              constraints: BoxConstraints(maxWidth: 520),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                mainAxisSize: MainAxisSize.min,
                children: [
                  ACUIBanner(
                    message: 'Info: new villagers arrived on the island.',
                  ),
                  SizedBox(height: 12),
                  ACUIBanner(
                    type: ACUIBannerType.success,
                    message: 'Success: your fossils were donated.',
                  ),
                  SizedBox(height: 12),
                  ACUIBanner(
                    type: ACUIBannerType.warning,
                    message: 'Warning: turnip prices change at noon.',
                  ),
                  SizedBox(height: 12),
                  ACUIBanner(
                    type: ACUIBannerType.error,
                    message: 'Error: the island is full.',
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

WidgetbookComponent buildAlertStories() {
  return WidgetbookComponent(
    name: 'ACUIAlert',
    useCases: [
      WidgetbookUseCase(
        name: 'Playground',
        builder: (context) {
          final title = context.knobs.string(
            label: 'Title',
            initialValue: 'Move your house?',
          );
          final message = context.knobs.string(
            label: 'Message',
            initialValue: 'Tom Nook will charge 30,000 Bells for the move.',
          );
          final confirmText = context.knobs.string(
            label: 'Confirm text',
            initialValue: 'Move',
          );
          final cancelText = context.knobs.string(
            label: 'Cancel text',
            initialValue: 'Cancel',
          );
          final confirmColor = context.knobs.color(
            label: 'Confirm color',
            initialValue: ACUITheme.of(context).warningColor,
          );
          return StoryCanvas(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                ACUIAlert(
                  title: title.isEmpty ? 'Alert' : title,
                  message: message.isEmpty ? 'Something happened.' : message,
                  confirmText: confirmText.isEmpty ? 'OK' : confirmText,
                  cancelText: cancelText.isEmpty ? null : cancelText,
                  confirmColor: confirmColor,
                ),
                const SizedBox(height: 12),
                const StoryCaption(
                  'Use showACUIAlert(context: ...) to present it as a modal.',
                ),
              ],
            ),
          );
        },
      ),
      WidgetbookUseCase(
        name: 'Single action',
        builder: (context) {
          return const StoryCanvas(
            child: ACUIAlert(
              title: 'Saved',
              message: 'Your island dream address has been updated.',
              confirmText: 'Got it',
            ),
          );
        },
      ),
    ],
  );
}

WidgetbookComponent buildDialogStories() {
  return WidgetbookComponent(
    name: 'ACUIDialog',
    useCases: [
      WidgetbookUseCase(
        name: 'Gallery',
        builder: (context) {
          return StoryCanvas(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              mainAxisSize: MainAxisSize.min,
              children: [
                StorySection(
                  label: 'GAME (BLOB)',
                  child: ACUIDialog(
                    title: const Text('Island invitation'),
                    content: const Text(
                      'Would you like to visit the island for a cup of tea?',
                    ),
                    onClose: () {},
                    actions: [
                      ACUIModalButton(label: 'Decline', onPressed: () {}),
                      ACUIModalButton(
                        label: 'Visit',
                        primary: true,
                        onPressed: () {},
                      ),
                    ],
                  ),
                ),
                StorySection(
                  label: 'ROUNDED',
                  child: ACUIDialog(
                    variant: ACUIDialogVariant.rounded,
                    title: const Text('Edit nickname'),
                    content: const Text(
                      'Your friends will see this nickname on the island.',
                    ),
                    onClose: () {},
                    actions: [
                      ACUIModalButton(label: 'Cancel', onPressed: () {}),
                      ACUIModalButton(
                        label: 'Save',
                        primary: true,
                        onPressed: () {},
                      ),
                    ],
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

WidgetbookComponent buildDialogBoxStories() {
  return WidgetbookComponent(
    name: 'ACUIDialogBox',
    useCases: [
      WidgetbookUseCase(
        name: 'Playground',
        builder: (context) {
          final character = context.knobs.string(
            label: 'Character',
            initialValue: 'Isabelle',
          );
          final message = context.knobs.string(
            label: 'Message',
            initialValue:
                'Welcome to the island! I have a few tips to help you '
                'settle in and make new friends.',
            maxLines: 3,
          );
          final speed = context.knobs.object.dropdown<TextSpeed>(
            label: 'Text speed',
            options: TextSpeed.values,
            initialOption: TextSpeed.normal,
          );
          final showCursor = context.knobs.boolean(
            label: 'Show continue cursor',
            initialValue: true,
          );
          return StoryCanvas(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 520),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                mainAxisSize: MainAxisSize.min,
                children: [
                  ACUIDialogBox(
                    character: character.isEmpty ? null : character,
                    message: message.isEmpty ? 'Hello there!' : message,
                    textSpeed: speed,
                    showCursor: showCursor,
                    onTap: () {},
                  ),
                  const SizedBox(height: 16),
                  const StoryCaption(
                    'Tap once to finish typing, tap again to continue.',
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

WidgetbookComponent buildSnackbarStories() {
  return WidgetbookComponent(
    name: 'ACUISnackbar',
    useCases: [
      WidgetbookUseCase(
        name: 'Playground',
        builder: (context) {
          final message = context.knobs.string(
            label: 'Message',
            initialValue: 'Island saved to your dream address.',
          );
          final withAction = context.knobs.boolean(
            label: 'Action button',
            initialValue: true,
          );
          final theme = ACUITheme.of(context);
          return StoryCanvas(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                ACUIButton(
                  onPressed: () {
                    showACUISnackbar(
                      context: context,
                      message: message.isEmpty ? 'Notification' : message,
                      action: withAction
                          ? GestureDetector(
                              onTap: () {},
                              child: Text(
                                'Undo',
                                style: ACUITextStyles.labelLarge.copyWith(
                                  color: theme.primaryColor,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            )
                          : null,
                    );
                  },
                  child: const Text('Show snackbar'),
                ),
                const SizedBox(height: 16),
                const StoryCaption(
                  'The snackbar is inserted into the preview overlay for 3s.',
                ),
              ],
            ),
          );
        },
      ),
    ],
  );
}

WidgetbookComponent buildToastStories() {
  return WidgetbookComponent(
    name: 'ACUIToast',
    useCases: [
      WidgetbookUseCase(
        name: 'Playground',
        builder: (context) {
          final type = context.knobs.object.dropdown<ACUIToastType>(
            label: 'Type',
            options: ACUIToastType.values,
            initialOption: ACUIToastType.success,
          );
          final title = context.knobs.string(
            label: 'Title',
            initialValue: 'Saved',
          );
          final message = context.knobs.string(
            label: 'Message',
            initialValue: 'Your outfit has been updated.',
          );
          final position = context.knobs.object.dropdown<ACUIToastPosition>(
            label: 'Position',
            options: ACUIToastPosition.values,
            initialOption: ACUIToastPosition.bottom,
          );
          return StoryCanvas(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 420),
              child: ACUIToast(
                type: type,
                title: title.isEmpty ? null : title,
                message: message.isEmpty ? 'Toast message' : message,
                position: position,
                duration: const Duration(days: 1),
                onDismiss: () {},
              ),
            ),
          );
        },
      ),
    ],
  );
}

WidgetbookComponent buildTooltipStories() {
  return WidgetbookComponent(
    name: 'ACUITooltip',
    useCases: [
      WidgetbookUseCase(
        name: 'Playground',
        builder: (context) {
          final message = context.knobs.string(
            label: 'Message',
            initialValue: 'This is a hint from the island guide.',
          );
          final placement = context.knobs.object.dropdown<ACUITooltipPlacement>(
            label: 'Placement',
            options: ACUITooltipPlacement.values,
            initialOption: ACUITooltipPlacement.top,
          );
          final bordered = context.knobs.boolean(
            label: 'Bordered',
            initialValue: true,
          );
          final island = context.knobs.boolean(
            label: 'Island shape',
            initialValue: false,
          );
          return StoryCanvas(
            child: SizedBox(
              height: 280,
              child: Center(
                child: ACUITooltip(
                  message: message.isEmpty ? 'Tooltip' : message,
                  placement: placement,
                  bordered: bordered,
                  island: island,
                  child: ACUIButton(
                    onPressed: () {},
                    child: const Text('Hover or tap me'),
                  ),
                ),
              ),
            ),
          );
        },
      ),
    ],
  );
}
