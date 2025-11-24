import 'package:flutter/widgets.dart';
import '../../core/acui_app.dart';
import '../../theme/acui_spacing.dart';
import '../../theme/acui_text_styles.dart';
import '../../utils/acui_border_radius.dart';

/// Confirmation dialogs for important decisions, like selling turnips.
///
/// ## What it does
///
/// Shows centered alert dialog with title, message, and 1-2 buttons. Returns
/// true for confirm, false for cancel, null if dismissed. Uses Navigator route
/// with fade+scale animation. Dark barrier (50% opacity), non-dismissible by
/// tapping outside. Async result makes it perfect for yes/no confirmations.
///
/// ## Contract
///
/// **showACUIAlert()** function:
/// - **context**: BuildContext (required)
/// - **title**: Alert title text (required)
/// - **message**: Alert body message (required)
/// - **confirmText**: Confirm button label (defaults to "OK")
/// - **cancelText**: Cancel button label (optional, shows 2 buttons if provided)
/// - **confirmColor**: Confirm button color (defaults to theme primaryColor)
/// - **cancelColor**: Cancel button color (defaults to theme textSecondaryColor)
/// - **Returns**: `Future<bool?>` - true for confirm, false for cancel, null if dismissed
///
/// Visual specs:
/// - Width: 300px fixed
/// - Border radius: ACUIBorderRadius.xl
/// - Padding: ACUISpacing.lg all sides
/// - Animation: 250ms fade + scale with easeOutBack curve
/// - Barrier: 50% black, non-dismissible
/// - Title: titleLarge style, center aligned
/// - Message: bodyMedium style, secondary color, center aligned
/// - Buttons: Expanded, rounded (md), confirm uses primary color, cancel has 20% opacity background
///
/// Implementation:
/// - Uses PopupRoute with custom transitions
/// - ScaleTransition with easeOutBack curve (bouncy)
/// - Center-aligned with fixed width
/// - Buttons pop Navigator with true/false
///
/// ## Quick start
///
/// ```dart
/// // Simple OK alert
/// await showACUIAlert(
///   context: context,
///   title: 'Success',
///   message: 'Item added to inventory!',
/// );
///
/// // Yes/No confirmation
/// final confirmed = await showACUIAlert(
///   context: context,
///   title: 'Delete Item',
///   message: 'Are you sure you want to delete this item?',
///   confirmText: 'Delete',
///   cancelText: 'Cancel',
/// );
///
/// if (confirmed == true) {
///   deleteItem();
/// }
///
/// // Custom colors
/// final result = await showACUIAlert(
///   context: context,
///   title: 'Warning',
///   message: 'This action cannot be undone.',
///   confirmText: 'Continue',
///   cancelText: 'Go Back',
///   confirmColor: Colors.red,
/// );
/// ```
///
/// ## Developer tips
///
/// **Async/await pattern**: Always await the result to handle user choice:
/// ```dart
/// final confirmed = await showACUIAlert(...);
/// if (confirmed == true) {
///   // User confirmed
/// } else if (confirmed == false) {
///   // User cancelled
/// } else {
///   // Alert was dismissed (shouldn't happen with barrierDismissible=false)
/// }
/// ```
///
/// **Single button (OK only)**: Don't provide cancelText:
/// ```dart
/// await showACUIAlert(
///   context: context,
///   title: 'Info',
///   message: 'Settings saved successfully',
///   confirmText: 'Got it',
/// );
/// // Only one button shown, no cancel option
/// ```
///
/// **Two buttons (confirm/cancel)**: Provide cancelText:
/// ```dart
/// final result = await showACUIAlert(
///   context: context,
///   title: 'Confirm',
///   message: 'Proceed with purchase?',
///   confirmText: 'Yes',
///   cancelText: 'No',
/// );
/// ```
///
/// **Non-dismissible**: Currently barrierDismissible is false - user must tap
/// a button. This prevents accidental dismissal of important decisions. If you
/// need dismissible alerts, copy ACUIAlert and set barrierDismissible: true.
///
/// **Button colors**: Confirm button uses solid color, cancel uses 20% opacity:
/// ```dart
/// showACUIAlert(
///   context: context,
///   title: 'Danger Zone',
///   message: 'Delete all data?',
///   confirmText: 'Delete All',
///   cancelText: 'Keep',
///   confirmColor: Colors.red,      // Bold red for danger
///   cancelColor: Colors.green,     // Green at 20% for safety
/// );
/// ```
///
/// **Long messages**: Message uses bodyMedium and wraps automatically. For very
/// long text, consider splitting into multiple paragraphs or using ACUIDialog
/// instead for scrollable content.
///
/// **Context validity**: Ensure context is still mounted when awaiting:
/// ```dart
/// final result = await showACUIAlert(...);
/// if (!mounted) return;  // In StatefulWidget
/// // Now safe to use result
/// ```
///
/// ## Common patterns
///
/// **Delete confirmation**:
/// ```dart
/// Future<void> confirmDelete(BuildContext context, String itemName) async {
///   final confirmed = await showACUIAlert(
///     context: context,
///     title: 'Delete $itemName?',
///     message: 'This item will be permanently removed from your inventory.',
///     confirmText: 'Delete',
///     cancelText: 'Cancel',
///     confirmColor: Colors.red,
///   );
///
///   if (confirmed == true) {
///     await deleteItem(itemName);
///     if (context.mounted) {
///       showACUISnackbar(
///         context: context,
///         message: '$itemName deleted',
///       );
///     }
///   }
/// }
/// ```
///
/// **Unsaved changes warning**:
/// ```dart
/// Future<bool> confirmExit(BuildContext context) async {
///   if (!hasUnsavedChanges) return true;
///
///   final result = await showACUIAlert(
///     context: context,
///     title: 'Unsaved Changes',
///     message: 'You have unsaved changes. Are you sure you want to leave?',
///     confirmText: 'Discard',
///     cancelText: 'Keep Editing',
///     confirmColor: Colors.orange,
///   );
///
///   return result == true;
/// }
///
/// // In WillPopScope or beforePop
/// onWillPop: () async {
///   return await confirmExit(context);
/// }
/// ```
///
/// **Success notification**:
/// ```dart
/// void showSuccess(BuildContext context) {
///   showACUIAlert(
///     context: context,
///     title: 'Success!',
///     message: 'Your changes have been saved successfully.',
///     confirmText: 'OK',
///   );
/// }
/// ```
///
/// **Error with retry**:
/// ```dart
/// Future<void> handleError(BuildContext context, VoidCallback retry) async {
///   final shouldRetry = await showACUIAlert(
///     context: context,
///     title: 'Connection Failed',
///     message: 'Unable to connect to server. Would you like to retry?',
///     confirmText: 'Retry',
///     cancelText: 'Cancel',
///   );
///
///   if (shouldRetry == true) {
///     retry();
///   }
/// }
/// ```
///
/// **Purchase confirmation**:
/// ```dart
/// Future<void> confirmPurchase(
///   BuildContext context,
///   Item item,
///   int price,
/// ) async {
///   final confirmed = await showACUIAlert(
///     context: context,
///     title: 'Purchase ${item.name}?',
///     message: 'This will cost $price Bells.',
///     confirmText: 'Buy',
///     cancelText: 'Cancel',
///   );
///
///   if (confirmed == true) {
///     await purchaseItem(item);
///     if (context.mounted) {
///       showACUISnackbar(
///         context: context,
///         message: '${item.name} purchased!',
///       );
///     }
///   }
/// }
/// ```
///
/// ## Composition
///
/// Works great with:
/// - **showACUISnackbar**: Show result notification after confirm
/// - **Navigator**: Use in navigation guards (WillPopScope)
/// - **ACUIButton**: Trigger alerts from button presses
///
/// Common flow:
/// 1. User taps dangerous action
/// 2. Show alert for confirmation
/// 3. If confirmed, perform action
/// 4. Show snackbar with result
///
/// ## Platform notes
///
/// - Uses PopupRoute (requires Navigator ancestor)
/// - Fixed 300px width, centered
/// - Dark barrier (50% black), non-dismissible
/// - FadeTransition + ScaleTransition (250ms, easeOutBack)
/// - No Material or Cupertino dependencies
/// - Works identically on all platforms
/// - Buttons use GestureDetector (no platform-specific styling)
/// - Returns `Future<bool?>` for async handling
///
/// See also: [ACUIDialog], [showACUISnackbar], [ACUIButton]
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
                          color: effectiveCancelColor.withValues(alpha: 0.2),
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
