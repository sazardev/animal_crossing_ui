import 'package:flutter/widgets.dart';
import 'package:animal_crossing_ui/animal_crossing_ui.dart';

/// Data Tables Page - Showcase ACUITable and ACUIDataTable components
class DataTablesPage extends StatefulWidget {
  const DataTablesPage({super.key});

  @override
  State<DataTablesPage> createState() => _DataTablesPageState();
}

class _DataTablesPageState extends State<DataTablesPage> {
  // Sample villager data
  final List<_Villager> _villagers = [
    _Villager('Raymond', 'Cat', 'Smug', 'Oct 1', true),
    _Villager('Marshal', 'Squirrel', 'Smug', 'Sep 29', true),
    _Villager('Ankha', 'Cat', 'Snooty', 'Sep 22', false),
    _Villager('Bob', 'Cat', 'Lazy', 'Jan 1', true),
    _Villager('Sherb', 'Goat', 'Lazy', 'Jan 18', true),
    _Villager('Judy', 'Cub', 'Snooty', 'Mar 10', false),
    _Villager('Dom', 'Sheep', 'Jock', 'Mar 18', true),
    _Villager('Audie', 'Wolf', 'Peppy', 'Aug 31', true),
    _Villager('Fauna', 'Deer', 'Normal', 'Mar 26', false),
    _Villager('Diana', 'Deer', 'Snooty', 'Jan 4', true),
    _Villager('Maple', 'Cub', 'Normal', 'Jun 15', true),
    _Villager('Molly', 'Duck', 'Normal', 'Mar 7', true),
    _Villager('Marina', 'Octopus', 'Normal', 'Jun 26', false),
    _Villager('Zucker', 'Octopus', 'Lazy', 'Mar 8', true),
    _Villager('Stitches', 'Cub', 'Lazy', 'Feb 10', true),
  ];

  // Sorting state
  String? _sortColumnKey;
  ACUITableSortDirection _sortDirection = ACUITableSortDirection.ascending;

  // Selection state for DataTable
  List<_Villager> _selectedVillagers = [];

  // Current example tab
  int _currentTab = 0;

