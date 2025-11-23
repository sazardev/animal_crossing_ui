import 'package:flutter/widgets.dart';
import '../../core/acui_app.dart';
import '../../theme/acui_spacing.dart';
import '../../theme/acui_text_styles.dart';

/// A bottom navigation bar widget with Animal Crossing style.
/// Does not use Material or Cupertino dependencies.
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

/// A bottom navigation bar item.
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
