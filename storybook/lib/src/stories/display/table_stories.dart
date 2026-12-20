import 'package:animal_crossing_ui/animal_crossing_ui.dart';
import 'package:flutter/widgets.dart';
import 'package:widgetbook/widgetbook.dart';

import '../../storybook_canvas.dart';
import '../../storybook_icons.dart';

const _dataColumns = <ACUITableColumn<Map<String, String>>>[
  ACUITableColumn(key: 'name', label: 'Item', sortable: true, flex: 2),
  ACUITableColumn(key: 'category', label: 'Category', sortable: true),
  ACUITableColumn(
    key: 'price',
    label: 'Price',
    sortable: true,
    alignment: ACUITableColumnAlignment.end,
  ),
];

final _allItems = <Map<String, String>>[
  for (var i = 0; i < 12; i++)
    {
      'name': [
        'Apple',
        'Pear',
        'Peach',
        'Cherry',
        'Orange',
        'Wooden chair',
        'Shell stool',
        'Bamboo bench',
        'Iron table',
        'Fruit basket',
        'Garden wagon',
        'Log stakes',
      ][i],
      'category': i < 5 ? 'Fruit' : 'Furniture',
      'price': '${((i + 1) * 120) % 2400 + 100}',
    },
];

String _dataCell(
  Map<String, String> row,
  ACUITableColumn<Map<String, String>> column,
) {
  return row[column.key] ?? '';
}

WidgetbookComponent buildDataTableStories() {
  return WidgetbookComponent(
    name: 'ACUIDataTable',
    useCases: [
      WidgetbookUseCase(
        name: 'Playground',
        builder: (context) {
          final paginated = context.knobs.boolean(
            label: 'Paginated',
            initialValue: true,
          );
          final searchable = context.knobs.boolean(
            label: 'Searchable',
            initialValue: true,
          );
          final selectable = context.knobs.boolean(
            label: 'Selectable',
            initialValue: true,
          );
          final multiSelect = context.knobs.boolean(
            label: 'Multi select',
            initialValue: true,
          );
          final striped = context.knobs.boolean(
            label: 'Striped',
            initialValue: true,
          );
          final showHeader = context.knobs.boolean(
            label: 'Show header',
            initialValue: true,
          );
          final showRowCount = context.knobs.boolean(
            label: 'Show row count',
            initialValue: true,
          );
          final withBulkActions = context.knobs.boolean(
            label: 'Bulk actions',
            initialValue: true,
          );
          return StoryCanvas(
            maxWidth: 900,
            child: _DataTablePlayground(
              paginated: paginated,
              searchable: searchable,
              selectable: selectable,
              multiSelect: multiSelect,
              striped: striped,
              showHeader: showHeader,
              showRowCount: showRowCount,
              withBulkActions: withBulkActions,
            ),
          );
        },
      ),
      WidgetbookUseCase(
        name: 'Empty',
        builder: (context) {
          return StoryCanvas(
            maxWidth: 900,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              mainAxisSize: MainAxisSize.min,
              children: [
                ACUIDataTable<Map<String, String>>(
                  columns: _dataColumns,
                  rows: const [],
                  rowBuilder: _dataCell,
                  searchable: false,
                  paginated: false,
                  selectable: false,
                  showRowCount: false,
                  emptyWidget: const ACUIEmptyState(
                    size: ACUIEmptyStateSize.small,
                    title: 'Nothing in storage',
                    message:
                        'Buy furniture at Nook’s Cranny to fill the catalog.',
                    icon: ACUIIcon(StoryIcons.search, size: 48),
                  ),
                ),
                const SizedBox(height: 16),
                const StoryCaption(
                  'Pass emptyWidget to replace the default built-in empty '
                  'state.',
                ),
              ],
            ),
          );
        },
      ),
      WidgetbookUseCase(
        name: 'States',
        builder: (context) {
          return StoryCanvas(
            maxWidth: 900,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              mainAxisSize: MainAxisSize.min,
              children: [
                StorySection(
                  label: 'BUILT-IN EMPTY STATE',
                  child: ACUIDataTable<Map<String, String>>(
                    columns: _dataColumns,
                    rows: const [],
                    rowBuilder: _dataCell,
                    searchable: false,
                    paginated: false,
                    selectable: false,
                    showRowCount: false,
                  ),
                ),
                StorySection(
                  label: 'SINGLE SELECT · COMPACT · NO HEADER BORDERS',
                  child: ACUIDataTable<Map<String, String>>(
                    columns: _dataColumns,
                    rows: _allItems.take(4).toList(),
                    rowBuilder: _dataCell,
                    searchable: false,
                    paginated: false,
                    selectable: true,
                    multiSelect: false,
                    striped: false,
                    showRowCount: false,
                    pageSize: 4,
                  ),
                ),
                StorySection(
                  label: 'NO HEADER · CUSTOM STRIPES OFF',
                  child: ACUIDataTable<Map<String, String>>(
                    columns: _dataColumns,
                    rows: _allItems.take(3).toList(),
                    rowBuilder: _dataCell,
                    searchable: false,
                    paginated: false,
                    selectable: false,
                    showHeader: false,
                    striped: false,
                    showRowCount: false,
                    pageSize: 3,
                  ),
                ),
              ],
            ),
          );
        },
      ),
    ],
  );
}

