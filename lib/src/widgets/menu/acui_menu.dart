import 'package:flutter/widgets.dart';
import '../../core/acui_app.dart';
import '../../theme/acui_spacing.dart';
import '../../theme/acui_text_styles.dart';
import '../../utils/acui_border_radius.dart';

/// Popup menus for context actions, like choosing reactions.
///
/// ## What it does
///
/// Shows popup menu overlay at specified screen position with list of items.
/// Each item has label, value, optional leading/trailing widgets. Tapping item
/// closes menu and returns value. Uses Navigator route with fade+scale animation.
/// Barrier dismisses on tap outside. Generic type for return values.
///
/// ## Contract
///
/// `showACUIMenu<T>()` function:
/// - **context**: BuildContext (required)
/// - **items**: List of `ACUIMenuItem<T>` (required)
/// - **position**: Offset for menu top-left corner (required)
/// - **Returns**: `Future<T?>` with selected item value (null if dismissed)
///
/// `ACUIMenuItem<T>` class:
/// - **label**: Item text (required)
/// - **value**: Value returned when selected (required)
/// - **onTap**: Optional callback when tapped
/// - **leading**: Optional widget before label (icon, avatar)
/// - **trailing**: Optional widget after label (badge, shortcut)
///
/// Visual specs:
/// - Min width: 200px, max width: 300px
/// - Border radius: ACUIBorderRadius.md
/// - Item padding: ACUISpacing.md all sides
/// - Spacing between leading/trailing and label: ACUISpacing.sm
/// - Animation: 200ms fade + scale (0.8 to 1.0, easeOut curve)
/// - Barrier: Transparent, dismissible
///
/// Implementation:
/// - Uses PopupRoute with custom transitions
/// - Positioned at specified offset
/// - IntrinsicWidth for natural sizing
/// - GestureDetector on items calls Navigator.pop(value)
/// - Both value and onTap callback executed
///
/// ## Quick start
///
/// ```dart
/// // Basic menu
/// final result = await showACUIMenu<String>(
///   context: context,
///   position: Offset(100, 200),
///   items: [
///     ACUIMenuItem(label: 'Edit', value: 'edit'),
///     ACUIMenuItem(label: 'Delete', value: 'delete'),
///     ACUIMenuItem(label: 'Share', value: 'share'),
///   ],
/// );
///
/// if (result == 'delete') {
///   deleteItem();
/// }
///
/// // With icons
/// showACUIMenu<Action>(
///   context: context,
///   position: tapPosition,
///   items: [
///     ACUIMenuItem(
///       label: 'Copy',
///       value: Action.copy,
///       leading: Icon(Icons.copy, size: 20),
///     ),
///     ACUIMenuItem(
///       label: 'Cut',
///       value: Action.cut,
///       leading: Icon(Icons.cut, size: 20),
///     ),
///     ACUIMenuItem(
///       label: 'Paste',
///       value: Action.paste,
///       leading: Icon(Icons.paste, size: 20),
///     ),
///   ],
/// );
///
/// // With callbacks
/// showACUIMenu<int>(
///   context: context,
///   position: buttonPosition,
///   items: [
///     ACUIMenuItem(
///       label: 'Save',
///       value: 1,
///       onTap: () => print('Saved'),
///     ),
///     ACUIMenuItem(
///       label: 'Export',
///       value: 2,
///       onTap: () => exportData(),
///     ),
///   ],
/// );
///
/// // With trailing widgets
/// showACUIMenu<String>(
///   context: context,
///   position: position,
///   items: [
///     ACUIMenuItem(
///       label: 'New Tab',
///       value: 'new_tab',
///       trailing: Text('⌘T', style: TextStyle(fontSize: 12)),
///     ),
///     ACUIMenuItem(
///       label: 'Close Tab',
///       value: 'close_tab',
///       trailing: Text('⌘W', style: TextStyle(fontSize: 12)),
///     ),
///   ],
/// );
/// ```
///
/// ## Developer tips
///
/// **Positioning**: Position is top-left corner of menu. Calculate from tap
/// position or widget bounds:
/// ```dart
/// // From tap event
/// void onTapDown(TapDownDetails details) {
///   final position = details.globalPosition;
///   showACUIMenu(context: context, position: position, items: items);
/// }
///
/// // From widget bounds (like button)
/// void showMenuBelowButton() {
///   final RenderBox box = context.findRenderObject() as RenderBox;
///   final Offset position = box.localToGlobal(Offset.zero);
///   final Size size = box.size;
///
///   showACUIMenu(
///     context: context,
///     position: Offset(position.dx, position.dy + size.height),
///     items: items,
///   );
/// }
/// ```
///
/// **Generic types**: Use specific types for type-safe return values:
/// ```dart
/// enum MenuAction { edit, delete, share }
///
/// final action = await showACUIMenu<MenuAction>(
///   context: context,
///   position: position,
///   items: [
///     ACUIMenuItem(label: 'Edit', value: MenuAction.edit),
///     ACUIMenuItem(label: 'Delete', value: MenuAction.delete),
///   ],
/// );
///
/// switch (action) {
///   case MenuAction.edit: editItem(); break;
///   case MenuAction.delete: deleteItem(); break;
///   default: break;
/// }
/// ```
///
/// **Async handling**: showACUIMenu returns Future, use await or .then():
/// ```dart
/// // With await
/// final result = await showACUIMenu(...);
/// if (result != null) handleSelection(result);
///
/// // With .then()
/// showACUIMenu(...).then((result) {
///   if (result != null) handleSelection(result);
/// });
/// ```
///
/// **Screen bounds**: Menu doesn't auto-adjust for screen edges. Calculate
/// position to avoid clipping:
/// ```dart
/// Offset calculateMenuPosition(Offset tapPosition, Size menuSize) {
///   final screenSize = MediaQuery.of(context).size;
///   var x = tapPosition.dx;
///   var y = tapPosition.dy;
///
///   // Adjust if menu would go off right edge
///   if (x + menuSize.width > screenSize.width) {
///     x = screenSize.width - menuSize.width - 8;
///   }
///
///   // Adjust if menu would go off bottom edge
///   if (y + menuSize.height > screenSize.height) {
///     y = screenSize.height - menuSize.height - 8;
///   }
///
///   return Offset(x, y);
/// }
/// ```
///
/// **Both value and callback**: onTap fires in addition to returning value.
/// Use for immediate actions:
/// ```dart
/// ACUIMenuItem(
///   label: 'Log Out',
///   value: 'logout',
///   onTap: () => auth.logout(), // Immediate action
/// )
/// ```
///
/// ## Common patterns
///
/// **Context menu (right-click)**:
/// ```dart
/// class ContextMenuWrapper extends StatelessWidget {
///   final Widget child;
///
///   const ContextMenuWrapper({required this.child});
///
///   @override
///   Widget build(BuildContext context) {
///     return GestureDetector(
///       onSecondaryTapDown: (details) {
///         showACUIMenu<String>(
///           context: context,
///           position: details.globalPosition,
///           items: [
///             ACUIMenuItem(
///               label: 'Copy',
///               value: 'copy',
///               leading: Icon(Icons.copy, size: 20),
///             ),
///             ACUIMenuItem(
///               label: 'Paste',
///               value: 'paste',
///               leading: Icon(Icons.paste, size: 20),
///             ),
///             ACUIMenuItem(
///               label: 'Delete',
///               value: 'delete',
///               leading: Icon(Icons.delete, size: 20),
///             ),
///           ],
///         ).then((action) {
///           if (action == 'delete') deleteItem();
///         });
///       },
///       child: child,
///     );
///   }
/// }
/// ```
///
/// **Dropdown alternative**:
/// ```dart
/// class DropdownButton extends StatelessWidget {
///   final String label;
///   final List<String> options;
///   final ValueChanged<String> onSelected;
///
///   const DropdownButton({
///     required this.label,
///     required this.options,
///     required this.onSelected,
///   });
///
///   @override
///   Widget build(BuildContext context) {
///     return ACUIButton(
///       onPressed: () {
///         final RenderBox box = context.findRenderObject() as RenderBox;
///         final position = box.localToGlobal(Offset.zero);
///         final size = box.size;
///
///         showACUIMenu<String>(
///           context: context,
///           position: Offset(position.dx, position.dy + size.height + 4),
///           items: options.map((option) {
///             return ACUIMenuItem(label: option, value: option);
///           }).toList(),
///         ).then((selected) {
///           if (selected != null) onSelected(selected);
///         });
///       },
///       child: Row(
///         mainAxisSize: MainAxisSize.min,
///         children: [
///           Text(label),
///           SizedBox(width: ACUISpacing.xs),
///           Icon(Icons.arrow_drop_down, size: 20),
///         ],
///       ),
///     );
///   }
/// }
/// ```
///
/// **Action menu with icons**:
/// ```dart
/// void showActionMenu(BuildContext context, Offset position, Item item) {
///   showACUIMenu<Action>(
///     context: context,
///     position: position,
///     items: [
///       ACUIMenuItem(
///         label: 'View Details',
///         value: Action.view,
///         leading: ACUIIcon(icon: Icons.info, size: 20),
///       ),
///       ACUIMenuItem(
///         label: 'Edit',
///         value: Action.edit,
///         leading: ACUIIcon(icon: Icons.edit, size: 20),
///       ),
///       ACUIMenuItem(
///         label: 'Share',
///         value: Action.share,
///         leading: ACUIIcon(icon: Icons.share, size: 20),
///       ),
///       ACUIMenuItem(
///         label: 'Delete',
///         value: Action.delete,
///         leading: ACUIIcon(
///           icon: Icons.delete,
///           size: 20,
///           color: Colors.red,
///         ),
///       ),
///     ],
///   ).then((action) {
///     switch (action) {
///       case Action.view: showDetails(item); break;
///       case Action.edit: editItem(item); break;
///       case Action.share: shareItem(item); break;
///       case Action.delete: deleteItem(item); break;
///       default: break;
///     }
///   });
/// }
/// ```
///
/// **Settings menu**:
/// ```dart
/// ACUIButton(
///   onPressed: () {
///     final RenderBox box = context.findRenderObject() as RenderBox;
///     final position = box.localToGlobal(Offset.zero);
///
///     showACUIMenu<String>(
///       context: context,
///       position: Offset(position.dx, position.dy + 40),
///       items: [
///         ACUIMenuItem(
///           label: 'Profile',
///           value: 'profile',
///           leading: ACUIIcon(icon: Icons.person, size: 20),
///         ),
///         ACUIMenuItem(
///           label: 'Settings',
///           value: 'settings',
///           leading: ACUIIcon(icon: Icons.settings, size: 20),
///         ),
///         ACUIMenuItem(
///           label: 'Help',
///           value: 'help',
///           leading: ACUIIcon(icon: Icons.help, size: 20),
///         ),
///         ACUIMenuItem(
///           label: 'Log Out',
///           value: 'logout',
///           leading: ACUIIcon(icon: Icons.logout, size: 20),
///           onTap: () => auth.logout(),
///         ),
///       ],
///     ).then((action) {
///       if (action == 'profile') Navigator.pushNamed(context, '/profile');
///       if (action == 'settings') Navigator.pushNamed(context, '/settings');
///     });
///   },
///   child: Icon(Icons.more_vert),
/// )
/// ```
///
/// ## Composition
///
/// Works great with:
/// - **ACUIIcon**: Leading/trailing icons
/// - **ACUIBadge**: Notification counts in trailing
/// - **GestureDetector**: Triggering menu on tap/long press
/// - **Navigator**: Returns values via routing
///
/// Common item patterns:
/// - Leading icon + label
/// - Label + trailing shortcut text
/// - Icon + label + badge
///
/// ## Platform notes
///
/// - Uses PopupRoute (requires Navigator ancestor)
/// - Positioned at exact Offset coordinates
/// - FadeTransition + ScaleTransition (200ms, easeOut)
/// - Min width 200px, max width 300px, intrinsic height
/// - Transparent barrier, dismissible on tap outside
/// - No Material or Cupertino dependencies
/// - Works identically on all platforms
/// - Menu doesn't auto-adjust for screen bounds (calculate position manually)
///
/// See also: [ACUIDropdown], [ACUIDialog], [showACUIAlert], [PopupRoute]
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
