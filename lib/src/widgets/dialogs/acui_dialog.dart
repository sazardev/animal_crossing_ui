import 'package:flutter/widgets.dart';
import '../../core/acui_app.dart';
import '../../utils/acui_animations.dart';
import '../../utils/acui_border_radius.dart';

/// Shows a dialog with Animal Crossing style.
/// Does not use Material or Cupertino dependencies.
Future<T?> showACUIDialog<T>({
  required BuildContext context,
  required WidgetBuilder builder,
  bool barrierDismissible = true,
  Color? barrierColor,
}) {
  return Navigator.of(context).push<T>(
    _ACUIDialogRoute<T>(
      builder: builder,
      barrierDismissible: barrierDismissible,
      barrierColor: barrierColor,
    ),
  );
}

class _ACUIDialogRoute<T> extends PopupRoute<T> {
  _ACUIDialogRoute({
    required this.builder,
    required this.barrierDismissible,
    Color? barrierColor,
  }) : _barrierColor = barrierColor;

  final WidgetBuilder builder;
  final Color? _barrierColor;

  @override
  final bool barrierDismissible;

  @override
  String? get barrierLabel => 'Dismiss';

  @override
  Color? get barrierColor => _barrierColor ?? const Color(0x80000000);

  @override
  Duration get transitionDuration => ACUIAnimations.normal;

  @override
  Widget buildPage(
    BuildContext context,
    Animation<double> animation,
    Animation<double> secondaryAnimation,
  ) {
    return builder(context);
  }

  @override
  Widget buildTransitions(
    BuildContext context,
    Animation<double> animation,
    Animation<double> secondaryAnimation,
    Widget child,
  ) {
    return FadeTransition(
      opacity: CurvedAnimation(parent: animation, curve: Curves.easeOut),
      child: ScaleTransition(
        scale: CurvedAnimation(
          parent: animation,
          curve: ACUIAnimations.bounceIn,
        ),
        child: child,
      ),
    );
  }
}

/// A dialog widget with Animal Crossing style.
class ACUIDialog extends StatelessWidget {
  const ACUIDialog({
    this.title,
    this.content,
    this.actions = const [],
    this.padding = const EdgeInsets.all(24.0),
    this.backgroundColor,
    super.key,
  });

  final Widget? title;
  final Widget? content;
  final List<Widget> actions;
  final EdgeInsets padding;
  final Color? backgroundColor;

  @override
  Widget build(BuildContext context) {
    final theme = ACUITheme.of(context);
    final effectiveBackgroundColor = backgroundColor ?? theme.surfaceColor;

    return Center(
      child: Container(
        margin: const EdgeInsets.all(24.0),
        padding: padding,
        decoration: BoxDecoration(
          color: effectiveBackgroundColor,
          borderRadius: BorderRadius.circular(ACUIBorderRadius.xl),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            if (title != null) ...[title!, const SizedBox(height: 16)],
            if (content != null) ...[content!, const SizedBox(height: 24)],
            if (actions.isNotEmpty)
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  for (int i = 0; i < actions.length; i++) ...[
                    if (i > 0) const SizedBox(width: 8),
                    actions[i],
                  ],
                ],
              ),
          ],
        ),
      ),
    );
  }
}
