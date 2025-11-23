import 'package:flutter/widgets.dart';
import '../../core/acui_app.dart';
import '../../theme/acui_spacing.dart';
import '../../theme/acui_text_styles.dart';
import '../../utils/acui_border_radius.dart';

/// Shows an alert dialog with Animal Crossing style.
/// Does not use Material or Cupertino dependencies.
Future<bool?> showACUIAlert({
  required BuildContext context,
  required String title,
  required String message,
  String confirmText = 'OK',
  String? cancelText,
  Color? confirmColor,
  Color? cancelColor,
}) {
  return Navigator.of(context).push<bool>(
    _ACUIAlertRoute(
      title: title,
      message: message,
      confirmText: confirmText,
      cancelText: cancelText,
      confirmColor: confirmColor,
      cancelColor: cancelColor,
    ),
  );
}

class _ACUIAlertRoute extends PopupRoute<bool> {
  _ACUIAlertRoute({
    required this.title,
    required this.message,
    required this.confirmText,
    this.cancelText,
    this.confirmColor,
    this.cancelColor,
  });

  final String title;
  final String message;
  final String confirmText;
  final String? cancelText;
  final Color? confirmColor;
  final Color? cancelColor;

  @override
  Color? get barrierColor => const Color(0x80000000);

  @override
  bool get barrierDismissible => false;

  @override
  String? get barrierLabel => 'Alert';

  @override
  Duration get transitionDuration => const Duration(milliseconds: 250);

  @override
  Widget buildPage(
    BuildContext context,
    Animation<double> animation,
    Animation<double> secondaryAnimation,
  ) {
    return ACUIAlert(
      title: title,
      message: message,
      confirmText: confirmText,
      cancelText: cancelText,
      confirmColor: confirmColor,
      cancelColor: cancelColor,
    );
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
        scale: CurvedAnimation(parent: animation, curve: Curves.easeOutBack),
        child: child,
      ),
    );
  }
}

/// An alert dialog widget with Animal Crossing style.
class ACUIAlert extends StatelessWidget {
  const ACUIAlert({
    required this.title,
    required this.message,
    this.confirmText = 'OK',
    this.cancelText,
    this.confirmColor,
    this.cancelColor,
    super.key,
  });

  final String title;
  final String message;
  final String confirmText;
  final String? cancelText;
  final Color? confirmColor;
  final Color? cancelColor;

  @override
  Widget build(BuildContext context) {
    final theme = ACUITheme.of(context);
    final effectiveConfirmColor = confirmColor ?? theme.primaryColor;
    final effectiveCancelColor = cancelColor ?? theme.textSecondaryColor;

    return Center(
      child: Container(
        width: 300,
        margin: const EdgeInsets.all(ACUISpacing.lg),
        padding: const EdgeInsets.all(ACUISpacing.lg),
        decoration: BoxDecoration(
          color: theme.surfaceColor,
          borderRadius: BorderRadius.circular(ACUIBorderRadius.xl),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Title
            Text(
              title,
              style: ACUITextStyles.titleLarge.copyWith(color: theme.textColor),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: ACUISpacing.md),

            // Message
            Text(
              message,
              style: ACUITextStyles.bodyMedium.copyWith(
                color: theme.textSecondaryColor,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: ACUISpacing.lg),

            // Buttons
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                if (cancelText != null) ...[
                  Expanded(
                    child: GestureDetector(
                      onTap: () => Navigator.of(context).pop(false),
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          vertical: ACUISpacing.sm,
                        ),
                        decoration: BoxDecoration(
                          color: effectiveCancelColor.withOpacity(0.2),
                          borderRadius: BorderRadius.circular(
                            ACUIBorderRadius.md,
                          ),
                        ),
                        child: Center(
                          child: Text(
                            cancelText!,
                            style: ACUITextStyles.bodyMedium.copyWith(
                              color: theme.textColor,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: ACUISpacing.sm),
                ],
                Expanded(
                  child: GestureDetector(
                    onTap: () => Navigator.of(context).pop(true),
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        vertical: ACUISpacing.sm,
                      ),
                      decoration: BoxDecoration(
                        color: effectiveConfirmColor,
                        borderRadius: BorderRadius.circular(
                          ACUIBorderRadius.md,
                        ),
                      ),
                      child: Center(
                        child: Text(
                          confirmText,
                          style: ACUITextStyles.bodyMedium.copyWith(
                            color: theme.surfaceColor,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
