import 'package:animal_crossing_ui/animal_crossing_ui.dart';
import 'package:flutter/widgets.dart';
import 'package:widgetbook/widgetbook.dart';

import '../../storybook_canvas.dart';

WidgetbookComponent buildListTileStories() {
  return WidgetbookComponent(
    name: 'ACUIListTile',
    useCases: [
      WidgetbookUseCase(
        name: 'Playground',
        builder: (context) {
          final title = context.knobs.string(
            label: 'Title',
            initialValue: 'Isabelle',
          );
          final subtitle = context.knobs.string(
            label: 'Subtitle',
            initialValue: 'Island assistant',
          );
          final selected = context.knobs.boolean(
            label: 'Selected',
            initialValue: false,
          );
          final enabled = context.knobs.boolean(
            label: 'Enabled',
            initialValue: true,
          );
          final trailing = context.knobs.boolean(
            label: 'Trailing tag',
            initialValue: true,
          );
          final interactive = context.knobs.boolean(
            label: 'Tappable',
            initialValue: true,
          );
          return StoryCanvas(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 420),
              child: _ListTilePlayground(
                title: title,
                subtitle: subtitle,
                selected: selected,
                enabled: enabled,
                trailing: trailing,
                interactive: interactive,
              ),
            ),
          );
        },
      ),
      WidgetbookUseCase(
        name: 'Gallery',
        builder: (context) {
          return StoryCanvas(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 420),
              child: ACUICard(
                padding: const EdgeInsets.all(8),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    ACUIListTile(
                      leading: const ACUIAvatar(child: Text('I')),
                      title: const Text('Isabelle'),
                      subtitle: const Text('Island assistant'),
                      trailing: const ACUITag(
                        label: Text('New'),
                        size: ACUITagSize.small,
                      ),
                      onTap: () {},
                    ),
                    ACUIListTile(
                      leading: const ACUIAvatar(child: Text('T')),
                      title: const Text('Tom Nook'),
                      subtitle: const Text('Resident services'),
                      selected: true,
                      onTap: () {},
                    ),
                    const ACUIListTile(
                      leading: ACUIAvatar(child: Text('K')),
                      title: Text('K.K. Slider'),
                      subtitle: Text('Disabled row'),
                      enabled: false,
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    ],
  );
}

class _ListTilePlayground extends StatefulWidget {
  const _ListTilePlayground({
    required this.title,
    required this.subtitle,
    required this.selected,
    required this.enabled,
    required this.trailing,
    required this.interactive,
  });

  final String title;
  final String subtitle;
  final bool selected;
  final bool enabled;
  final bool trailing;
  final bool interactive;

  @override
  State<_ListTilePlayground> createState() => _ListTilePlaygroundState();
}

class _ListTilePlaygroundState extends State<_ListTilePlayground> {
  int _taps = 0;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        ACUICard(
          padding: const EdgeInsets.all(8),
          child: ACUIListTile(
            leading: const ACUIAvatar(child: Text('I')),
            title: Text(widget.title.isEmpty ? 'List tile' : widget.title),
            subtitle: widget.subtitle.isEmpty ? null : Text(widget.subtitle),
            trailing: widget.trailing
                ? const ACUITag(
                    label: Text('New'),
                    size: ACUITagSize.small,
                    islandColor: ACUIIslandColor.appTeal,
                  )
                : null,
            selected: widget.selected,
            enabled: widget.enabled,
            onTap: widget.enabled && widget.interactive
                ? () => setState(() => _taps++)
                : null,
          ),
        ),
        const SizedBox(height: 16),
        StoryCaption('List tile taps: $_taps'),
      ],
    );
  }
}

