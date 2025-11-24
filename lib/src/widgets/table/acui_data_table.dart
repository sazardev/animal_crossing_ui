import 'dart:math' as math;
import 'package:flutter/widgets.dart';
import '../../core/acui_app.dart';
import '../../theme/acui_spacing.dart';
import '../../theme/acui_text_styles.dart';
import '../../theme/acui_theme_data.dart';
import '../../utils/acui_border_radius.dart';
import '../search/acui_search_bar.dart';
import 'acui_table.dart';

/// Advanced data table with pagination, search, and selection.
///
/// ACUIDataTable extends ACUITable with features for handling large datasets:
/// pagination, search/filtering, row selection, and bulk actions. Like the
/// museum's complete fossil catalog with search and organization.
///
/// ## What it does
///
/// Provides a full-featured data table with:
/// - Pagination with configurable page sizes
/// - Search bar with real-time filtering
/// - Single or multi-row selection with checkboxes
/// - Bulk action toolbar when rows are selected
/// - Responsive layout that adapts to screen size
///
/// ## Contract
///
/// **Required:**
/// - `columns`: List of ACUITableColumn defining the table structure
/// - `rows`: Complete list of data (pagination handled internally)
/// - `rowBuilder`: Function that extracts cell values from row data
///
/// **Pagination options:**
/// - `paginated`: Enable pagination (default: true)
/// - `pageSize`: Rows per page (default: 10)
/// - `pageSizeOptions`: Available page size options
/// - `onPageChanged`: Callback when page changes
///
/// **Search options:**
/// - `searchable`: Show search bar (default: true)
/// - `searchHint`: Placeholder text for search
/// - `searchFilter`: Custom filter function
/// - `onSearch`: Callback when search text changes
///
/// **Selection options:**
/// - `selectable`: Enable row selection (default: false)
/// - `multiSelect`: Allow multiple row selection (default: true)
/// - `selectedRows`: Currently selected rows
/// - `onSelectionChanged`: Callback when selection changes
/// - `bulkActions`: Widgets to show when rows are selected
///
/// ## Quick start
///
/// ```dart
/// // Paginated table with search
/// ACUIDataTable<Villager>(
///   columns: [
///     ACUITableColumn(key: 'name', label: 'Name', sortable: true),
///     ACUITableColumn(key: 'species', label: 'Species'),
///     ACUITableColumn(key: 'personality', label: 'Personality'),
///   ],
///   rows: allVillagers,
///   rowBuilder: (row, col) => switch (col.key) {
///     'name' => row.name,
///     'species' => row.species,
///     'personality' => row.personality,
///     _ => '',
///   },
///   searchFilter: (row, query) =>
///     row.name.toLowerCase().contains(query.toLowerCase()),
/// )
///
/// // With selection and bulk actions
/// ACUIDataTable<Item>(
///   columns: columns,
///   rows: items,
///   rowBuilder: rowBuilder,
///   selectable: true,
///   onSelectionChanged: (selected) => setState(() => _selected = selected),
///   bulkActions: [
///     ACUIButton(
///       onPressed: () => deleteSelected(_selected),
///       child: Text('Delete (${_selected.length})'),
///     ),
///   ],
/// )
/// ```
///
/// ## Developer tips
///
/// **Performance**: For very large datasets (1000+ rows), consider server-side
/// pagination with onPageChanged callback instead of client-side filtering.
///
/// **Custom search**: Implement searchFilter for complex search logic:
/// ```dart
/// searchFilter: (row, query) {
///   final q = query.toLowerCase();
///   return row.name.toLowerCase().contains(q) ||
///          row.email.toLowerCase().contains(q) ||
///          row.tags.any((t) => t.toLowerCase().contains(q));
/// }
/// ```
///
/// See also: ACUITable for simpler tables, ACUIListView for simple lists
class ACUIDataTable<T> extends StatefulWidget {
  const ACUIDataTable({
    required this.columns,
    required this.rows,
    required this.rowBuilder,
    // Table options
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
    this.rowHeight,
    this.headerHeight = 48.0,
    this.emptyWidget,
    // Pagination
    this.paginated = true,
    this.pageSize = 10,
    this.pageSizeOptions = const [5, 10, 25, 50],
    this.onPageChanged,
    // Search
    this.searchable = true,
    this.searchHint = 'Search...',
    this.searchFilter,
    this.onSearch,
    // Selection
    this.selectable = false,
    this.multiSelect = true,
    this.selectedRows = const [],
    this.onSelectionChanged,
    this.bulkActions = const [],
    // Layout
    this.toolbarPadding = const EdgeInsets.all(ACUISpacing.md),
    this.showRowCount = true,
    super.key,
  });

