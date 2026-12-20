import 'package:flutter/widgets.dart';

import '../../feedback/acui_sound.dart';
import '../../feedback/acui_sound_scope.dart';
import 'acui_menu.dart';

/// Shows a floating context menu at [position] and resolves with the selected
/// item value (or `null` when dismissed).
Future<T?> showACUIMenu<T>({
  required BuildContext context,
  required List<ACUIMenuItem<T>> items,
  required Offset position,
}) {
  ACUISounds.play(context, ACUISound.open);
  return Navigator.of(
    context,
  ).push<T>(_ACUIMenuRoute<T>(items: items, position: position));
}

class _ACUIMenuRoute<T> extends PopupRoute<T> {
  _ACUIMenuRoute({required this.items, required this.position});

  final List<ACUIMenuItem<T>> items;
  final Offset position;

  @override
  Color? get barrierColor => null;

  @override
  bool get barrierDismissible => true;

  @override
  String? get barrierLabel => 'Dismiss';

  @override
  Duration get transitionDuration => const Duration(milliseconds: 200);

  @override
  Widget buildPage(
    BuildContext context,
    Animation<double> animation,
    Animation<double> secondaryAnimation,
  ) {
    return ACUIMenu<T>(items: items, position: position);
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
      curve: const Cubic(0.4, 0, 0.2, 1),
    );
    return FadeTransition(
      opacity: curved,
      child: ScaleTransition(
        scale: Tween<double>(begin: 0.92, end: 1.0).animate(curved),
        child: child,
      ),
    );
  }
}
