import 'package:flutter/widgets.dart';
import '../../core/acui_app.dart';
import '../../theme/acui_spacing.dart';
import '../../theme/acui_text_styles.dart';
import '../../utils/acui_border_radius.dart';
import '../common/acui_icon.dart';

/// Compact chips for tags, filters, and categories. Think Nook Shopping search tags.
///
/// ## What it does
///
/// Displays small, pill-shaped labels with optional delete functionality. Perfect for
/// tags, filters, selected items, or categories. The chip has rounded corners (full
/// radius) and optional close icon for dismissible items.
///
/// ## Contract
///
/// - **label**: Widget to display in chip, typically Text (required)
/// - **onDeleted**: Optional callback when delete icon is tapped
/// - **backgroundColor**: Chip background (defaults to primary color at 20% opacity)
/// - **textColor**: Label text color (defaults to theme text color)
/// - **deleteIconColor**: Close icon color (defaults to theme text color)
/// - **padding**: Inner padding (defaults to sm horizontal, xxs vertical)
///
/// Visual specs:
/// - Border radius: ACUIBorderRadius.full (fully rounded pill shape)
/// - Delete icon: MaterialIcons close icon (0xe5cd), 18px size
/// - Delete icon spacing: ACUISpacing.xxs (4px) before icon
/// - Row with MainAxisSize.min (shrinks to content)
///
/// ## Quick start
///
/// ```dart
/// // Simple tag
/// ACUIChip(
///   label: Text('Design'),
/// )
///
/// // Deletable chip
/// ACUIChip(
///   label: Text('Flutter'),
///   onDeleted: () {
///     setState(() => tags.remove('Flutter'));
///   },
/// )
///
/// // Custom colors
/// ACUIChip(
///   label: Text('Featured'),
///   backgroundColor: theme.primaryColor,
///   textColor: theme.surfaceColor,
/// )
///
/// // Filter chips
/// ACUIChip(
///   label: Text('Active Projects'),
///   backgroundColor: isSelected
///     ? theme.primaryColor
///     : theme.primaryColor.withValues(alpha: 0.2),
///   textColor: isSelected ? theme.surfaceColor : theme.textColor,
/// )
///
/// // Icon in label
/// ACUIChip(
///   label: Row(
///     mainAxisSize: MainAxisSize.min,
///     children: [
///       Icon(Icons.star, size: 14),
///       SizedBox(width: 4),
///       Text('Favorite'),
///     ],
///   ),
/// )
/// ```
///
/// ## Developer tips
///
/// **Accessibility**: Ensure delete action is announced to screen readers:
/// ```dart
/// ACUIChip(
///   label: Text('JavaScript'),
///   onDeleted: () {
///     // Announce removal
///     SemanticsService.announce(
///       'JavaScript tag removed',
///       TextDirection.ltr,
///     );
///     setState(() => tags.remove('JavaScript'));
///   },
/// )
/// ```
///
/// **Performance**: Chips are lightweight Row widgets. Safe to render many in Wrap.
///
/// **Text overflow**: Label can be any widget, but constrain Text to prevent overflow:
/// ```dart
/// ACUIChip(
///   label: ConstrainedBox(
///     constraints: BoxConstraints(maxWidth: 120),
///     child: Text(
///       longLabel,
///       maxLines: 1,
///       overflow: TextOverflow.ellipsis,
///     ),
///   ),
/// )
/// ```
///
/// **Interactive chips**: For selectable chips, manage state externally:
/// ```dart
/// final selectedFilters = <String>{};
///
/// ACUIChip(
///   label: Text(filter),
///   backgroundColor: selectedFilters.contains(filter)
///     ? theme.primaryColor
///     : theme.primaryColor.withValues(alpha: 0.2),
///   textColor: selectedFilters.contains(filter)
///     ? theme.surfaceColor
///     : theme.textColor,
///   onDeleted: selectedFilters.contains(filter)
///     ? () => setState(() => selectedFilters.remove(filter))
///     : null,
/// )
/// ```
///
/// **Delete icon**: Uses ACUIIcon with MaterialIcons. Icon code 0xe5cd is the
/// "close" icon. Tappable area includes icon with GestureDetector.
///
/// ## Common patterns
///
/// **Tag list with Wrap**:
/// ```dart
/// Wrap(
///   spacing: ACUISpacing.xs,
///   runSpacing: ACUISpacing.xs,
///   children: tags.map((tag) {
///     return ACUIChip(
///       label: Text(tag),
///       onDeleted: () {
///         setState(() => tags.remove(tag));
///       },
///     );
///   }).toList(),
/// )
/// ```
///
/// **Filter bar**:
/// ```dart
/// SingleChildScrollView(
///   scrollDirection: Axis.horizontal,
///   padding: EdgeInsets.symmetric(horizontal: ACUISpacing.md),
///   child: Row(
///     children: filters.map((filter) {
///       final isSelected = selectedFilter == filter;
///       return Padding(
///         padding: EdgeInsets.only(right: ACUISpacing.xs),
///         child: GestureDetector(
///           onTap: () => setState(() => selectedFilter = filter),
///           child: ACUIChip(
///             label: Text(filter.name),
///             backgroundColor: isSelected
///               ? theme.primaryColor
///               : theme.surfaceSecondaryColor,
///             textColor: isSelected
///               ? theme.surfaceColor
///               : theme.textColor,
///           ),
///         ),
///       );
///     }).toList(),
///   ),
/// )
/// ```
///
/// **Selected items display**:
/// ```dart
/// Column(
///   crossAxisAlignment: CrossAxisAlignment.start,
///   children: [
///     Text('Selected items:', style: ACUITextStyles.labelMedium),
///     SizedBox(height: ACUISpacing.sm),
///     if (selectedItems.isEmpty)
///       Text('None', style: ACUITextStyles.bodySmall)
///     else
///       Wrap(
///         spacing: ACUISpacing.xs,
///         runSpacing: ACUISpacing.xs,
///         children: selectedItems.map((item) {
///           return ACUIChip(
///             label: Text(item.name),
///             onDeleted: () {
///               setState(() => selectedItems.remove(item));
///             },
///           );
///         }).toList(),
///       ),
///   ],
/// )
/// ```
///
/// **Category badges**:
/// ```dart
/// final categoryColors = {
///   'Bug': Colors.green,
///   'Fish': Colors.blue,
///   'Fossil': Colors.brown,
/// };
///
/// ACUICard(
///   child: Column(
///     crossAxisAlignment: CrossAxisAlignment.start,
///     children: [
///       ACUIChip(
///         label: Text(item.category),
///         backgroundColor: categoryColors[item.category]!,
///         textColor: Colors.white,
///       ),
///       SizedBox(height: ACUISpacing.sm),
///       Text(item.name, style: ACUITextStyles.titleMedium),
///       Text(item.description, style: ACUITextStyles.bodySmall),
///     ],
///   ),
/// )
/// ```
///
/// **Input chips (adding tags)**:
/// ```dart
/// Column(
///   children: [
///     Row(
///       children: [
///         Expanded(
///           child: ACUITextField(
///             controller: tagController,
///             placeholder: 'Add tag...',
///           ),
///         ),
///         SizedBox(width: ACUISpacing.sm),
///         ACUIButton(
///           label: 'Add',
///           onPressed: () {
///             if (tagController.text.isNotEmpty) {
///               setState(() {
///                 tags.add(tagController.text);
///                 tagController.clear();
///               });
///             }
///           },
///         ),
///       ],
///     ),
///     SizedBox(height: ACUISpacing.md),
///     Wrap(
///       spacing: ACUISpacing.xs,
///       runSpacing: ACUISpacing.xs,
///       children: tags.map((tag) {
///         return ACUIChip(
///           label: Text(tag),
///           onDeleted: () => setState(() => tags.remove(tag)),
///         );
///       }).toList(),
///     ),
///   ],
/// )
/// ```
///
/// ## Composition
///
/// Works great with:
/// - **Wrap**: Layout for chip collections with wrapping
/// - **SingleChildScrollView**: Horizontal scrolling filter bars
/// - **ACUITextField**: Tag input with chip display
/// - **ACUICard**: Chip badges on card content
///
/// ## Platform notes
///
/// - Uses ACUIBorderRadius.full for pill shape (typically 999px)
/// - ACUIIcon for delete button (no Material Ink effects)
/// - Row with MainAxisSize.min keeps chips compact
/// - GestureDetector for delete tap (no ripple)
/// - Works identically across all platforms
///
/// See also: [ACUIBadge], [ACUITextField], [Wrap]
class ACUIChip extends StatelessWidget {
  const ACUIChip({
    required this.label,
    this.onDeleted,
    this.backgroundColor,
    this.textColor,
    this.deleteIconColor,
    this.padding = const EdgeInsets.symmetric(
      horizontal: ACUISpacing.sm,
      vertical: ACUISpacing.xxs,
    ),
    super.key,
  });

  final Widget label;
  final VoidCallback? onDeleted;
  final Color? backgroundColor;
  final Color? textColor;
  final Color? deleteIconColor;
  final EdgeInsets padding;

  @override
  Widget build(BuildContext context) {
    final theme = ACUITheme.of(context);
    final effectiveBackgroundColor =
        backgroundColor ?? theme.primaryColor.withValues(alpha: 0.2);
    final effectiveTextColor = textColor ?? theme.textColor;
    final effectiveDeleteIconColor = deleteIconColor ?? theme.textColor;

    return Container(
      padding: padding,
      decoration: BoxDecoration(
        color: effectiveBackgroundColor,
        borderRadius: BorderRadius.circular(ACUIBorderRadius.full),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          DefaultTextStyle(
            style: ACUITextStyles.labelMedium.copyWith(
              color: effectiveTextColor,
            ),
            child: label,
          ),
          if (onDeleted != null) ...[
            const SizedBox(width: ACUISpacing.xxs),
            GestureDetector(
              onTap: onDeleted,
              child: ACUIIcon(
                const IconData(0xe5cd, fontFamily: 'MaterialIcons'),
                size: 18,
                color: effectiveDeleteIconColor,
              ),
            ),
          ],
        ],
      ),
    );
  }
}