  @override
  Widget build(BuildContext context) {
    final theme = ACUITheme.of(context);

    return SingleChildScrollView(
      padding: const EdgeInsets.all(ACUISpacing.lg),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Header
          Text(
            'Data Tables',
            style: ACUITextStyles.headlineMedium.copyWith(
              color: theme.textColor,
            ),
          ),
          const SizedBox(height: ACUISpacing.sm),
          Text(
            'Display and manage tabular data with sorting, pagination, and selection.',
            style: ACUITextStyles.bodyMedium.copyWith(
              color: theme.textColor.withValues(alpha: 0.7),
            ),
          ),

          const SizedBox(height: ACUISpacing.xl),

          // Tab selector
          ACUITabBar(
            tabs: const ['Basic Table', 'Data Table', 'Utilities'],
            currentIndex: _currentTab,
            onTabSelected: (index) => setState(() => _currentTab = index),
          ),

          const SizedBox(height: ACUISpacing.lg),

          // Content based on tab
          if (_currentTab == 0) _buildBasicTableExample(theme),
          if (_currentTab == 1) _buildDataTableExample(theme),
          if (_currentTab == 2) _buildUtilitiesExample(theme),
        ],
      ),
    );
  }

  Widget _buildBasicTableExample(ACUIThemeData theme) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        ACUISection(
          title: 'ACUITable',
          description: 'Simple table with sorting capabilities.',
          content: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Simple table
              ACUITable<_Villager>(
                columns: [
                  ACUITableColumn(key: 'name', label: 'Name', sortable: true),
                  ACUITableColumn(
                    key: 'species',
                    label: 'Species',
                    sortable: true,
                  ),
                  ACUITableColumn(key: 'personality', label: 'Personality'),
                  ACUITableColumn(
                    key: 'birthday',
                    label: 'Birthday',
                    alignment: ACUITableColumnAlignment.end,
                  ),
                ],
                rows: _getSortedVillagers(),
                rowBuilder: (villager, column) {
                  return switch (column.key) {
                    'name' => villager.name,
                    'species' => villager.species,
                    'personality' => villager.personality,
                    'birthday' => villager.birthday,
                    _ => '',
                  };
                },
                sortColumnKey: _sortColumnKey,
                sortDirection: _sortDirection,
                onSort: (key, direction) {
                  setState(() {
                    _sortColumnKey = key;
                    _sortDirection = direction;
                  });
                },
                onRowTap: (villager) {
                  _showVillagerInfo(villager, theme);
                },
              ),
            ],
          ),
        ),

        const SizedBox(height: ACUISpacing.xl),

        // Table with custom cells
        ACUISection(
          title: 'Custom Cell Builders',
          description:
              'Tables can have custom cell content like avatars, chips, and buttons.',
          content: ACUITable<_Villager>(
            columns: [
              ACUITableColumn(
                key: 'avatar',
                label: '',
                width: 60,
                cellBuilder: (v) => ACUIAvatar(
                  radius: 18,
                  backgroundColor: theme.primaryColor.withValues(alpha: 0.2),
                  child: Text(
                    _getSpeciesEmoji(v.species),
                    style: const TextStyle(fontSize: 18),
                  ),
                ),
              ),
              ACUITableColumn(
                key: 'name',
                label: 'Villager',
                flex: 2,
                cellBuilder: (v) => Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      v.name,
                      style: ACUITextStyles.bodyMedium.copyWith(
                        fontWeight: FontWeight.w600,
                        color: theme.textColor,
                      ),
                      overflow: TextOverflow.ellipsis,
                    ),
                    Text(
                      v.species,
                      style: ACUITextStyles.bodySmall.copyWith(
                        color: theme.textColor.withValues(alpha: 0.6),
                      ),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
              ACUITableColumn(
                key: 'personality',
                label: 'Personality',
                cellBuilder: (v) => FittedBox(
                  fit: BoxFit.scaleDown,
                  alignment: Alignment.centerLeft,
                  child: ACUIChip(
                    label: Text(v.personality),
                    backgroundColor: _getPersonalityColor(v.personality, theme),
                  ),
                ),
              ),
              ACUITableColumn(
                key: 'onIsland',
                label: 'Status',
                alignment: ACUITableColumnAlignment.center,
                cellBuilder: (v) => Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: ACUISpacing.sm,
                    vertical: ACUISpacing.xxs,
                  ),
                  decoration: BoxDecoration(
                    color: v.onIsland
                        ? const Color(0xFF4CAF50).withValues(alpha: 0.15)
                        : const Color(0xFFFF9800).withValues(alpha: 0.15),
                    borderRadius: BorderRadius.circular(ACUIBorderRadius.full),
                  ),
                  child: Text(
                    v.onIsland ? 'On Island' : 'Visiting',
                    style: ACUITextStyles.labelSmall.copyWith(
                      color: v.onIsland
                          ? const Color(0xFF4CAF50)
                          : const Color(0xFFFF9800),
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
            ],
            rows: _villagers.take(5).toList(),
            rowBuilder: (v, col) => '',
            rowHeight: 60,
          ),
        ),

        const SizedBox(height: ACUISpacing.lg),

        // Code example
        _buildCodeExample(theme, '''ACUITable<Villager>(
  columns: [
    ACUITableColumn(
      key: 'name',
      label: 'Name',
      sortable: true,
    ),
    ACUITableColumn(
      key: 'species',
      label: 'Species',
    ),
    ACUITableColumn(
      key: 'status',
      label: 'Status',
      cellBuilder: (v) => ACUIChip(label: v.status),
    ),
  ],
  rows: villagers,
  rowBuilder: (row, column) => row[column.key],
  onSort: (key, direction) => _handleSort(key, direction),
)'''),
      ],
    );
  }

  Widget _buildDataTableExample(ACUIThemeData theme) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        ACUISection(
          title: 'ACUIDataTable',
          description:
              'Advanced table with search, pagination, and row selection.',
          content: ACUIDataTable<_Villager>(
            columns: [
              ACUITableColumn(key: 'name', label: 'Name', sortable: true),
              ACUITableColumn(key: 'species', label: 'Species', sortable: true),
              ACUITableColumn(key: 'personality', label: 'Personality'),
              ACUITableColumn(
                key: 'birthday',
                label: 'Birthday',
                alignment: ACUITableColumnAlignment.end,
              ),
            ],
            rows: _villagers,
            rowBuilder: (villager, column) {
              return switch (column.key) {
                'name' => villager.name,
                'species' => villager.species,
                'personality' => villager.personality,
                'birthday' => villager.birthday,
                _ => '',
              };
            },
            searchable: true,
            searchHint: 'Search villagers...',
            searchFilter: (villager, query) {
              final q = query.toLowerCase();
              return villager.name.toLowerCase().contains(q) ||
                  villager.species.toLowerCase().contains(q) ||
                  villager.personality.toLowerCase().contains(q);
            },
            paginated: true,
            pageSize: 5,
            pageSizeOptions: const [5, 10, 15],
            selectable: true,
            selectedRows: _selectedVillagers,
            onSelectionChanged: (selected) {
              setState(() => _selectedVillagers = selected);
            },
            bulkActions: _selectedVillagers.isNotEmpty
                ? [
                    ACUIButton(
                      variant: ACUIButtonVariant.secondary,
                      size: ACUIButtonSize.small,
                      onPressed: () {
                        setState(() => _selectedVillagers = []);
                      },
                      child: const Text('Clear'),
                    ),
                    const SizedBox(width: ACUISpacing.sm),
                    ACUIButton(
                      variant: ACUIButtonVariant.primary,
                      size: ACUIButtonSize.small,
                      onPressed: () {
                        _showSelectedInfo(theme);
                      },
                      child: const Text('View Selected'),
                    ),
                  ]
                : [],
          ),
        ),

        const SizedBox(height: ACUISpacing.lg),

        // Code example
        _buildCodeExample(theme, '''ACUIDataTable<Villager>(
  columns: columns,
  rows: villagers,
  rowBuilder: (row, col) => row[col.key],
  
  // Search
  searchable: true,
  searchFilter: (row, query) => 
    row.name.contains(query),
  
  // Pagination
  paginated: true,
  pageSize: 10,
  
  // Selection
  selectable: true,
  onSelectionChanged: (selected) {
    setState(() => _selected = selected);
  },
  bulkActions: [
    ACUIButton(
      onPressed: () => deleteSelected(),
      child: Text('Delete'),
    ),
  ],
)'''),
      ],
    );
  }

  Widget _buildUtilitiesExample(ACUIThemeData theme) {
    // Process data using utilities
    final result = ACUITableUtils.process(
      _villagers,
      filter: (v) => v.onIsland,
      sortBy: (v) => v.name,
      sortDirection: ACUITableSortDirection.ascending,
      page: 0,
      pageSize: 5,
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        ACUISection(
          title: 'ACUITableUtils',
          description:
              'Utility functions for sorting, filtering, and pagination.',
          content: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Stats cards
              Row(
                children: [
                  Expanded(
                    child: _buildStatCard(
                      'Total',
                      '${result.totalItems}',
                      theme,
                    ),
                  ),
                  const SizedBox(width: ACUISpacing.md),
                  Expanded(
                    child: _buildStatCard(
                      'Filtered',
                      '${result.filteredItems}',
                      theme,
                    ),
                  ),
                  const SizedBox(width: ACUISpacing.md),
                  Expanded(
                    child: _buildStatCard(
                      'Pages',
                      '${result.totalPages}',
                      theme,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: ACUISpacing.lg),

              Text(
                'Filtered & Sorted Results (On Island only):',
                style: ACUITextStyles.labelLarge.copyWith(
                  color: theme.textColor,
                ),
              ),

              const SizedBox(height: ACUISpacing.sm),

              // Results table
              ACUITable<_Villager>(
                columns: [
                  ACUITableColumn(key: 'name', label: 'Name'),
                  ACUITableColumn(key: 'species', label: 'Species'),
                  ACUITableColumn(key: 'personality', label: 'Personality'),
                ],
                rows: result.items,
                rowBuilder: (v, col) => switch (col.key) {
                  'name' => v.name,
                  'species' => v.species,
                  'personality' => v.personality,
                  _ => '',
                },
              ),
            ],
          ),
        ),

        const SizedBox(height: ACUISpacing.lg),

        // Column builder example
        ACUISection(
          title: 'ACUITableColumnBuilder',
          description: 'Fluent API for building column configurations.',
          content: _buildCodeExample(theme, '''// Fluent column builder
final columns = ACUITableColumnBuilder<Villager>()
  .add(key: 'name', label: 'Name', sortable: true)
  .add(key: 'species', label: 'Species')
  .addCustom(
    key: 'status',
    label: 'Status',
    cellBuilder: (v) => ACUIChip(label: v.status),
  )
  .addActions(
    width: 100,
    builder: (v) => ACUIButton(
      onPressed: () => edit(v),
      child: Text('Edit'),
    ),
  )
  .build();

// Utility functions
final sorted = ACUITableUtils.sortBy(
  villagers,
  (v) => v.name,
  ACUITableSortDirection.ascending,
);

final filtered = ACUITableUtils.search(
  villagers,
  'cat',
  fieldExtractors: [
    (v) => v.name,
    (v) => v.species,
  ],
);

final result = ACUITableUtils.process(
  villagers,
  filter: (v) => v.onIsland,
  sortBy: (v) => v.name,
  sortDirection: ACUITableSortDirection.ascending,
  page: 0,
  pageSize: 10,
);
// result.items, result.totalPages, etc.'''),
        ),
      ],
    );
  }

  Widget _buildStatCard(String label, String value, ACUIThemeData theme) {
    return ACUICard(
      child: Column(
        children: [
          Text(
            value,
            style: ACUITextStyles.headlineMedium.copyWith(
              color: theme.primaryColor,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: ACUISpacing.xxs),
          Text(
            label,
            style: ACUITextStyles.bodySmall.copyWith(
              color: theme.textColor.withValues(alpha: 0.6),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCodeExample(ACUIThemeData theme, String code) {
    return ACUICard(
      color: theme.backgroundColor,
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Text(
          code,
          style: TextStyle(
            fontFamily: 'monospace',
            fontSize: 12,
            color: theme.textColor.withValues(alpha: 0.8),
          ),
        ),
      ),
    );
  }

  List<_Villager> _getSortedVillagers() {
    if (_sortColumnKey == null) return _villagers;

    return ACUITableUtils.sortBy(
      _villagers,
      (v) => switch (_sortColumnKey) {
        'name' => v.name,
        'species' => v.species,
        'personality' => v.personality,
        'birthday' => v.birthday,
        _ => v.name,
      },
      _sortDirection,
    );
  }

  String _getSpeciesEmoji(String species) {
    return switch (species) {
      'Cat' => '🐱',
      'Squirrel' => '🐿️',
      'Goat' => '🐐',
      'Cub' => '🧸',
      'Sheep' => '🐑',
      'Wolf' => '🐺',
      'Deer' => '🦌',
      'Duck' => '🦆',
      'Octopus' => '🐙',
      _ => '🏝️',
    };
  }

  Color _getPersonalityColor(String personality, ACUIThemeData theme) {
    return switch (personality) {
      'Smug' => const Color(0xFF9C27B0),
      'Snooty' => const Color(0xFFE91E63),
      'Lazy' => const Color(0xFF4CAF50),
      'Jock' => const Color(0xFFFF5722),
      'Peppy' => const Color(0xFFFFEB3B),
      'Normal' => const Color(0xFF2196F3),
      _ => theme.primaryColor,
    };
  }

  void _showVillagerInfo(_Villager villager, ACUIThemeData theme) {
    showACUIDialog(
      context: context,
      builder: (context) => ACUIDialog(
        title: Text(villager.name),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Species: ${villager.species}'),
            Text('Personality: ${villager.personality}'),
            Text('Birthday: ${villager.birthday}'),
            Text('Status: ${villager.onIsland ? "On Island" : "Visiting"}'),
          ],
        ),
        actions: [
          ACUIButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Close'),
          ),
        ],
      ),
    );
  }

  void _showSelectedInfo(ACUIThemeData theme) {
    showACUIDialog(
      context: context,
      builder: (context) => ACUIDialog(
        title: const Text('Selected Villagers'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: _selectedVillagers
              .map(
                (v) => Padding(
                  padding: const EdgeInsets.only(bottom: ACUISpacing.xs),
                  child: Text('${_getSpeciesEmoji(v.species)} ${v.name}'),
                ),
              )
              .toList(),
        ),
        actions: [
          ACUIButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Close'),
          ),
        ],
      ),
    );
  }
}

// Sample data model
class _Villager {
  const _Villager(
    this.name,
    this.species,
    this.personality,
    this.birthday,
    this.onIsland,
  );

  final String name;
  final String species;
  final String personality;
  final String birthday;
  final bool onIsland;
}
