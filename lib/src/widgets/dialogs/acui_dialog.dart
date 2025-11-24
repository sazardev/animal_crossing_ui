import 'package:flutter/widgets.dart';
import '../../core/acui_app.dart';
import '../../utils/acui_animations.dart';
import '../../utils/acui_border_radius.dart';

/// Shows a modal dialog that pops up like Tom Nook asking for help.
///
/// Use this function to display an ACUIDialog or any custom widget in a modal
/// overlay with fade and bounce-in animations. The barrier can be tapped to
/// dismiss if you allow it.
///
/// ## What it does
///
/// Pushes a modal route that displays your dialog widget with smooth animations.
/// User can tap outside (barrier) to dismiss if `barrierDismissible` is true.
/// Returns the value passed to Navigator.pop() when the dialog is closed.
///
/// ## Contract
///
/// **Required:**
/// - `context`: BuildContext for navigation
/// - `builder`: Function that returns the dialog widget
///
/// **Optional:**
/// - `barrierDismissible`: Allow tapping outside to close (default: true)
/// - `barrierColor`: Overlay color (default: black at 50% opacity)
///
/// **Returns:** `Future<T?>` that completes with the pop result
///
/// ## Quick start
///
/// ```dart
/// import 'package:animal_crossing_ui/animal_crossing_ui.dart';
///
/// // Simple dialog
/// await showACUIDialog(
///   context: context,
///   builder: (context) => ACUIDialog(
///     title: Text('Confirm'),
///     content: Text('Are you sure?'),
///     actions: [
///       ACUIButton(
///         variant: ACUIButtonVariant.text,
///         onPressed: () => Navigator.pop(context, false),
///         child: Text('Cancel'),
///       ),
///       ACUIButton(
///         onPressed: () => Navigator.pop(context, true),
///         child: Text('Confirm'),
///       ),
///     ],
///   ),
/// );
///
/// // Get the result
/// final result = await showACUIDialog<bool>(
///   context: context,
///   builder: (context) => ACUIDialog(
///     title: Text('Delete item?'),
///     content: Text('This action cannot be undone.'),
///     actions: [
///       ACUIButton(
///         variant: ACUIButtonVariant.text,
///         onPressed: () => Navigator.pop(context, false),
///         child: Text('Cancel'),
///       ),
///       ACUIButton(
///         onPressed: () => Navigator.pop(context, true),
///         child: Text('Delete'),
///       ),
///     ],
///   ),
/// );
///
/// if (result == true) {
///   // User confirmed
/// }
/// ```
///
/// ## Developer tips
///
/// **Non-dismissible dialog:** Set `barrierDismissible: false` for critical
/// actions that require explicit user choice:
/// ```dart
/// await showACUIDialog(
///   context: context,
///   barrierDismissible: false,
///   builder: (context) => ACUIDialog(
///     title: Text('Important'),
///     content: Text('You must choose an option.'),
///     actions: [...],
///   ),
/// );
/// ```
///
/// **Custom barrier color:**
/// ```dart
/// await showACUIDialog(
///   context: context,
///   barrierColor: Colors.black.withValues(alpha: 0.8), // Darker overlay
///   builder: (context) => ACUIDialog(...),
/// );
/// ```
///
/// **Returning data:** Use generic types to specify return type:
/// ```dart
/// final selectedColor = await showACUIDialog<Color>(
///   context: context,
///   builder: (context) => ColorPickerDialog(
///     onColorSelected: (color) => Navigator.pop(context, color),
///   ),
/// );
/// ```
///
/// See also: ACUIDialog for the standard dialog widget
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

