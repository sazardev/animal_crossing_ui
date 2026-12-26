import 'package:flutter/widgets.dart';
import '../../core/acui_app.dart';
import '../../feedback/acui_sound.dart';
import '../../feedback/acui_sound_scope.dart';
import '../../theme/acui_spacing.dart';
import '../../theme/acui_text_styles.dart';
import '../../theme/acui_theme_data.dart';
import '../../utils/acui_border_radius.dart';

/// An inventory item for the grid
class ACUIInventoryItem {
  const ACUIInventoryItem({
    required this.id,
    required this.name,
    this.icon,
    this.quantity = 1,
    this.color,
  });

  final String id;
  final String name;
  final Widget? icon;
  final int quantity;
  final Color? color;
}

/// An inventory grid widget with Animal Crossing style, just like your pockets.
class ACUIInventoryGrid extends StatefulWidget {
  const ACUIInventoryGrid({
    required this.items,
    this.columns = 10,
    this.onItemTap,
    this.onItemLongPress,
    this.emptySlotColor,
    this.itemSlotColor,
    this.selectedIndex,
    super.key,
  });

  final List<ACUIInventoryItem?> items;
  final int columns;
  final ValueChanged<int>? onItemTap;
  final ValueChanged<int>? onItemLongPress;
  final Color? emptySlotColor;
  final Color? itemSlotColor;
  final int? selectedIndex;

  @override
  State<ACUIInventoryGrid> createState() => _ACUIInventoryGridState();
}

class _ACUIInventoryGridState extends State<ACUIInventoryGrid> {
  @override
  Widget build(BuildContext context) {
    final theme = ACUITheme.of(context);
    final rows = (widget.items.length / widget.columns).ceil();

    return Container(
      padding: const EdgeInsets.all(ACUISpacing.sm),
      decoration: BoxDecoration(
        color: theme.contentColor,
        borderRadius: BorderRadius.circular(ACUIBorderRadius.lg),
        border: Border.all(color: theme.borderLightColor, width: 1.5),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: List.generate(rows, (rowIndex) {
          return Padding(
            padding: EdgeInsets.only(
              bottom: rowIndex < rows - 1 ? ACUISpacing.xs : 0,
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(widget.columns, (colIndex) {
                final index = rowIndex * widget.columns + colIndex;
                if (index >= widget.items.length) {
                  return const SizedBox.shrink();
                }

                final item = widget.items[index];
                final isSelected = widget.selectedIndex == index;

                return Padding(
                  padding: EdgeInsets.only(
                    right: colIndex < widget.columns - 1 ? ACUISpacing.xs : 0,
                  ),
                  child: _buildSlot(theme, item, index, isSelected),
                );
              }),
            ),
          );
        }),
      ),
    );
  }

  Widget _buildSlot(
    ACUIThemeData theme,
    ACUIInventoryItem? item,
    int index,
    bool isSelected,
  ) {
    final isEmpty = item == null;
    final slotColor = isEmpty
        ? (widget.emptySlotColor ?? theme.secondaryBackgroundColor)
        : (widget.itemSlotColor ?? theme.primaryBackgroundColor);

    final interactive =
        !isEmpty &&
        (widget.onItemTap != null || widget.onItemLongPress != null);
    final label = isEmpty
        ? 'Empty slot'
        : '${item.name}${item.quantity > 1 ? ', quantity ${item.quantity}' : ''}';
    return Semantics(
      container: true,
      button: interactive,
      selected: isSelected,
      enabled: !isEmpty,
      label: label,
      child: ExcludeSemantics(
        child: GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: () {
            if (!isEmpty) ACUISounds.play(context, ACUISound.select);
            widget.onItemTap?.call(index);
          },
          onLongPress: () {
            if (isEmpty) return;
            ACUISounds.play(context, ACUISound.select);
            widget.onItemLongPress?.call(index);
          },
          child: Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: slotColor,
              borderRadius: BorderRadius.circular(ACUIBorderRadius.sm),
              border: isSelected
                  ? Border.all(color: theme.primaryColor, width: 2)
                  : Border.all(color: theme.borderLightColor, width: 1),
            ),
            child: isEmpty
                ? null
                : Stack(
                    children: [
                      Center(
                        child:
                            item.icon ??
                            Container(
                              width: 32,
                              height: 32,
                              decoration: BoxDecoration(
                                color: item.color ?? theme.primaryColor,
                                borderRadius: BorderRadius.circular(
                                  ACUIBorderRadius.sm,
                                ),
                              ),
                            ),
                      ),
                      if (item.quantity > 1)
                        Positioned(
                          bottom: 2,
                          right: 2,
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 4,
                              vertical: 2,
                            ),
                            decoration: BoxDecoration(
                              color: theme.contentColor,
                              borderRadius: BorderRadius.circular(
                                ACUIBorderRadius.sm,
                              ),
                            ),
                            child: Text(
                              '${item.quantity}',
                              style: ACUITextStyles.labelSmall.copyWith(
                                color: theme.textColor,
                                fontSize: 10,
                              ),
                            ),
                          ),
                        ),
                    ],
                  ),
          ),
        ),
      ),
    );
  }
}