  // Core table properties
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
  final double? rowHeight;
  final double headerHeight;
  final Widget? emptyWidget;

  // Pagination
  final bool paginated;
  final int pageSize;
  final List<int> pageSizeOptions;
  final void Function(int page, int pageSize)? onPageChanged;

  // Search
  final bool searchable;
  final String searchHint;
  final bool Function(T row, String query)? searchFilter;
  final void Function(String query)? onSearch;

  // Selection
  final bool selectable;
  final bool multiSelect;
  final List<T> selectedRows;
  final void Function(List<T> selected)? onSelectionChanged;
  final List<Widget> bulkActions;

  // Layout
  final EdgeInsets toolbarPadding;
  final bool showRowCount;

  @override
  State<ACUIDataTable<T>> createState() => _ACUIDataTableState<T>();
}

class _ACUIDataTableState<T> extends State<ACUIDataTable<T>> {
  late TextEditingController _searchController;
  String _searchQuery = '';
  int _currentPage = 0;
  late int _currentPageSize;
  late Set<T> _selectedRows;

  @override
  void initState() {
    super.initState();
    _searchController = TextEditingController();
    _currentPageSize = widget.pageSize;
    _selectedRows = Set.from(widget.selectedRows);
  }

  @override
  void didUpdateWidget(ACUIDataTable<T> oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.selectedRows != oldWidget.selectedRows) {
      _selectedRows = Set.from(widget.selectedRows);
    }
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  List<T> get _filteredRows {
    if (_searchQuery.isEmpty || widget.searchFilter == null) {
      return widget.rows;
    }
    return widget.rows
        .where((row) => widget.searchFilter!(row, _searchQuery))
        .toList();
  }