WidgetbookComponent buildExpansionPanelStories() {
  return WidgetbookComponent(
    name: 'ACUIExpansionPanel',
    useCases: [
      WidgetbookUseCase(
        name: 'Playground',
        builder: (context) {
          final title = context.knobs.string(
            label: 'Title',
            initialValue: 'Island upgrades',
          );
          final subtitle = context.knobs.string(
            label: 'Subtitle',
            initialValue: '3 projects',
          );
          final initiallyExpanded = context.knobs.boolean(
            label: 'Initially expanded',
            initialValue: true,
          );
          final enabled = context.knobs.boolean(
            label: 'Enabled',
            initialValue: true,
          );
          return StoryCanvas(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 480),
              child: ACUIExpansionPanel(
                key: ValueKey('$title|$initiallyExpanded'),
                title: title.isEmpty ? 'Expansion panel' : title,
                subtitle: subtitle.isEmpty ? null : subtitle,
                initiallyExpanded: initiallyExpanded,
                enabled: enabled,
                content: const Padding(
                  padding: EdgeInsets.fromLTRB(24, 0, 24, 20),
                  child: Text(
                    'Build bridges, inclines and shops to make your island '
                    'more charming.',
                  ),
                ),
              ),
            ),
          );
        },
      ),
    ],
  );
}

WidgetbookComponent buildTableStories() {
  return WidgetbookComponent(
    name: 'ACUITable',
    useCases: [
      WidgetbookUseCase(
        name: 'Playground',
        builder: (context) {
          return const StoryCanvas(child: _TablePlayground());
        },
      ),
    ],
  );
}

class _TablePlayground extends StatefulWidget {
  const _TablePlayground();

  @override
  State<_TablePlayground> createState() => _TablePlaygroundState();
}

class _TablePlaygroundState extends State<_TablePlayground> {
  static const _rows = <Map<String, String>>[
    {
      'name': 'Isabelle',
      'species': 'Dog',
      'personality': 'Normal',
      'birthday': 'Dec 20',
    },
    {
      'name': 'Tom Nook',
      'species': 'Raccoon',
      'personality': 'Cranky',
      'birthday': 'May 30',
    },
    {
      'name': 'K.K. Slider',
      'species': 'Dog',
      'personality': 'Smug',
      'birthday': 'Aug 17',
    },
    {
      'name': 'Celeste',
      'species': 'Owl',
      'personality': 'Snooty',
      'birthday': 'Sep 7',
    },
    {
      'name': 'Blathers',
      'species': 'Owl',
      'personality': 'Lazy',
      'birthday': 'Feb 24',
    },
  ];
  static const _columns = <ACUITableColumn<Map<String, String>>>[
    ACUITableColumn(key: 'name', label: 'Name', sortable: true, flex: 2),
    ACUITableColumn(key: 'species', label: 'Species'),
    ACUITableColumn(key: 'personality', label: 'Personality'),
    ACUITableColumn(
      key: 'birthday',
      label: 'Birthday',
      alignment: ACUITableColumnAlignment.end,
    ),
  ];

  String? _sortKey;
  ACUITableSortDirection _direction = ACUITableSortDirection.ascending;
  String? _tapped;

  List<Map<String, String>> get _sortedRows {
    final rows = List<Map<String, String>>.of(_rows);
    final key = _sortKey;
    if (key == null) return rows;
    rows.sort((a, b) {
      final comparison = (a[key] ?? '').compareTo(b[key] ?? '');
      return _direction == ACUITableSortDirection.ascending
          ? comparison
          : -comparison;
    });
    return rows;
  }

  void _handleSort(String key, ACUITableSortDirection direction) {
    setState(() {
      _sortKey = key;
      _direction = direction;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      children: [
        ACUITable<Map<String, String>>(
          columns: _columns,
          rows: _sortedRows,
          rowBuilder: (row, column) => row[column.key] ?? '',
          sortColumnKey: _sortKey,
          sortDirection: _direction,
          onSort: _handleSort,
          onRowTap: (row) => setState(() => _tapped = row['name']),
        ),
        const SizedBox(height: 16),
        StoryCaption(
          _tapped == null
              ? 'Tap a header to sort or a row to select it.'
              : 'Selected villager: $_tapped',
        ),
      ],
    );
  }
}

WidgetbookComponent buildDataTableStories() {
  return WidgetbookComponent(
    name: 'ACUIDataTable',
    useCases: [
      WidgetbookUseCase(
        name: 'Playground',
        builder: (context) {
          return StoryCanvas(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              mainAxisSize: MainAxisSize.min,
              children: const [
                _DataTableDemo(),
                SizedBox(height: 16),
                StoryCaption(
                  'Search filters the rows; pagination and selection are '
                  'built in.',
                ),
              ],
            ),
          );
        },
      ),
    ],
  );
}