/// A dialog widget that looks like an important island announcement.
///
/// ACUIDialog provides a standard layout for modal dialogs with optional title,
/// content area, and action buttons. Automatically centers on screen and uses
/// rounded corners with flat design.
///
/// ## What it does
///
/// Displays a centered card with title, content, and action buttons arranged
/// vertically. Handles layout and spacing automatically. Usually shown via
/// `showACUIDialog()` function for proper modal behavior.
///
/// ## Contract
///
/// **Optional (all props are optional):**
/// - `title`: Widget displayed at top (usually Text)
/// - `content`: Main content widget (usually Text or Column)
/// - `actions`: List of buttons at bottom (usually ACUIButton widgets)
/// - `padding`: Internal padding (default: 24px all sides)
/// - `backgroundColor`: Dialog background (default: theme surface color)
///
/// **Layout:**
/// - Title appears first with 16px bottom spacing
/// - Content appears second with 24px bottom spacing
/// - Actions appear last, right-aligned with 8px spacing between
///
/// ## Quick start
///
/// ```dart
/// import 'package:animal_crossing_ui/animal_crossing_ui.dart';
///
/// // Simple alert
/// ACUIDialog(
///   title: Text('Success!', style: ACUITextStyles.headlineSmall),
///   content: Text('Your island has been saved.'),
///   actions: [
///     ACUIButton(
///       onPressed: () => Navigator.pop(context),
///       child: Text('OK'),
///     ),
///   ],
/// )
///
/// // Confirmation dialog
/// ACUIDialog(
///   title: Text('Delete Villager?'),
///   content: Text('This will remove Raymond from your island.'),
///   actions: [
///     ACUIButton(
///       variant: ACUIButtonVariant.text,
///       onPressed: () => Navigator.pop(context, false),
///       child: Text('Cancel'),
///     ),
///     ACUIButton(
///       onPressed: () => Navigator.pop(context, true),
///       child: Text('Delete'),
///     ),
///   ],
/// )
/// ```
///
/// ## Key options
///
/// **Custom styling:**
/// ```dart
/// ACUIDialog(
///   backgroundColor: ACUIColors.leafGreen.withValues(alpha: 0.1),
///   padding: EdgeInsets.all(32),
///   title: Text('Special Event'),
///   content: Text('A rare fish has appeared!'),
/// )
/// ```
///
/// **Multiple actions:**
/// ```dart
/// ACUIDialog(
///   title: Text('Choose Option'),
///   content: Text('How would you like to proceed?'),
///   actions: [
///     ACUIButton(
///       variant: ACUIButtonVariant.text,
///       onPressed: () => Navigator.pop(context, 'cancel'),
///       child: Text('Cancel'),
///     ),
///     ACUIButton(
///       variant: ACUIButtonVariant.secondary,
///       onPressed: () => Navigator.pop(context, 'save'),
///       child: Text('Save Draft'),
///     ),
///     ACUIButton(
///       onPressed: () => Navigator.pop(context, 'publish'),
///       child: Text('Publish'),
///     ),
///   ],
/// )
/// ```
///
/// **Complex content:**
/// ```dart
/// ACUIDialog(
///   title: Text('Settings'),
///   content: Column(
///     mainAxisSize: MainAxisSize.min,
///     children: [
///       ACUICheckbox(
///         value: _option1,
///         onChanged: (val) => setState(() => _option1 = val),
///         label: Text('Enable notifications'),
///       ),
///       ACUICheckbox(
///         value: _option2,
///         onChanged: (val) => setState(() => _option2 = val),
///         label: Text('Auto-save'),
///       ),
///     ],
///   ),
///   actions: [
///     ACUIButton(
///       onPressed: () => Navigator.pop(context),
///       child: Text('Done'),
///     ),
///   ],
/// )
/// ```
///
/// ## Developer tips
///
/// **Always use showACUIDialog():** While you can add ACUIDialog directly to
/// the widget tree, use `showACUIDialog()` for proper modal behavior:
/// ```dart
/// // Good
/// await showACUIDialog(
///   context: context,
///   builder: (context) => ACUIDialog(...),
/// );
///
/// // Avoid (no modal overlay or animations)
/// Center(child: ACUIDialog(...))
/// ```
///
/// **Action button order:** Place the primary action on the right, secondary
/// actions on the left (follows platform conventions):
/// ```dart
/// actions: [
///   ACUIButton(
///     variant: ACUIButtonVariant.text,
///     onPressed: () => Navigator.pop(context), // Secondary
///     child: Text('Cancel'),
///   ),
///   ACUIButton(
///     onPressed: () => _confirm(), // Primary
///     child: Text('Confirm'),
///   ),
/// ]
/// ```
///
/// **Width constraints:** Dialog automatically sizes to content but respects
/// a minimum margin of 24px from screen edges. For very wide content, consider
/// wrapping in a SizedBox:
/// ```dart
/// ACUIDialog(
///   content: SizedBox(
///     width: 400,
///     child: YourWideContent(),
///   ),
/// )
/// ```
///
/// **Performance:** Dialog is a simple container - no performance concerns.
/// Rebuilds only when shown.
///
/// ## Common patterns
///
/// **Loading dialog:**
/// ```dart
/// showACUIDialog(
///   context: context,
///   barrierDismissible: false,
///   builder: (context) => ACUIDialog(
///     content: Row(
///       mainAxisSize: MainAxisSize.min,
///       children: [
///         ACUILoadingSpinner(),
///         SizedBox(width: 16),
///         Text('Loading...'),
///       ],
///     ),
///   ),
/// );
/// ```
///
/// **Input dialog:**
/// ```dart
/// final controller = TextEditingController();
/// final result = await showACUIDialog<String>(
///   context: context,
///   builder: (context) => ACUIDialog(
///     title: Text('Enter Name'),
///     content: ACUITextField(
///       controller: controller,
///       placeholder: 'Island name',
///     ),
///     actions: [
///       ACUIButton(
///         variant: ACUIButtonVariant.text,
///         onPressed: () => Navigator.pop(context),
///         child: Text('Cancel'),
///       ),
///       ACUIButton(
///         onPressed: () => Navigator.pop(context, controller.text),
///         child: Text('OK'),
///       ),
///     ],
///   ),
/// );
/// ```
///
/// **Error dialog:**
/// ```dart
/// showACUIDialog(
///   context: context,
///   builder: (context) => ACUIDialog(
///     title: Text('Error', style: TextStyle(color: ACUIColors.accentRed)),
///     content: Text('Failed to save. Please try again.'),
///     actions: [
///       ACUIButton(
///         onPressed: () => Navigator.pop(context),
///         child: Text('OK'),
///       ),
///     ],
///   ),
/// );
/// ```
///
/// ## Composition
///
/// Works beautifully with:
/// - `ACUIButton`: Standard action buttons in dialogs
/// - `ACUITextField`: Input fields for data entry dialogs
/// - `ACUICheckbox`: Settings or option selection dialogs
/// - `ACUILoadingSpinner`: Loading states in dialogs
///
/// ## Platform notes
///
/// - **All platforms:** Consistent centered layout
/// - **Mobile:** Respects safe area insets
/// - **Desktop/Web:** Appears in center of viewport
/// - **Accessibility:** Title and content are readable by screen readers
///
/// See also: showACUIDialog() for displaying dialogs, ACUIButton for actions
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
