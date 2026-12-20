import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';

import '../../core/acui_app.dart';
import '../../theme/acui_colors.dart';
import '../../theme/acui_reference_tokens.dart';
import '../../theme/acui_text_styles.dart';
import '../../theme/acui_motion.dart';
import '../../theme/acui_theme_data.dart';
import '../../utils/acui_border_radius.dart';
import '../common/acui_svg_icon.dart';

part 'parts/table_cells.dart';
part 'parts/table_row.dart';

/// Sort direction used by [ACUITable], [ACUIDataTable] and their headers.
enum ACUITableSortDirection {
  /// Ascending order (A-Z, 0-9).
  ascending,

  /// Descending order (Z-A, 9-0).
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
    this.padding = const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
    this.headerPadding,
    this.rowHeight,
    this.headerHeight = 54.0,
    this.emptyWidget,
    this.borderRadius,
    this.showBorder = false,
    super.key,
  });

  final List<ACUITableColumn<T>> columns;
  final List<T> rows;
  final String Function(T row, ACUITableColumn<T> column) rowBuilder;
  final void Function(T row)? onRowTap;
  final void Function(String columnKey, ACUITableSortDirection direction)?
  onSort;
  final String? sortColumnKey;
  final ACUITableSortDirection? sortDirection;
  final bool striped;
  final bool showHeader;
  final Color? headerColor;
  final Color? rowColor;
  final Color? alternateRowColor;
  final Color? borderColor;
  final EdgeInsets padding;
  final EdgeInsets? headerPadding;
  final double? rowHeight;
  final double headerHeight;
  final Widget? emptyWidget;
  final double? borderRadius;
  final bool showBorder;

  @override
  Widget build(BuildContext context) {
    final theme = ACUITheme.of(context);
    final effectiveHeaderColor = headerColor ?? theme.contentColor;
    final effectiveRowColor = rowColor ?? theme.contentColor;
    final effectiveAlternateColor =
        alternateRowColor ?? ACUIColors.background.withValues(alpha: 0.6);
    final effectiveBorderColor =
        borderColor ?? ACUIReferenceColors.tableDivider;
    final effectiveBorderRadius = borderRadius ?? ACUIBorderRadius.table;
    final effectiveHeaderPadding =
        headerPadding ??
        EdgeInsets.symmetric(
          horizontal: padding.left,
          vertical: 16,
        );

    if (rows.isEmpty && emptyWidget != null) return emptyWidget!;

    return Container(
      decoration: BoxDecoration(
        color: theme.contentColor,
        borderRadius: BorderRadius.circular(effectiveBorderRadius),
        border: showBorder
            ? Border.all(color: effectiveBorderColor, width: 1.5)
            : null,
      ),
      padding: const EdgeInsets.all(6),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(effectiveBorderRadius - 4),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (showHeader)
              Container(
                height: headerHeight,
                decoration: BoxDecoration(color: effectiveHeaderColor),
                child: Row(
                  children: [
                    for (final column in columns)
                      _TableHeaderCell<T>(
                        column: column,
                        padding: effectiveHeaderPadding,
                        theme: theme,
                        sortColumnKey: sortColumnKey,
                        sortDirection: sortDirection,
                        onSort: onSort,
                      ),
                  ],
                ),
              ),
            if (showHeader) _TableDashedDivider(color: effectiveBorderColor),
            if (rows.isEmpty)
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 60,
                ),
                child: Text(
                  'No data available',
                  textAlign: TextAlign.center,
                  style: ACUITextStyles.bodyMedium.copyWith(
                    color: theme.textSecondaryColor,
                  ),
                ),
              )
            else
              for (var index = 0; index < rows.length; index++)
                _IslandTableRow(
                  backgroundColor: striped && index.isOdd
                      ? effectiveAlternateColor
                      : effectiveRowColor,
                  showDivider: index != rows.length - 1,
                  dividerColor: effectiveBorderColor,
                  height: rowHeight,
                  onTap: onRowTap == null ? null : () => onRowTap!(rows[index]),
                  child: Row(
                    children: [
                      for (final column in columns)
                        _TableCell<T>(
                          row: rows[index],
                          column: column,
                          rowBuilder: rowBuilder,
                          padding: padding,
                          theme: theme,
                        ),
                    ],
                  ),
                ),
          ],
        ),
      ),
    );
  }
}

class _TableDashedDivider extends StatelessWidget {
  const _TableDashedDivider({required this.color});

  final Color color;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 1,
      width: double.infinity,
      child: CustomPaint(painter: _DashedLinePainter(color: color)),
    );
  }
}

class _DashedLinePainter extends CustomPainter {
  const _DashedLinePainter({required this.color});

  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..strokeWidth = 1;
    const dash = 6.0;
    const gap = 6.0;
    const inset = 20.0;
    var x = inset;
    while (x < size.width - inset) {
      final end = (x + dash).clamp(0.0, size.width - inset);
      canvas.drawLine(Offset(x, 0.5), Offset(end, 0.5), paint);
      x += dash + gap;
    }
  }

  @override
  bool shouldRepaint(_DashedLinePainter oldDelegate) =>
      oldDelegate.color != color;
}
