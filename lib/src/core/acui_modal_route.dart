import 'package:flutter/widgets.dart';

import '../feedback/acui_sound.dart';
import '../feedback/acui_sound_scope.dart';
import '../theme/acui_colors.dart';
import '../theme/acui_motion.dart';

/// Shared popup route with the reference modal motion: backdrop fade plus a
/// `0.92 → 1` zoom-in over 250ms with the standard easing curve.
class ACUIModalRoute<T> extends PopupRoute<T> {
  ACUIModalRoute({
    required this.builder,
    this.barrierDismissible = true,
    Color? barrierColor,
    String barrierLabel = 'Dismiss',
    this.transitionDuration = ACUIAnimations.normal,
    this.initialScale = 0.92,
    this.slideOffset = Offset.zero,
  }) : _barrierColor = barrierColor,
       _barrierLabel = barrierLabel;

  final WidgetBuilder builder;
  final String _barrierLabel;
  final double initialScale;
  final Offset slideOffset;
  final Color? _barrierColor;

  @override
  final bool barrierDismissible;

  @override
  final Duration transitionDuration;

  @override
  @override
  String? get barrierLabel => _barrierLabel;

  @override
  Color? get barrierColor => _barrierColor ?? ACUIColors.mask;

  @override
  Widget buildPage(
    BuildContext context,
    Animation<double> animation,
    Animation<double> secondaryAnimation,
  ) {
    return Semantics(
      scopesRoute: true,
      explicitChildNodes: true,
      child: builder(context),
    );
  }

  @override
  Widget buildTransitions(
    BuildContext context,
    Animation<double> animation,
    Animation<double> secondaryAnimation,
    Widget child,
  ) {
    final curved = CurvedAnimation(
      parent: animation,
      curve: ACUIAnimations.standard,
    );
    Widget result = FadeTransition(
      opacity: curved,
      child: ScaleTransition(
        scale: Tween<double>(begin: initialScale, end: 1).animate(curved),
        child: child,
      ),
    );
    if (slideOffset != Offset.zero) {
      result = SlideTransition(
        position: Tween<Offset>(
          begin: slideOffset,
          end: Offset.zero,
        ).animate(curved),
        child: result,
      );
    }
    return result;
  }
}

/// Convenience helper to push an [ACUIModalRoute].
Future<T?> showACUIModal<T>({
  required BuildContext context,
  required WidgetBuilder builder,
  bool barrierDismissible = true,
  Color? barrierColor,
  String barrierLabel = 'Dismiss',
  Duration transitionDuration = ACUIAnimations.normal,
}) {
  ACUISounds.play(context, ACUISound.open);
  return Navigator.of(context).push<T>(
    ACUIModalRoute<T>(
      builder: builder,
      barrierDismissible: barrierDismissible,
      barrierColor: barrierColor,
      barrierLabel: barrierLabel,
      transitionDuration: transitionDuration,
    ),
  );
}