class _DataTableDemo extends StatelessWidget {
  const _DataTableDemo();

  static const _columns = <ACUITableColumn<Map<String, String>>>[
    ACUITableColumn(key: 'name', label: 'Item', sortable: true, flex: 2),
    ACUITableColumn(key: 'category', label: 'Category'),
    ACUITableColumn(
      key: 'price',
      label: 'Price',
      alignment: ACUITableColumnAlignment.end,
    ),
  ];

  static final _rows = <Map<String, String>>[
    for (var i = 0; i < 23; i++)
      {
        'name': [
          'Apple',
          'Pear',
          'Peach',
          'Cherry',
          'Orange',
          'Wooden chair',
          'Shell stool',
        ][i % 7],
        'category': i.isEven ? 'Fruit' : 'Furniture',
        'price': '${((i + 1) * 120) % 2400 + 100}',
      },
  ];

  @override
  Widget build(BuildContext context) {
    return ACUIDataTable<Map<String, String>>(
      columns: _columns,
      rows: _rows,
      rowBuilder: (row, column) => row[column.key] ?? '',
      pageSize: 5,
      selectable: true,
      searchable: true,
      searchHint: 'Search items...',
      searchFilter: (row, query) {
        final name = row['name']?.toLowerCase() ?? '';
        return name.contains(query.toLowerCase());
      },
      onRowTap: (_) {},
    );
  }
}

WidgetbookComponent buildSkeletonStories() {
  return WidgetbookComponent(
    name: 'ACUISkeleton',
    useCases: [
      WidgetbookUseCase(
        name: 'Gallery',
        builder: (context) {
          return StoryCanvas(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                StorySection(
                  label: 'CARD PLACEHOLDER',
                  child: ConstrainedBox(
                    constraints: BoxConstraints(maxWidth: 420),
                    child: const ACUICard(
                      child: Row(
                        children: [
                          ACUISkeleton(width: 48, height: 48, circle: true),
                          SizedBox(width: 16),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                ACUISkeleton(width: 180, height: 16),
                                SizedBox(height: 10),
                                ACUISkeletonText(lines: 2),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                StorySection(
                  label: 'LINES',
                  child: ConstrainedBox(
                    constraints: BoxConstraints(maxWidth: 420),
                    child: const ACUISkeletonText(lines: 4),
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

WidgetbookComponent buildEmptyStateStories() {
  return WidgetbookComponent(
    name: 'ACUIEmptyState',
    useCases: [
      WidgetbookUseCase(
        name: 'Playground',
        builder: (context) {
          final title = context.knobs.string(
            label: 'Title',
            initialValue: 'No fossils yet',
          );
          final message = context.knobs.string(
            label: 'Message',
            initialValue:
                'Donate your first fossil to Blathers to start the '
                'museum collection.',
          );
          final size = context.knobs.object.dropdown<ACUIEmptyStateSize>(
            label: 'Size',
            options: ACUIEmptyStateSize.values,
            initialOption: ACUIEmptyStateSize.medium,
          );
          final bordered = context.knobs.boolean(
            label: 'Bordered',
            initialValue: false,
          );
          final showAction = context.knobs.boolean(
            label: 'Action button',
            initialValue: true,
          );
          return StoryCanvas(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 480),
              child: ACUIEmptyState(
                title: title.isEmpty ? null : title,
                message: message.isEmpty ? 'Nothing here yet.' : message,
                size: size,
                bordered: bordered,
                action: showAction ? () {} : null,
                actionLabel: showAction ? 'Donate fossil' : null,
              ),
            ),
          );
        },
      ),
    ],
  );
}
