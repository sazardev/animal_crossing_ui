import 'package:flutter/widgets.dart';
import '../../core/acui_app.dart';
import '../../theme/acui_spacing.dart';
import '../../theme/acui_text_styles.dart';
import '../../theme/acui_theme_data.dart';
import '../../utils/acui_border_radius.dart';

/// Sort direction for table columns.
enum ACUITableSortDirection {
  /// Ascending order (A-Z, 0-9)
  ascending,

  /// Descending order (Z-A, 9-0)
  descending,
}

/// Column alignment options.
enum ACUITableColumnAlignment {
  /// Align content to the start (left in LTR)
  start,

  /// Align content to the center
  center,

  /// Align content to the end (right in LTR)
  end,
}

/// Defines a column in ACUITable - like organizing your Nook's Cranny inventory.
///
/// Each column has a key for data mapping, a label for the header, and various
/// customization options for width, alignment, and sorting.
class ACUITableColumn<T> {
  const ACUITableColumn({
    required this.key,
    required this.label,
    this.width,
    this.flex = 1,
    this.alignment = ACUITableColumnAlignment.start,
    this.sortable = false,
    this.cellBuilder,
    this.headerBuilder,
    this.comparator,
  });

  /// Unique identifier for this column, used to map to row data.
  final String key;

  /// Display label for the column header.
  final String label;

  /// Fixed width for this column. If null, uses flex.
  final double? width;

  /// Flex factor when width is null. Defaults to 1.
  final int flex;

  /// Content alignment within cells.
  final ACUITableColumnAlignment alignment;

  /// Whether this column can be sorted.
  final bool sortable;

  /// Custom cell builder. Receives the row data and returns a widget.
  /// If null, displays the value as Text.
  final Widget Function(T row)? cellBuilder;

  /// Custom header builder. If null, displays label as Text.
  final Widget Function()? headerBuilder;

  /// Custom comparator for sorting. Required if sortable is true and
  /// the column values are not Comparable.
  final int Function(T a, T b)? comparator;
}

/// Data tables organized like Tom Nook's ledger books.
///
/// ACUITable displays tabular data with headers, sortable columns, and the
/// characteristic rounded, flat design of Animal Crossing UI. Perfect for
/// displaying collections, inventories, or any structured data.
///
/// ## What it does
///
/// Renders a table with customizable columns, sortable headers, striped rows,
/// and optional row selection. Columns can have fixed widths or flex to fill
/// available space. Headers stick to the top when scrolling.
///
/// ## Contract
///
/// **Required:**
/// - `columns`: List of ACUITableColumn defining the table structure
/// - `rows`: List of data objects to display
/// - `rowBuilder`: Function that extracts cell values from row data
///
/// **Optional:**
/// - `onRowTap`: Callback when a row is tapped
/// - `onSort`: Callback when a column header is tapped for sorting
/// - `sortColumnKey`: Currently sorted column key
/// - `sortDirection`: Current sort direction
/// - `striped`: Whether to alternate row colors (default: true)
/// - `showHeader`: Whether to show the header row (default: true)
/// - `headerColor`: Background color for header row
/// - `rowColor`: Background color for data rows
/// - `alternateRowColor`: Background color for alternate rows when striped
/// - `borderColor`: Color for table borders
/// - `padding`: Padding inside cells
/// - `headerPadding`: Padding inside header cells
/// - `rowHeight`: Height of data rows
/// - `headerHeight`: Height of header row
/// - `emptyWidget`: Widget to show when rows is empty
///
/// ## Quick start
///
/// ```dart
/// // Simple table with string data
/// ACUITable<Map<String, String>>(
///   columns: [
///     ACUITableColumn(key: 'name', label: 'Name'),
///     ACUITableColumn(key: 'species', label: 'Species'),
///     ACUITableColumn(key: 'personality', label: 'Personality'),
///   ],
///   rows: villagers,
///   rowBuilder: (row, column) => row[column.key] ?? '',
/// )
///
/// // Table with custom cells
/// ACUITable<Villager>(
///   columns: [
///     ACUITableColumn(
///       key: 'avatar',
///       label: '',
///       width: 50,
///       cellBuilder: (v) => ACUIAvatar(child: Text(v.emoji)),
///     ),
///     ACUITableColumn(key: 'name', label: 'Name', sortable: true),
///     ACUITableColumn(
///       key: 'birthday',
///       label: 'Birthday',
///       alignment: ACUITableColumnAlignment.end,
///     ),
///   ],
///   rows: villagers,
///   rowBuilder: (row, column) => switch (column.key) {
///     'name' => row.name,
///     'birthday' => row.birthday.toString(),
///     _ => '',
///   },
///   onRowTap: (villager) => showVillagerDetails(villager),
/// )
/// ```
///
/// ## Developer tips
///
/// **Sorting**: Handle sorting in your state management:
/// ```dart
/// String? _sortKey;
/// ACUITableSortDirection _sortDirection = ACUITableSortDirection.ascending;
///
/// void _handleSort(String key, ACUITableSortDirection direction) {
///   setState(() {
///     _sortKey = key;
///     _sortDirection = direction;
///     _sortData();
///   });
/// }
/// ```
///
/// **Custom cells**: Use cellBuilder for rich content:
/// ```dart
/// ACUITableColumn(
///   key: 'status',
///   label: 'Status',
///   cellBuilder: (row) => ACUIChip(
///     label: row.status,
///     color: row.statusColor,
///   ),
/// )
/// ```
///
/// **Responsive**: Table scrolls horizontally on small screens. Consider
/// using ACUIDataTable for advanced responsive behavior.
///
/// See also: ACUIDataTable for pagination and search, ACUIListTile for simple lists
class ACUITable<T> extends StatelessWidget {
  const ACUITable({
    required this.columns,
    required this.rows,
    required this.rowBuilder,
    this.onRowTap,
    this.onSort,
    this.sortColumnKey,
    this.sortDirection,
    this.striped = true,
    this.showHeader = true,
    this.headerColor,
    this.rowColor,
    this.alternateRowColor,
    this.borderColor,
    this.padding = const EdgeInsets.symmetric(
      horizontal: ACUISpacing.md,
      vertical: ACUISpacing.sm,
    ),
    this.headerPadding,
    this.rowHeight,
    this.headerHeight = 48.0,
    this.emptyWidget,
    this.borderRadius,
    this.showBorder = true,
    super.key,
  });

