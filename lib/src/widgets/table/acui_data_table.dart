import 'dart:math' as math;

import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';

import '../../core/acui_app.dart';
import '../../theme/acui_colors.dart';
import '../../theme/acui_motion.dart';
import '../../theme/acui_reference_tokens.dart';
import '../../theme/acui_spacing.dart';
import '../../theme/acui_text_styles.dart';
import '../../theme/acui_theme_data.dart';
import '../../utils/acui_border_radius.dart';
import '../../utils/acui_shadows.dart';
import '../checkbox/acui_checkbox.dart';
import '../common/acui_svg_icon.dart';
import '../empty_state/acui_empty_state.dart';
import '../search/acui_search_bar.dart';
import 'acui_table.dart';

part 'parts/data_table_grid.dart';
part 'parts/data_table_page_size.dart';
part 'parts/data_table_pagination.dart';
part 'parts/data_table_toolbar.dart';

/// An enhanced data table with pagination, search, selection, bulk actions
/// and sorting, built on [ACUITable].
///
/// Rows are compared by identity/equality in a set for selection, so reuse the
/// same row objects and implement `==`/`hashCode` when needed.
///
/// ```dart
/// ACUIDataTable<Villager>(
///   columns: [
///     const ACUITableColumn<Villager>(
///       key: 'name',
///       label: 'Name',
///       sortable: true,
///     ),
///   ],
///   rows: villagers,
///   rowBuilder: (row, column) => row.name,
///   searchable: true,
///   searchFilter: (row, query) =>
///       row.name.toLowerCase().contains(query.toLowerCase()),
///   selectable: true,
///   onSelectionChanged: (selected) {},
/// )
/// ```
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
    return _paginatedRows.every(_selectedRows.contains);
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
    widget.onPageChanged?.call(_currentPage, _currentPageSize);
  }

  void _handlePageChange(int page) {
    setState(() => _currentPage = page);
    widget.onPageChanged?.call(_currentPage, _currentPageSize);
  }

  void _handleSelectAll(bool? selected) {
    setState(() {
      if (selected ?? false) {
        _selectedRows.addAll(_paginatedRows);
      } else {
        _selectedRows.removeAll(_paginatedRows);
      }
    });
    widget.onSelectionChanged?.call(_selectedRows.toList());
  }

  void _handleRowSelect(T row, bool? selected) {
    setState(() {
      if (selected ?? false) {
        if (!widget.multiSelect) _selectedRows.clear();
        _selectedRows.add(row);
      } else {
        _selectedRows.remove(row);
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
        _DataTableToolbar(
          theme: theme,
          padding: widget.toolbarPadding,
          searchable: widget.searchable,
          searchController: _searchController,
          searchHint: widget.searchHint,
          onSearch: _handleSearch,
          selectedCount: _selectedRows.length,
          showRowCount: widget.showRowCount,
          rowCount: _filteredRows.length,
          bulkActions: widget.bulkActions,
        ),
        _buildTable(theme),
        if (widget.paginated) _buildPagination(theme),
      ],
    );
  }

  Widget _buildTable(ACUIThemeData theme) {
    return _DataTableGrid<T>(
      theme: theme,
      widget: widget,
      rows: _paginatedRows,
      allSelected: _allSelected,
      selectedRows: _selectedRows,
      searchQuery: _searchQuery,
      onSelectAll: _handleSelectAll,
      onRowSelect: _handleRowSelect,
    );
  }

  Widget _buildPagination(ACUIThemeData theme) {
    final startRow = _filteredRows.isEmpty
        ? 0
        : _currentPage * _currentPageSize + 1;
    final endRow = math.min(
      (_currentPage + 1) * _currentPageSize,
      _filteredRows.length,
    );
    return _DataTablePagination(
      theme: theme,
      padding: widget.toolbarPadding,
      startRow: startRow,
      endRow: endRow,
      totalRows: _filteredRows.length,
      currentPage: _currentPage,
      totalPages: _totalPages,
      pageSize: _currentPageSize,
      pageSizeOptions: widget.pageSizeOptions,
      onPageChanged: _handlePageChange,
      onPageSizeChanged: _handlePageSizeChange,
    );
  }
}
