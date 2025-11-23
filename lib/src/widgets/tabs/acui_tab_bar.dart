import 'package:flutter/widgets.dart';
import '../../core/acui_app.dart';
import '../../theme/acui_spacing.dart';
import '../../theme/acui_text_styles.dart';
import '../../utils/acui_border_radius.dart';

/// A tab bar widget with Animal Crossing style.
/// Does not use Material or Cupertino dependencies.
class ACUITabBar extends StatelessWidget {
  const ACUITabBar({
    required this.tabs,
    required this.currentIndex,
    required this.onTabSelected,
    this.backgroundColor,
    this.selectedColor,
    this.unselectedColor,
    super.key,
  });

  final List<String> tabs;
  final int currentIndex;
  final ValueChanged<int> onTabSelected;
  final Color? backgroundColor;
  final Color? selectedColor;
  final Color? unselectedColor;

  @override
  Widget build(BuildContext context) {
    final theme = ACUITheme.of(context);
    final effectiveBackgroundColor = backgroundColor ?? theme.surfaceColor;
    final effectiveSelectedColor = selectedColor ?? theme.primaryColor;
    final effectiveUnselectedColor =
        unselectedColor ?? theme.textSecondaryColor;

    return Container(
      padding: const EdgeInsets.all(ACUISpacing.xxs),
      decoration: BoxDecoration(
        color: effectiveBackgroundColor,
        borderRadius: BorderRadius.circular(ACUIBorderRadius.lg),
      ),
      child: Row(
        children: List.generate(tabs.length, (index) {
          final isSelected = index == currentIndex;
          return Expanded(
            child: GestureDetector(
              onTap: () => onTabSelected(index),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                padding: const EdgeInsets.symmetric(
                  horizontal: ACUISpacing.md,
                  vertical: ACUISpacing.sm,
                ),
                decoration: BoxDecoration(
                  color: isSelected
                      ? effectiveSelectedColor
                      : const Color(0x00000000),
                  borderRadius: BorderRadius.circular(ACUIBorderRadius.md),
                ),
                child: Center(
                  child: Text(
                    tabs[index],
                    style: ACUITextStyles.labelLarge.copyWith(
                      color: isSelected
                          ? theme.surfaceColor
                          : effectiveUnselectedColor,
                    ),
                  ),
                ),
              ),
            ),
          );
        }),
      ),
    );
  }
}