  List<T> get _paginatedRows {
    if (!widget.paginated) return _filteredRows;

    final start = _currentPage * _currentPageSize;
    final end = math.min(start + _currentPageSize, _filteredRows.length);

    if (start >= _filteredRows.length) {
      // Reset to first page if current page is out of bounds
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) setState(() => _currentPage = 0);
      });
      return _filteredRows.take(_currentPageSize).toList();
    }

    return _filteredRows.sublist(start, end);
  }

  int get _totalPages {
    if (_filteredRows.isEmpty) return 1;
    return (_filteredRows.length / _currentPageSize).ceil();
  }

  bool get _allSelected {
    if (_paginatedRows.isEmpty) return false;
    return _paginatedRows.every((row) => _selectedRows.contains(row));
  }

  void _handleSearch(String query) {
    setState(() {
      _searchQuery = query;
      _currentPage = 0;
    });
    widget.onSearch?.call(query);
  }

  void _handlePageSizeChange(int size) {
    setState(() {
      _currentPageSize = size;
      _currentPage = 0;
    });
    widget.onPageChanged?.call(0, size);
  }

  void _handlePageChange(int page) {
    setState(() => _currentPage = page);
    widget.onPageChanged?.call(page, _currentPageSize);
  }

  void _handleSelectAll(bool? selected) {
    setState(() {
      if (selected == true) {
        _selectedRows.addAll(_paginatedRows);
      } else {
        _selectedRows.removeAll(_paginatedRows);
      }
    });
    widget.onSelectionChanged?.call(_selectedRows.toList());
  }

  void _handleRowSelect(T row, bool? selected) {
    setState(() {
      if (widget.multiSelect) {
        if (selected == true) {
          _selectedRows.add(row);
        } else {
          _selectedRows.remove(row);
        }
      } else {
        _selectedRows.clear();
        if (selected == true) {
          _selectedRows.add(row);
        }
      }
    });
    widget.onSelectionChanged?.call(_selectedRows.toList());
  }

  @override
  Widget build(BuildContext context) {
    final theme = ACUITheme.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        // Toolbar: Search + Bulk Actions
        _buildToolbar(theme),

        // Table
        _buildTable(theme),

        // Pagination
        if (widget.paginated) _buildPagination(theme),
      ],
    );
  }

  Widget _buildToolbar(ACUIThemeData theme) {
    final hasSelection = _selectedRows.isNotEmpty;

    return Container(
      padding: widget.toolbarPadding,
      child: Row(
        children: [
          // Search bar
          if (widget.searchable)
            Expanded(
              child: ACUISearchBar(
                controller: _searchController,
                placeholder: widget.searchHint,
                onChanged: _handleSearch,
              ),
            ),

          if (widget.searchable && (hasSelection || widget.showRowCount))
            const SizedBox(width: ACUISpacing.md),

          // Row count or selection info
          if (hasSelection)
            Container(
              padding: const EdgeInsets.symmetric(
                horizontal: ACUISpacing.md,
                vertical: ACUISpacing.sm,
              ),
              decoration: BoxDecoration(
                color: theme.primaryColor.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(ACUIBorderRadius.sm),
              ),
              child: Text(
                '${_selectedRows.length} selected',
                style: ACUITextStyles.bodyMedium.copyWith(
                  color: theme.primaryColor,
                  fontWeight: FontWeight.w600,
                ),
              ),
            )
          else if (widget.showRowCount && !widget.searchable)
            Text(
              '${_filteredRows.length} items',
              style: ACUITextStyles.bodySmall.copyWith(
                color: theme.textColor.withValues(alpha: 0.6),
              ),
            ),

          // Bulk actions
          if (hasSelection && widget.bulkActions.isNotEmpty) ...[
            const SizedBox(width: ACUISpacing.md),
            ...widget.bulkActions.map(
              (action) => Padding(
                padding: const EdgeInsets.only(left: ACUISpacing.sm),
                child: action,
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildTable(ACUIThemeData theme) {
    // Build columns with selection checkbox
    final effectiveColumns = <ACUITableColumn<T>>[
      if (widget.selectable)
        ACUITableColumn<T>(
          key: '__select__',
          label: '',
          width: 48,
          headerBuilder: widget.multiSelect
              ? () => _buildCheckbox(
                  _allSelected,
                  (v) => _handleSelectAll(v),
                  theme,
                )
              : null,
          cellBuilder: (row) => _buildCheckbox(
            _selectedRows.contains(row),
            (v) => _handleRowSelect(row, v),
            theme,
          ),
        ),
      ...widget.columns,
    ];

    return ACUITable<T>(
      columns: effectiveColumns,
      rows: _paginatedRows,
      rowBuilder: widget.rowBuilder,
      onRowTap: widget.onRowTap,
      onSort: widget.onSort,
      sortColumnKey: widget.sortColumnKey,
      sortDirection: widget.sortDirection,
      striped: widget.striped,
      showHeader: widget.showHeader,
      headerColor: widget.headerColor,
      rowColor: widget.rowColor,
      alternateRowColor: widget.alternateRowColor,
      borderColor: widget.borderColor,
      padding: widget.padding,
      rowHeight: widget.rowHeight,
      headerHeight: widget.headerHeight,
      emptyWidget:
          widget.emptyWidget ??
          Padding(
            padding: const EdgeInsets.all(ACUISpacing.xl),
            child: Column(
              children: [
                Text('🔍', style: const TextStyle(fontSize: 48)),
                const SizedBox(height: ACUISpacing.md),
                Text(
                  _searchQuery.isNotEmpty
                      ? 'No results found for "$_searchQuery"'
                      : 'No data available',
                  style: ACUITextStyles.bodyMedium.copyWith(
                    color: theme.textColor.withValues(alpha: 0.5),
                  ),
                ),
              ],
            ),
          ),
    );
  }

  Widget _buildCheckbox(
    bool checked,
    void Function(bool?) onChanged,
    ACUIThemeData theme,
  ) {
    return GestureDetector(
      onTap: () => onChanged(!checked),
      child: Container(
        width: 20,
        height: 20,
        decoration: BoxDecoration(
          color: checked ? theme.primaryColor : theme.surfaceColor,
          borderRadius: BorderRadius.circular(ACUIBorderRadius.sm),
          border: Border.all(
            color: checked ? theme.primaryColor : theme.borderColor,
            width: 2,
          ),
        ),
        child: checked
            ? Center(
                child: Text(
                  '✓',
                  style: TextStyle(
                    color: theme.surfaceColor,
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              )
            : null,
      ),
    );
  }

  Widget _buildPagination(ACUIThemeData theme) {
    final startRow = _currentPage * _currentPageSize + 1;
    final endRow = math.min(
      (_currentPage + 1) * _currentPageSize,
      _filteredRows.length,
    );

    return Container(
      padding: widget.toolbarPadding,
      child: Row(
        children: [
          // Rows per page selector
          Text(
            'Rows per page:',
            style: ACUITextStyles.bodySmall.copyWith(
              color: theme.textColor.withValues(alpha: 0.7),
            ),
          ),
          const SizedBox(width: ACUISpacing.sm),
          _buildPageSizeDropdown(theme),

          const Spacer(),

          // Page info
          Text(
            '$startRow-$endRow of ${_filteredRows.length}',
            style: ACUITextStyles.bodySmall.copyWith(
              color: theme.textColor.withValues(alpha: 0.7),
            ),
          ),

          const SizedBox(width: ACUISpacing.md),

          // Navigation buttons
          _buildPageButton(
            icon: '‹',
            enabled: _currentPage > 0,
            onTap: () => _handlePageChange(_currentPage - 1),
            theme: theme,
          ),
          const SizedBox(width: ACUISpacing.xs),
          _buildPageButton(
            icon: '›',
            enabled: _currentPage < _totalPages - 1,
            onTap: () => _handlePageChange(_currentPage + 1),
            theme: theme,
          ),
        ],
      ),
    );
  }

  Widget _buildPageSizeDropdown(ACUIThemeData theme) {
    return GestureDetector(
      onTap: () => _showPageSizeMenu(theme),
      child: Container(
        padding: const EdgeInsets.symmetric(
          horizontal: ACUISpacing.sm,
          vertical: ACUISpacing.xs,
        ),
        decoration: BoxDecoration(
          border: Border.all(color: theme.borderColor),
          borderRadius: BorderRadius.circular(ACUIBorderRadius.sm),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              '$_currentPageSize',
              style: ACUITextStyles.bodyMedium.copyWith(color: theme.textColor),
            ),
            const SizedBox(width: ACUISpacing.xs),
            Text(
              '▼',
              style: TextStyle(
                fontSize: 10,
                color: theme.textColor.withValues(alpha: 0.5),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showPageSizeMenu(ACUIThemeData theme) {
    final RenderBox button = context.findRenderObject() as RenderBox;
    final RenderBox overlay =
        Overlay.of(context).context.findRenderObject() as RenderBox;
    final Offset offset = button.localToGlobal(Offset.zero, ancestor: overlay);

    showGeneralDialog(
      context: context,
      barrierColor: const Color(0x00000000),
      barrierDismissible: true,
      barrierLabel: 'Page size menu',
      pageBuilder: (context, animation, secondaryAnimation) {
        return Stack(
          children: [
            GestureDetector(
              onTap: () => Navigator.pop(context),
              child: Container(color: const Color(0x00000000)),
            ),
            Positioned(
              left: offset.dx,
              bottom: overlay.size.height - offset.dy,
              child: Container(
                decoration: BoxDecoration(
                  color: theme.surfaceColor,
                  borderRadius: BorderRadius.circular(ACUIBorderRadius.sm),
                  border: Border.all(color: theme.borderColor),
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: widget.pageSizeOptions.map((size) {
                    return GestureDetector(
                      onTap: () {
                        Navigator.pop(context);
                        _handlePageSizeChange(size);
                      },
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: ACUISpacing.md,
                          vertical: ACUISpacing.sm,
                        ),
                        child: Text(
                          '$size',
                          style: ACUITextStyles.bodyMedium.copyWith(
                            color: theme.textColor,
                            fontWeight: size == _currentPageSize
                                ? FontWeight.w600
                                : FontWeight.normal,
                          ),
                        ),
                      ),
                    );
                  }).toList(),
                ),
              ),
            ),
          ],
        );
      },
    );
  }

  Widget _buildPageButton({
    required String icon,
    required bool enabled,
    required VoidCallback onTap,
    required ACUIThemeData theme,
  }) {
    return GestureDetector(
      onTap: enabled ? onTap : null,
      child: Container(
        width: 32,
        height: 32,
        decoration: BoxDecoration(
          color: enabled
              ? theme.surfaceColor
              : theme.backgroundColor.withValues(alpha: 0.5),
          borderRadius: BorderRadius.circular(ACUIBorderRadius.sm),
          border: Border.all(
            color: enabled
                ? theme.borderColor
                : theme.borderColor.withValues(alpha: 0.3),
          ),
        ),
        child: Center(
          child: Text(
            icon,
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: enabled
                  ? theme.textColor
                  : theme.textColor.withValues(alpha: 0.3),
            ),
          ),
        ),
      ),
    );
  }
}
