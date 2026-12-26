import 'package:animal_crossing_ui/animal_crossing_ui.dart';
import 'package:flutter/widgets.dart';
import 'package:widgetbook/widgetbook.dart';

import '../../storybook_canvas.dart';
import '../../storybook_icons.dart';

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
          final showLeading = context.knobs.boolean(
            label: 'Show leading avatar',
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
                showLeading: showLeading,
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
                      trailing: const ACUIBadge(
                        label: '2',
                        size: ACUIBadgeSize.small,
                        standalone: true,
                      ),
                      onTap: () {},
                    ),
                    const ACUIListTile(
                      leading: ACUIAvatar(child: Text('K')),
                      title: Text('K.K. Slider'),
                      subtitle: Text('Disabled row'),
                      enabled: false,
                    ),
                    const ACUIListTile(
                      title: Text('No subtitle or leading'),
                      trailing: ACUIIcon(StoryIcons.check, size: 18),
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
    required this.showLeading,
    required this.trailing,
    required this.interactive,
  });

  final String title;
  final String subtitle;
  final bool selected;
  final bool enabled;
  final bool showLeading;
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
            leading: widget.showLeading
                ? const ACUIAvatar(child: Text('I'))
                : null,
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
              child: _ExpansionPanelPlayground(
                title: title,
                subtitle: subtitle,
                initiallyExpanded: initiallyExpanded,
                enabled: enabled,
              ),
            ),
          );
        },
      ),
      WidgetbookUseCase(
        name: 'States',
        builder: (context) {
          return StoryCanvas(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 480),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                mainAxisSize: MainAxisSize.min,
                children: const [
                  StorySection(
                    label: 'COLLAPSED',
                    child: ACUIExpansionPanel(
                      title: 'Island upgrades',
                      subtitle: '3 projects',
                      content: _ExpansionContent(),
                    ),
                  ),
                  StorySection(
                    label: 'EXPANDED',
                    child: ACUIExpansionPanel(
                      title: 'Museum donations',
                      subtitle: '42 of 80',
                      initiallyExpanded: true,
                      content: _ExpansionContent(),
                    ),
                  ),
                  StorySection(
                    label: 'DISABLED · NO SUBTITLE',
                    child: ACUIExpansionPanel(
                      title: 'Locked project',
                      enabled: false,
                      content: _ExpansionContent(),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    ],
  );
}

class _ExpansionContent extends StatelessWidget {
  const _ExpansionContent();

  @override
  Widget build(BuildContext context) {
    return const Padding(
      padding: EdgeInsets.fromLTRB(24, 0, 24, 20),
      child: Text(
        'Build bridges, inclines and shops to make your island more charming.',
      ),
    );
  }
}

class _ExpansionPanelPlayground extends StatefulWidget {
  const _ExpansionPanelPlayground({
    required this.title,
    required this.subtitle,
    required this.initiallyExpanded,
    required this.enabled,
  });

  final String title;
  final String subtitle;
  final bool initiallyExpanded;
  final bool enabled;

  @override
  State<_ExpansionPanelPlayground> createState() =>
      _ExpansionPanelPlaygroundState();
}

class _ExpansionPanelPlaygroundState extends State<_ExpansionPanelPlayground> {
  int _changes = 0;
  bool? _lastExpanded;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        ACUIExpansionPanel(
          key: ValueKey(
            '${widget.title}|${widget.subtitle}|'
            '${widget.initiallyExpanded}|${widget.enabled}',
          ),
          title: widget.title.isEmpty ? 'Expansion panel' : widget.title,
          subtitle: widget.subtitle.isEmpty ? null : widget.subtitle,
          initiallyExpanded: widget.initiallyExpanded,
          enabled: widget.enabled,
          onExpansionChanged: (expanded) {
            setState(() {
              _changes++;
              _lastExpanded = expanded;
            });
          },
          content: const _ExpansionContent(),
        ),
        const SizedBox(height: 12),
        StoryCaption(
          _lastExpanded == null
              ? 'Toggle the panel to track expansion callbacks.'
              : 'Expansion changes: $_changes · last: '
                    '${_lastExpanded! ? 'expanded' : 'collapsed'}',
        ),
      ],
    );
  }
}

