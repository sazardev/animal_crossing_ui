import 'package:flutter/widgets.dart';
import '../../core/acui_app.dart';
import '../../theme/acui_spacing.dart';
import '../../theme/acui_text_styles.dart';

/// Bottom tab navigation bar - like switching NookPhone apps.
///
/// ACUIBottomNavigationBar provides tab-based navigation at the bottom of the
/// screen. Perfect for 3-5 top-level navigation destinations that users switch
/// between frequently.
///
/// ## What it does
///
/// Displays a horizontal bar with icon+label items. Tapping an item calls onTap
/// with the index. Selected item shows in accent color, others are muted.
///
/// ## Contract
///
/// **Required:**
/// - `items`: List of ACUIBottomNavigationBarItem (2-5 recommended)
/// - `currentIndex`: Currently selected tab index
/// - `onTap`: Callback with tapped index
///
/// **Optional:**
/// - `backgroundColor`: Bar background (default: theme surface)
/// - `selectedColor`: Selected item color (default: theme primary)
/// - `unselectedColor`: Unselected items color (default: theme secondary text)
/// - `height`: Bar height in pixels (default: 68)
///
/// ## Quick start
///
/// ```dart
/// import 'package:animal_crossing_ui/animal_crossing_ui.dart';
///
/// int _currentTab = 0;
///
/// ACUIScaffold(
///   type: ACUIScaffoldType.simple,
///   bottomNavigationBar: ACUIBottomNavigationBar(
///     currentIndex: _currentTab,
///     onTap: (index) => setState(() => _currentTab = index),
///     items: [
///       ACUIBottomNavigationBarItem(
///         icon: Icon(Icons.home),
///         label: 'Home',
///       ),
///       ACUIBottomNavigationBarItem(
///         icon: Icon(Icons.search),
///         label: 'Search',
///       ),
///       ACUIBottomNavigationBarItem(
///         icon: Icon(Icons.settings),
///         label: 'Settings',
///       ),
///     ],
///   ),
///   child: _pages[_currentTab],
/// )
/// ```
///
/// ## Developer tips
///
/// **Item limits:** Use 2-5 items. More than 5 gets crowded. Consider drawer
/// or tabs for more destinations.
///
/// **Page state:** Preserve state when switching tabs:
/// ```dart
/// IndexedStack(
///   index: _currentTab,
///   children: [
///     HomePage(),
///     SearchPage(),
///     SettingsPage(),
///   ],
/// )
/// ```
///
/// See also: ACUIDrawer for side navigation, ACUITabs for content-level tabs
class ACUIBottomNavigationBar extends StatelessWidget {
  const ACUIBottomNavigationBar({
    required this.items,
    required this.currentIndex,
    required this.onTap,
    this.backgroundColor,
    this.selectedColor,
    this.unselectedColor,
    this.height = 68,
    super.key,
  });

  final List<ACUIBottomNavigationBarItem> items;
  final int currentIndex;
  final ValueChanged<int> onTap;
  final Color? backgroundColor;
  final Color? selectedColor;
  final Color? unselectedColor;
  final double height;

  @override
  Widget build(BuildContext context) {
    final theme = ACUITheme.of(context);
    final effectiveBackgroundColor = backgroundColor ?? theme.surfaceColor;
    final effectiveSelectedColor = selectedColor ?? theme.primaryColor;
    final effectiveUnselectedColor =
        unselectedColor ?? theme.textSecondaryColor;

    return Container(
      height: height,
      decoration: BoxDecoration(color: effectiveBackgroundColor),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: List.generate(items.length, (index) {
          final item = items[index];
          final isSelected = index == currentIndex;
          final color = isSelected
              ? effectiveSelectedColor
              : effectiveUnselectedColor;

          return Expanded(
            child: GestureDetector(
              onTap: () => onTap(index),
              behavior: HitTestBehavior.opaque,
              child: Container(
                padding: const EdgeInsets.symmetric(vertical: ACUISpacing.xs),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    if (item.icon != null)
                      DefaultTextStyle(
                        style: TextStyle(color: color),
                        child: IconTheme(
                          data: IconThemeData(color: color, size: 24),
                          child: item.icon!,
                        ),
                      ),
                    if (item.label != null) ...[
                      const SizedBox(height: ACUISpacing.xxs),
                      Text(
                        item.label!,
                        style: ACUITextStyles.labelSmall.copyWith(
                          color: color,
                          fontWeight: isSelected
                              ? FontWeight.w600
                              : FontWeight.w400,
                        ),
                        textAlign: TextAlign.center,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ],
                ),
              ),
            ),
          );
        }),
      ),
    );
  }
}

/// Bottom navigation bar tab item with icon and label.
///
/// Represents a single tab in ACUIBottomNavigationBar. Must have icon, label,
/// or both.
class ACUIBottomNavigationBarItem {
  const ACUIBottomNavigationBarItem({this.icon, this.label})
    : assert(icon != null || label != null);

  final Widget? icon;
  final String? label;
}

/// Icon theme for navigation items
class IconTheme extends InheritedWidget {
  const IconTheme({required this.data, required super.child, super.key});

  final IconThemeData data;

  static IconThemeData of(BuildContext context) {
    final iconTheme = context.dependOnInheritedWidgetOfExactType<IconTheme>();
    return iconTheme?.data ?? const IconThemeData();
  }

  @override
  bool updateShouldNotify(IconTheme oldWidget) {
    return data != oldWidget.data;
  }
}

/// Icon theme data
class IconThemeData {
  const IconThemeData({this.color, this.size});

  final Color? color;
  final double? size;

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is IconThemeData && other.color == color && other.size == size;
  }

  @override
  int get hashCode => Object.hash(color, size);
}