class _DataTablePlayground extends StatefulWidget {
  const _DataTablePlayground({
    required this.paginated,
    required this.searchable,
    required this.selectable,
    required this.multiSelect,
    required this.striped,
    required this.showHeader,
    required this.showRowCount,
    required this.withBulkActions,
  });

  final bool paginated;
  final bool searchable;
  final bool selectable;
  final bool multiSelect;
  final bool striped;
  final bool showHeader;
  final bool showRowCount;
  final bool withBulkActions;

  @override
  State<_DataTablePlayground> createState() => _DataTablePlaygroundState();
}

class _DataTablePlaygroundState extends State<_DataTablePlayground> {
  List<Map<String, String>> _selectedRows = const [];
  String? _sortKey;
  ACUITableSortDirection _sortDirection = ACUITableSortDirection.ascending;
  String? _lastEvent;
  int _bulkActions = 0;

  List<Map<String, String>> get _sortedRows {
    final rows = List<Map<String, String>>.of(_allItems);
    final key = _sortKey;
    if (key == null) return rows;
    rows.sort((a, b) {
      if (key == 'price') {
        final left = int.tryParse(a[key] ?? '') ?? 0;
        final right = int.tryParse(b[key] ?? '') ?? 0;
        final comparison = left.compareTo(right);
        return _sortDirection == ACUITableSortDirection.ascending
            ? comparison
            : -comparison;
      }
      final comparison = (a[key] ?? '').compareTo(b[key] ?? '');
      return _sortDirection == ACUITableSortDirection.ascending
          ? comparison
          : -comparison;
    });
    return rows;
  }

  @override
  Widget build(BuildContext context) {
    final effectiveSelected = widget.selectable
        ? _selectedRows
        : const <Map<String, String>>[];
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      children: [
        ACUIDataTable<Map<String, String>>(
          columns: _dataColumns,
          rows: _sortedRows,
          rowBuilder: _dataCell,
          pageSize: 5,
          pageSizeOptions: const [3, 5, 10],
          paginated: widget.paginated,
          searchable: widget.searchable,
          searchHint: 'Search items...',
          searchFilter: (row, query) {
            final name = row['name']?.toLowerCase() ?? '';
            final category = row['category']?.toLowerCase() ?? '';
            final normalized = query.toLowerCase();
            return name.contains(normalized) || category.contains(normalized);
          },
          onSearch: (query) => setState(() {
            _lastEvent = query.isEmpty ? null : 'search "$query"';
          }),
          onPageChanged: (page, pageSize) => setState(() {
            _lastEvent = 'page ${page + 1} · $pageSize rows';
          }),
          sortColumnKey: _sortKey,
          sortDirection: _sortDirection,
          onSort: (key, direction) => setState(() {
            _sortKey = key;
            _sortDirection = direction;
            _lastEvent = 'sorted by $key (${direction.name})';
          }),
          onRowTap: (row) => setState(() {
            _lastEvent = 'tapped ${row['name']}';
          }),
          selectable: widget.selectable,
          multiSelect: widget.multiSelect,
          selectedRows: effectiveSelected,
          onSelectionChanged: (rows) => setState(() {
            _selectedRows = rows;
            _lastEvent = rows.isEmpty
                ? 'selection cleared'
                : '${rows.length} selected';
          }),
          bulkActions: widget.withBulkActions && widget.selectable
              ? [
                  ACUIButton(
                    size: ACUIButtonSize.small,
                    onPressed: () {
                      final count = _selectedRows.length;
                      setState(() {
                        _bulkActions += count;
                        _lastEvent = 'archived $count selected';
                        _selectedRows = const [];
                      });
                    },
                    child: const Text('Archive'),
                  ),
                ]
              : const [],
          showRowCount: widget.showRowCount,
          striped: widget.striped,
          showHeader: widget.showHeader,
        ),
        const SizedBox(height: 16),
        StoryCaption(
          _lastEvent == null
              ? 'Tap headers to sort, rows to select, or use the toolbar.'
              : 'Last event: $_lastEvent · bulk archived: $_bulkActions',
        ),
      ],
    );
  }
}
