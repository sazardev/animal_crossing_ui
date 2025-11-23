import 'package:flutter/widgets.dart';
import '../../core/acui_app.dart';
import '../../theme/acui_spacing.dart';
import '../../theme/acui_text_styles.dart';
import '../../utils/acui_border_radius.dart';

/// Shows a menu with Animal Crossing style.
/// Does not use Material or Cupertino dependencies.
Future<T?> showACUIMenu<T>({
  required BuildContext context,
  required List<ACUIMenuItem<T>> items,
  required Offset position,
}) {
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
    return FadeTransition(
      opacity: animation,
      child: ScaleTransition(
        scale: Tween<double>(
          begin: 0.8,
          end: 1.0,
        ).animate(CurvedAnimation(parent: animation, curve: Curves.easeOut)),
        child: child,
      ),
    );
  }
}

/// A menu widget with Animal Crossing style.
class ACUIMenu<T> extends StatelessWidget {
  const ACUIMenu({required this.items, required this.position, super.key});

  final List<ACUIMenuItem<T>> items;
  final Offset position;

  @override
  Widget build(BuildContext context) {
    final theme = ACUITheme.of(context);

    return Stack(
      children: [
        // Barrier
        Positioned.fill(
          child: GestureDetector(
            onTap: () => Navigator.of(context).pop(),
            child: Container(color: const Color(0x00000000)),
          ),
        ),
        // Menu
        Positioned(
          left: position.dx,
          top: position.dy,
          child: Container(
            constraints: const BoxConstraints(minWidth: 200, maxWidth: 300),
            decoration: BoxDecoration(
              color: theme.surfaceColor,
              borderRadius: BorderRadius.circular(ACUIBorderRadius.md),
            ),
            child: IntrinsicWidth(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: items.map((item) {
                  return GestureDetector(
                    onTap: () {
                      Navigator.of(context).pop(item.value);
                      item.onTap?.call();
                    },
                    child: Container(
                      padding: const EdgeInsets.all(ACUISpacing.md),
                      child: Row(
                        children: [
                          if (item.leading != null) ...[
                            item.leading!,
                            const SizedBox(width: ACUISpacing.sm),
                          ],
                          Expanded(
                            child: Text(
                              item.label,
                              style: ACUITextStyles.bodyMedium.copyWith(
                                color: theme.textColor,
                              ),
                            ),
                          ),
                          if (item.trailing != null) ...[
                            const SizedBox(width: ACUISpacing.sm),
                            item.trailing!,
                          ],
                        ],
                      ),
                    ),
                  );
                }).toList(),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

/// A menu item for ACUIMenu.
class ACUIMenuItem<T> {
  const ACUIMenuItem({
    required this.label,
    required this.value,
    this.onTap,
    this.leading,
    this.trailing,
  });

  final String label;
  final T value;
  final VoidCallback? onTap;
  final Widget? leading;
  final Widget? trailing;
}