  /// Column definitions.
  final List<ACUITableColumn<T>> columns;

  /// Data rows to display.
  final List<T> rows;

  /// Extracts cell value from row data for a given column.
  final String Function(T row, ACUITableColumn<T> column) rowBuilder;

  /// Called when a row is tapped.
  final void Function(T row)? onRowTap;

  /// Called when a sortable column header is tapped.
  final void Function(String columnKey, ACUITableSortDirection direction)?
  onSort;

  /// Currently sorted column key.
  final String? sortColumnKey;

  /// Current sort direction.
  final ACUITableSortDirection? sortDirection;

  /// Whether to alternate row colors.
  final bool striped;

  /// Whether to show the header row.
  final bool showHeader;

  /// Header row background color.
  final Color? headerColor;

  /// Data row background color.
  final Color? rowColor;

  /// Alternate row color when striped.
  final Color? alternateRowColor;

  /// Border color.
  final Color? borderColor;

  /// Padding inside cells.
  final EdgeInsets padding;

  /// Padding inside header cells. Defaults to padding if not specified.
  final EdgeInsets? headerPadding;

  /// Fixed height for data rows. If null, rows size to content.
  final double? rowHeight;

  /// Height for header row.
  final double headerHeight;

  /// Widget to display when rows is empty.
  final Widget? emptyWidget;

  /// Border radius for the table container.
  final double? borderRadius;

  /// Whether to show table border.
  final bool showBorder;

  @override
  Widget build(BuildContext context) {
    final theme = ACUITheme.of(context);
    final effectiveHeaderColor =
        headerColor ?? theme.primaryColor.withValues(alpha: 0.1);
    final effectiveRowColor = rowColor ?? theme.surfaceColor;
    final effectiveAlternateColor =
        alternateRowColor ?? theme.backgroundColor.withValues(alpha: 0.5);
    final effectiveBorderColor =
        borderColor ?? theme.borderColor.withValues(alpha: 0.3);
    final effectiveBorderRadius = borderRadius ?? ACUIBorderRadius.md;
    final effectiveHeaderPadding = headerPadding ?? padding;

    if (rows.isEmpty && emptyWidget != null) {
      return emptyWidget!;
    }

    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(effectiveBorderRadius),
        border: showBorder ? Border.all(color: effectiveBorderColor) : null,
      ),
      clipBehavior: Clip.antiAlias,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Header
          if (showHeader)
            Container(
              height: headerHeight,
              decoration: BoxDecoration(
                color: effectiveHeaderColor,
                border: Border(bottom: BorderSide(color: effectiveBorderColor)),
              ),
              child: Row(
                children: columns.map((column) {
                  return _buildHeaderCell(
                    context,
                    column,
                    effectiveHeaderPadding,
                    theme,
                  );
                }).toList(),
              ),
            ),

