part of '../acui_data_table.dart';

/// Builds the ACUITable with selection column and empty state.
class _DataTableGrid<T> extends StatelessWidget {
  const _DataTableGrid({
    required this.theme,
    required this.widget,
    required this.rows,
    required this.allSelected,
    required this.selectedRows,
    required this.searchQuery,
    required this.onSelectAll,
    required this.onRowSelect,
  });

  final ACUIThemeData theme;
  final ACUIDataTable<T> widget;
  final List<T> rows;
  final bool allSelected;
  final Set<T> selectedRows;
  final String searchQuery;
  final ValueChanged<bool?> onSelectAll;
  final void Function(T row, bool? selected) onRowSelect;

  @override
  Widget build(BuildContext context) {
    final columns = <ACUITableColumn<T>>[
      if (widget.selectable)
        ACUITableColumn<T>(
          key: '__select__',
          label: '',
          width: 48,
          headerBuilder: widget.multiSelect
              ? () => _DataTableCheckbox(
                  value: allSelected,
                  onChanged: onSelectAll,
                )
              : null,
          cellBuilder: (row) => _DataTableCheckbox(
            value: selectedRows.contains(row),
            onChanged: (value) => onRowSelect(row, value),
          ),
        ),
      ...widget.columns,
    ];

    return ACUITable<T>(
      columns: columns,
      rows: rows,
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
          ACUIEmptyState(
            size: ACUIEmptyStateSize.small,
            title: searchQuery.isNotEmpty
                ? 'No results found for "$searchQuery"'
                : 'No data available',
            message: 'Try adjusting your search or filters.',
          ),
    );
  }
}

class _DataTableCheckbox extends StatelessWidget {
  const _DataTableCheckbox({required this.value, required this.onChanged});

  final bool value;
  final ValueChanged<bool?> onChanged;

  @override
  Widget build(BuildContext context) {
    return ACUICheckbox(
      value: value,
      size: 20,
      showSplash: false,
      onChanged: onChanged,
    );
  }
}
