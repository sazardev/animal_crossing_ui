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
              child: _BannerPlayground(
                type: type,
                title: title,
                message: message,
                dismissible: dismissible,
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
              constraints: const BoxConstraints(maxWidth: 520),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                mainAxisSize: MainAxisSize.min,
                children: [
                  for (final type in ACUIBannerType.values) ...[
                    ACUIBanner(
                      type: type,
                      title: switch (type) {
                        ACUIBannerType.info => 'Island announcement',
                        ACUIBannerType.warning => 'Turnip prices',
                        ACUIBannerType.success => 'Donation complete',
                        ACUIBannerType.error => 'Island full',
                      },
                      message: switch (type) {
                        ACUIBannerType.info =>
                          'New villagers arrived on the island.',
                        ACUIBannerType.warning =>
                          'Turnip prices change at noon.',
                        ACUIBannerType.success =>
                          'Your fossil was donated to Blathers.',
                        ACUIBannerType.error =>
                          'There is no room for another house.',
                      },
                    ),
                    if (type != ACUIBannerType.values.last)
                      const SizedBox(height: 12),
                  ],
                ],
              ),
            ),
          );
        },
      ),
    ],
  );
}

class _BannerPlayground extends StatefulWidget {
  const _BannerPlayground({
    required this.type,
    required this.title,
    required this.message,
    required this.dismissible,
  });

  final ACUIBannerType type;
  final String title;
  final String message;
  final bool dismissible;

  @override
  State<_BannerPlayground> createState() => _BannerPlaygroundState();
}

class _BannerPlaygroundState extends State<_BannerPlayground> {
  bool _dismissed = false;
  int _dismissCount = 0;

  @override
  Widget build(BuildContext context) {
    if (_dismissed) {
      return Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const ACUICard(child: Text('Banner dismissed by the user.')),
          const SizedBox(height: 12),
          ACUIButton(
            size: ACUIButtonSize.small,
            onPressed: () => setState(() => _dismissed = false),
            child: const Text('Show banner again'),
          ),
          const SizedBox(height: 12),
          StoryCaption('Dismissals: $_dismissCount'),
        ],
      );
    }
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        ACUIBanner(
          type: widget.type,
          title: widget.title.isEmpty ? null : widget.title,
          message: widget.message.isEmpty ? 'Banner message' : widget.message,
          onDismiss: widget.dismissible
              ? () => setState(() {
                  _dismissed = true;
                  _dismissCount++;
                })
              : null,
        ),
        const SizedBox(height: 12),
        StoryCaption(
          widget.dismissible
              ? 'Tap the close button to dismiss · $_dismissCount dismissed'
              : 'Dismissible is off · no close button rendered',
        ),
      ],
    );
  }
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
      WidgetbookUseCase(
        name: 'Modal',
        builder: (context) {
          return const StoryCanvas(child: _AlertModalLauncher());
        },
      ),
    ],
  );
}

class _AlertModalLauncher extends StatefulWidget {
  const _AlertModalLauncher();

  @override
  State<_AlertModalLauncher> createState() => _AlertModalLauncherState();
}

class _AlertModalLauncherState extends State<_AlertModalLauncher> {
  String _result = 'No interaction yet.';

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        ACUIButton(
          onPressed: () async {
            final result = await showACUIAlert(
              context: context,
              title: 'Move your house?',
              message: 'Tom Nook will charge 30,000 Bells for the move.',
              confirmText: 'Move',
              cancelText: 'Cancel',
            );
            if (!mounted) return;
            setState(() {
              _result = result == null
                  ? 'dismissed'
                  : result
                  ? 'confirmed'
                  : 'cancelled';
            });
          },
          child: const Text('Show alert'),
        ),
        const SizedBox(height: 16),
        StoryCaption('Result: $_result'),
      ],
    );
  }
}