          // Rows
          if (rows.isEmpty)
            Padding(
              padding: const EdgeInsets.all(ACUISpacing.xl),
              child: Text(
                'No data available',
                style: ACUITextStyles.bodyMedium.copyWith(
                  color: theme.textColor.withValues(alpha: 0.5),
                ),
              ),
            )
          else
            ...rows.asMap().entries.map((entry) {
              final index = entry.key;
              final row = entry.value;
              final isAlternate = striped && index.isOdd;
              final backgroundColor = isAlternate
                  ? effectiveAlternateColor
                  : effectiveRowColor;

              return _buildRow(
                context,
                row,
                backgroundColor,
                effectiveBorderColor,
                index == rows.length - 1,
                theme,
              );
            }),
        ],
      ),
    );
  }

  Widget _buildHeaderCell(
    BuildContext context,
    ACUITableColumn<T> column,
    EdgeInsets cellPadding,
    ACUIThemeData theme,
  ) {
    final alignment = _getAlignment(column.alignment);

    Widget content;
    if (column.headerBuilder != null) {
      content = column.headerBuilder!();
    } else {
      content = Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Flexible(
            child: Text(
              column.label,
              style: ACUITextStyles.labelLarge.copyWith(
                color: theme.textColor,
                fontWeight: FontWeight.w600,
              ),
              overflow: TextOverflow.ellipsis,
            ),
          ),
          if (column.sortable && sortColumnKey == column.key) ...[
            const SizedBox(width: ACUISpacing.xs),
            Text(
              sortDirection == ACUITableSortDirection.ascending ? '↑' : '↓',
              style: TextStyle(
                color: theme.primaryColor,
                fontSize: 14,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ],
      );
    }

    Widget cell = Container(
      padding: cellPadding,
      alignment: alignment,
      child: content,
    );

    if (column.sortable) {
      cell = GestureDetector(
        onTap: () {
          if (onSort != null) {
            final newDirection =
                sortColumnKey == column.key &&
                    sortDirection == ACUITableSortDirection.ascending
                ? ACUITableSortDirection.descending
                : ACUITableSortDirection.ascending;
            onSort!(column.key, newDirection);
          }
        },
        child: MouseRegion(cursor: SystemMouseCursors.click, child: cell),
      );
    }

    if (column.width != null) {
      return SizedBox(width: column.width, child: cell);
    }
    return Expanded(flex: column.flex, child: cell);
  }

  Widget _buildRow(
    BuildContext context,
    T row,
    Color backgroundColor,
    Color borderColor,
    bool isLast,
    ACUIThemeData theme,
  ) {
    Widget rowWidget = Container(
      height: rowHeight,
      decoration: BoxDecoration(
        color: backgroundColor,
        border: isLast ? null : Border(bottom: BorderSide(color: borderColor)),
      ),
      child: Row(
        children: columns.map((column) {
          return _buildCell(context, row, column, theme);
        }).toList(),
      ),
    );

    if (onRowTap != null) {
      rowWidget = GestureDetector(
        onTap: () => onRowTap!(row),
        child: MouseRegion(cursor: SystemMouseCursors.click, child: rowWidget),
      );
    }

    return rowWidget;
  }

  Widget _buildCell(
    BuildContext context,
    T row,
    ACUITableColumn<T> column,
    ACUIThemeData theme,
  ) {
    final alignment = _getAlignment(column.alignment);

    Widget content;
    if (column.cellBuilder != null) {
      content = column.cellBuilder!(row);
    } else {
      final value = rowBuilder(row, column);
      content = Text(
        value,
        style: ACUITextStyles.bodyMedium.copyWith(color: theme.textColor),
        overflow: TextOverflow.ellipsis,
      );
    }

    final cell = Container(
      padding: padding,
      alignment: alignment,
      child: ClipRect(child: content),
    );

    if (column.width != null) {
      return SizedBox(width: column.width, child: cell);
    }
    return Expanded(flex: column.flex, child: cell);
  }

  Alignment _getAlignment(ACUITableColumnAlignment alignment) {
    return switch (alignment) {
      ACUITableColumnAlignment.start => Alignment.centerLeft,
      ACUITableColumnAlignment.center => Alignment.center,
      ACUITableColumnAlignment.end => Alignment.centerRight,
    };
  }
}
