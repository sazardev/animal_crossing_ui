import 'package:animal_crossing_ui/animal_crossing_ui.dart';
import 'package:flutter/widgets.dart';
import 'package:widgetbook/widgetbook.dart';

import '../../storybook_canvas.dart';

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
          final durationSeconds = context.knobs.int.slider(
            label: 'Duration (s)',
            initialValue: 3,
            min: 1,
            max: 8,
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
                      duration: Duration(seconds: durationSeconds),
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
                StoryCaption(
                  'Inserted into the preview overlay for $durationSeconds s · '
                  'action: ${withAction ? 'Undo' : 'none'}',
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
          final durationSeconds = context.knobs.int.slider(
            label: 'Duration (s)',
            initialValue: 3,
            min: 1,
            max: 6,
          );
          return StoryCanvas(
            child: _ToastPlayground(
              type: type,
              title: title,
              message: message,
              position: position,
              duration: Duration(seconds: durationSeconds),
            ),
          );
        },
      ),
      WidgetbookUseCase(
        name: 'States',
        builder: (context) {
          return StoryCanvas(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 440),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                mainAxisSize: MainAxisSize.min,
                children: [
                  for (final type in ACUIToastType.values) ...[
                    ACUIToast(
                      type: type,
                      title: type.name,
                      message: 'Representative $type notification message.',
                      duration: const Duration(days: 1),
                    ),
                    const SizedBox(height: 12),
                  ],
                  const StoryCaption(
                    'Timed toasts fade and slide according to placement; '
                    'tap a live toast to dismiss it early.',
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

class _ToastPlayground extends StatefulWidget {
  const _ToastPlayground({
    required this.type,
    required this.title,
    required this.message,
    required this.position,
    required this.duration,
  });

  final ACUIToastType type;
  final String title;
  final String message;
  final ACUIToastPosition position;
  final Duration duration;

  @override
  State<_ToastPlayground> createState() => _ToastPlaygroundState();
}

class _ToastPlaygroundState extends State<_ToastPlayground> {
  int _shown = 0;

  @override
  void dispose() {
    ACUIToastController.instance.clearAll();
    super.dispose();
  }

  void _showToast() {
    final controller = ACUIToastController.instance;
    controller.init(context);
    final title = widget.title.isEmpty ? null : widget.title;
    final message = widget.message.isEmpty ? 'Toast message' : widget.message;
    switch (widget.type) {
      case ACUIToastType.success:
        controller.showSuccess(
          message,
          title: title,
          duration: widget.duration,
          position: widget.position,
        );
      case ACUIToastType.error:
        controller.showError(
          message,
          title: title,
          duration: widget.duration,
          position: widget.position,
        );
      case ACUIToastType.warning:
        controller.showWarning(
          message,
          title: title,
          duration: widget.duration,
          position: widget.position,
        );
      case ACUIToastType.info:
        controller.showInfo(
          message,
          title: title,
          duration: widget.duration,
          position: widget.position,
        );
    }
    setState(() => _shown++);
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 420),
          child: ACUIToast(
            type: widget.type,
            title: widget.title.isEmpty ? null : widget.title,
            message: widget.message.isEmpty ? 'Toast message' : widget.message,
            position: widget.position,
            duration: const Duration(days: 1),
          ),
        ),
        const SizedBox(height: 16),
        Wrap(
          spacing: 12,
          runSpacing: 12,
          alignment: WrapAlignment.center,
          children: [
            ACUIButton(
              onPressed: _showToast,
              child: const Text('Show timed toast'),
            ),
            ACUIButton(
              variant: ACUIButtonVariant.secondary,
              onPressed: () => ACUIToastController.instance.clearAll(),
              child: const Text('Clear toasts'),
            ),
          ],
        ),
        const SizedBox(height: 16),
        StoryCaption(
          '${widget.type.name} · ${widget.position.name} · '
          '${widget.duration.inSeconds}s · shown $_shown time(s)',
        ),
      ],
    );
  }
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
          final waitMs = context.knobs.double.slider(
            label: 'Hover delay (ms)',
            initialValue: 500,
            min: 0,
            max: 1000,
            divisions: 10,
            precision: 0,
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
                  waitDuration: Duration(milliseconds: waitMs.round()),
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
      WidgetbookUseCase(
        name: 'Gallery',
        builder: (context) {
          return StoryCanvas(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Wrap(
                  spacing: 20,
                  runSpacing: 20,
                  alignment: WrapAlignment.center,
                  children: [
                    for (final placement in ACUITooltipPlacement.values)
                      ACUITooltip(
                        message: 'Placed on ${placement.name}',
                        placement: placement,
                        child: ACUIButton(
                          size: ACUIButtonSize.small,
                          onPressed: () {},
                          child: Text(placement.name),
                        ),
                      ),
                  ],
                ),
                const SizedBox(height: 24),
                ACUITooltip(
                  message: 'Organic island tooltip with a longer hint message.',
                  island: true,
                  bordered: true,
                  child: ACUIButton(
                    variant: ACUIButtonVariant.secondary,
                    onPressed: () {},
                    child: const Text('Island variant'),
                  ),
                ),
                const SizedBox(height: 24),
                const StoryCaption(
                  'Hover or tap a button to reveal its tooltip overlay.',
                ),
              ],
            ),
          );
        },
      ),
    ],
  );
}