WidgetbookComponent buildDialogStories() {
  return WidgetbookComponent(
    name: 'ACUIDialog',
    useCases: [
      WidgetbookUseCase(
        name: 'Playground',
        builder: (context) {
          final variant = context.knobs.object.dropdown<ACUIDialogVariant>(
            label: 'Variant',
            options: ACUIDialogVariant.values,
            initialOption: ACUIDialogVariant.game,
          );
          final title = context.knobs.string(
            label: 'Title',
            initialValue: 'Island invitation',
          );
          final content = context.knobs.string(
            label: 'Content',
            initialValue:
                'Would you like to visit the island for a cup of tea?',
          );
          final showCloseButton = context.knobs.boolean(
            label: 'Show close button',
            initialValue: true,
          );
          final showActions = context.knobs.boolean(
            label: 'Show actions',
            initialValue: true,
          );
          return StoryCanvas(
            child: _DialogPlayground(
              variant: variant,
              title: title,
              content: content,
              showCloseButton: showCloseButton,
              showActions: showActions,
            ),
          );
        },
      ),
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
                StorySection(
                  label: 'NO TITLE · NO ACTIONS · NO CLOSE',
                  child: ACUIDialog(
                    variant: ACUIDialogVariant.rounded,
                    showCloseButton: false,
                    content: const Text(
                      'A minimal dialog body without header or footer.',
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
      WidgetbookUseCase(
        name: 'Modal',
        builder: (context) {
          return const StoryCanvas(child: _DialogModalLauncher());
        },
      ),
    ],
  );
}

class _DialogPlayground extends StatefulWidget {
  const _DialogPlayground({
    required this.variant,
    required this.title,
    required this.content,
    required this.showCloseButton,
    required this.showActions,
  });

  final ACUIDialogVariant variant;
  final String title;
  final String content;
  final bool showCloseButton;
  final bool showActions;

  @override
  State<_DialogPlayground> createState() => _DialogPlaygroundState();
}

class _DialogPlaygroundState extends State<_DialogPlayground> {
  int _closeTaps = 0;
  int _actionTaps = 0;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        ACUIDialog(
          variant: widget.variant,
          title: widget.title.isEmpty ? null : Text(widget.title),
          content: widget.content.isEmpty ? null : Text(widget.content),
          showCloseButton: widget.showCloseButton,
          onClose: () => setState(() => _closeTaps++),
          actions: widget.showActions
              ? [
                  ACUIModalButton(
                    label: 'Decline',
                    onPressed: () => setState(() => _actionTaps++),
                  ),
                  ACUIModalButton(
                    label: 'Visit',
                    primary: true,
                    onPressed: () => setState(() => _actionTaps++),
                  ),
                ]
              : const [],
        ),
        const SizedBox(height: 12),
        StoryCaption('Close taps: $_closeTaps · action taps: $_actionTaps'),
      ],
    );
  }
}

class _DialogModalLauncher extends StatefulWidget {
  const _DialogModalLauncher();

  @override
  State<_DialogModalLauncher> createState() => _DialogModalLauncherState();
}

class _DialogModalLauncherState extends State<_DialogModalLauncher> {
  String _result = 'No interaction yet.';

  Future<void> _open(BuildContext context) async {
    final result = await showACUIDialog<String>(
      context: context,
      builder: (dialogContext) {
        return ACUIDialog(
          title: const Text('Island invitation'),
          content: const Text(
            'Would you like to visit the island for a cup of tea?',
          ),
          variant: ACUIDialogVariant.game,
          onClose: () => Navigator.of(dialogContext).pop('closed'),
          actions: [
            ACUIModalButton(
              label: 'Decline',
              onPressed: () => Navigator.of(dialogContext).pop('declined'),
            ),
            ACUIModalButton(
              label: 'Visit',
              primary: true,
              onPressed: () => Navigator.of(dialogContext).pop('visited'),
            ),
          ],
        );
      },
    );
    if (!mounted) return;
    setState(() => _result = result ?? 'dismissed');
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        ACUIButton(
          onPressed: () => _open(context),
          child: const Text('Open dialog'),
        ),
        const SizedBox(height: 16),
        StoryCaption('Result: $_result'),
      ],
    );
  }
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
              child: _DialogBoxPlayground(
                character: character,
                message: message,
                speed: speed,
                showCursor: showCursor,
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
              constraints: const BoxConstraints(maxWidth: 520),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                mainAxisSize: MainAxisSize.min,
                children: const [
                  StorySection(
                    label: 'WITH CHARACTER & CURSOR',
                    child: ACUIDialogBox(
                      character: 'Isabelle',
                      message: 'Welcome to the island!',
                      textSpeed: TextSpeed.fast,
                      showCursor: true,
                      onTap: _noopDialogTap,
                    ),
                  ),
                  StorySection(
                    label: 'NO CHARACTER · NO CURSOR',
                    child: ACUIDialogBox(
                      message: 'The museum is closed for renovations.',
                      textSpeed: TextSpeed.slow,
                      showCursor: false,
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

void _noopDialogTap() {}

class _DialogBoxPlayground extends StatefulWidget {
  const _DialogBoxPlayground({
    required this.character,
    required this.message,
    required this.speed,
    required this.showCursor,
  });

  final String character;
  final String message;
  final TextSpeed speed;
  final bool showCursor;

  @override
  State<_DialogBoxPlayground> createState() => _DialogBoxPlaygroundState();
}

class _DialogBoxPlaygroundState extends State<_DialogBoxPlayground> {
  bool _complete = false;
  int _continues = 0;

  @override
  void didUpdateWidget(covariant _DialogBoxPlayground oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.message != widget.message ||
        oldWidget.speed != widget.speed) {
      _complete = false;
      _continues = 0;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      children: [
        ACUIDialogBox(
          character: widget.character.isEmpty ? null : widget.character,
          message: widget.message.isEmpty ? 'Hello there!' : widget.message,
          textSpeed: widget.speed,
          showCursor: widget.showCursor,
          onComplete: () => setState(() => _complete = true),
          onTap: () => setState(() => _continues++),
        ),
        const SizedBox(height: 16),
        StoryCaption(
          _complete
              ? 'Typing complete · taps after completion: $_continues. '
                    'Tap once to finish typing, then tap to continue.'
              : 'Typing… tap to finish instantly. '
                    'Tap again to continue.',
        ),
      ],
    );
  }
}