const _tableRows = <Map<String, String>>[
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

const _tableColumns = <ACUITableColumn<Map<String, String>>>[
  ACUITableColumn(key: 'name', label: 'Name', sortable: true, flex: 2),
  ACUITableColumn(key: 'species', label: 'Species'),
  ACUITableColumn(key: 'personality', label: 'Personality', sortable: true),
  ACUITableColumn(
    key: 'birthday',
    label: 'Birthday',
    alignment: ACUITableColumnAlignment.end,
  ),
];

String _tableCell(
  Map<String, String> row,
  ACUITableColumn<Map<String, String>> column,
) => row[column.key] ?? '';

WidgetbookComponent buildTableStories() {
  return WidgetbookComponent(
    name: 'ACUITable',
    useCases: [
      WidgetbookUseCase(
        name: 'Playground',
        builder: (context) {
          final striped = context.knobs.boolean(
            label: 'Striped',
            initialValue: true,
          );
          final showHeader = context.knobs.boolean(
            label: 'Show header',
            initialValue: true,
          );
          final showBorder = context.knobs.boolean(
            label: 'Show border',
            initialValue: true,
          );
          final tappable = context.knobs.boolean(
            label: 'Rows tappable',
            initialValue: true,
          );
          return StoryCanvas(
            maxWidth: 900,
            child: _TablePlayground(
              striped: striped,
              showHeader: showHeader,
              showBorder: showBorder,
              tappable: tappable,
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
                  label: 'EMPTY STATE',
                  child: ACUITable<Map<String, String>>(
                    columns: _tableColumns,
                    rows: const [],
                    rowBuilder: _tableCell,
                    emptyWidget: const Padding(
                      padding: EdgeInsets.symmetric(vertical: 40),
                      child: ACUIEmptyState(
                        size: ACUIEmptyStateSize.small,
                        title: 'No villagers found',
                        message: 'Try another filter or add a resident.',
                      ),
                    ),
                  ),
                ),
                StorySection(
                  label: 'NO BORDER · NOT STRIPED · CUSTOM ALIGNMENT',
                  child: ACUITable<Map<String, String>>(
                    columns: const [
                      ACUITableColumn(key: 'name', label: 'Name', flex: 2),
                      ACUITableColumn(
                        key: 'species',
                        label: 'Species',
                        alignment: ACUITableColumnAlignment.center,
                      ),
                      ACUITableColumn(
                        key: 'birthday',
                        label: 'Birthday',
                        alignment: ACUITableColumnAlignment.end,
                      ),
                    ],
                    rows: _tableRows.take(3).toList(),
                    rowBuilder: _tableCell,
                    striped: false,
                    showBorder: false,
                    onRowTap: (_) {},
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

class _TablePlayground extends StatefulWidget {
  const _TablePlayground({
    required this.striped,
    required this.showHeader,
    required this.showBorder,
    required this.tappable,
  });

  final bool striped;
  final bool showHeader;
  final bool showBorder;
  final bool tappable;

  @override
  State<_TablePlayground> createState() => _TablePlaygroundState();
}

class _TablePlaygroundState extends State<_TablePlayground> {
  String? _sortKey;
  ACUITableSortDirection _direction = ACUITableSortDirection.ascending;
  String? _tapped;

  List<Map<String, String>> get _sortedRows {
    final rows = List<Map<String, String>>.of(_tableRows);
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
          columns: _tableColumns,
          rows: _sortedRows,
          rowBuilder: _tableCell,
          sortColumnKey: _sortKey,
          sortDirection: _direction,
          onSort: _handleSort,
          onRowTap: widget.tappable
              ? (row) => setState(() => _tapped = row['name'])
              : null,
          striped: widget.striped,
          showHeader: widget.showHeader,
          showBorder: widget.showBorder,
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
