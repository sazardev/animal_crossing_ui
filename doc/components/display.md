# Display

Surfaces, typography, tags, collections and data tables for presenting
content.

## ACUICard

Cream parchment card with 20px corners, warm brown text, optional island
palette tint, pattern polish, dashed outline and hover lift.

```dart
ACUICard(
  variant: ACUICardVariant.standard,
  islandColor: ACUIIslandColor.appTeal,
  hoverable: true,
  onTap: () {},
  child: const Text('Island project'),
)
```

| Property | Type | Default | Description |
| --- | --- | --- | --- |
| `child` | `Widget` | — | Card content. Required. |
| `padding` | `EdgeInsets` | `horizontal: 24, vertical: 16` | Inner padding. |
| `color` | `Color?` | variant | Background override. |
| `borderColor` | `Color?` | variant | Border override. |
| `borderRadius` | `double` | `ACUIBorderRadius.card` | Corner radius. |
| `width`, `height` | `double?` | — | Explicit size. |
| `variant` | `ACUICardVariant` | `standard` | `standard`, `dashed` or `pattern`. |
| `islandColor` | `ACUIIslandColor?` | — | Tints the surface/border from the island palette. |
| `hoverable` | `bool` | `false` | Adds hover lift/feedback. |
| `onTap` | `VoidCallback?` | — | Makes the card tappable with semantics. |

**Variants:** `standard` cream surface, `dashed` placeholder outline,
`pattern` polka-dot pattern with tinted border.

## ACUITitle

900-weight display title rendered as a swallowtail ribbon, layered paper or
folded-corner tab.

```dart
const ACUITitle(
  'Island Guide',
  size: ACUITitleSize.large,
  variant: ACUITitleVariant.ribbon,
)
```

| Property | Type | Default | Description |
| --- | --- | --- | --- |
| `title` | `String` | — | Title text (positional). Required. |
| `size` | `ACUITitleSize` | `middle` | `small` (14px), `middle` (20px), `large` (28px). |
| `variant` | `ACUITitleVariant` | `ribbon` | `ribbon`, `layer` or `tab`. |
| `islandColor` | `ACUIIslandColor?` | — | Shared palette tint. |
| `frontColor`, `backColor`, `foldColor`, `textColor` | `Color?` | palette | Per-layer color overrides. |

## ACUITag

Pill-shaped tag in the shared 12-color island palette with solid, outlined,
dashed and soft variants, optional leading widget, close button and tap
handling.

```dart
ACUITag(
  label: const Text('Fishing'),
  variant: ACUITagVariant.soft,
  size: ACUITagSize.medium,
  islandColor: ACUIIslandColor.appTeal,
  closable: true,
  onClose: () {},
)
```

| Property | Type | Default | Description |
| --- | --- | --- | --- |
| `label` | `Widget` | — | Tag content. Required. |
| `variant` | `ACUITagVariant` | `soft` | `solid`, `outlined`, `dashed` or `soft`. |
| `size` | `ACUITagSize` | `medium` | `small` (24px), `medium` (32px), `large` (40px) height. |
| `islandColor` | `ACUIIslandColor?` | — | Shared palette color. |
| `closable` | `bool` | `false` | Shows the close button. |
| `onClose` | `VoidCallback?` | — | Close button callback. |
| `onTap` | `VoidCallback?` | — | Makes the tag interactive with keyboard support. |
| `disabled` | `bool` | `false` | Disables interaction and dims the tag. |
| `backgroundColor`, `textColor`, `borderColor` | `Color?` | theme | Color overrides. |
| `leading` | `Widget?` | — | Optional leading icon/widget. |

## ACUIChip

Legacy chip wrapper backed by `ACUITag`. All historical parameters remain
supported; new code can use `ACUITag` directly.

```dart
ACUIChip(
  label: const Text('Apple'),
  onDeleted: () {},
)
```

| Property | Type | Default | Description |
| --- | --- | --- | --- |
| `label` | `Widget` | — | Chip content. Required. |
| `onDeleted` | `VoidCallback?` | — | When set, shows the close button (`closable`). |
| `backgroundColor`, `textColor`, `deleteIconColor` | `Color?` | theme | Color overrides. |
| `padding` | `EdgeInsets?` | — | Legacy padding hook. |
| `variant`, `size`, `islandColor`, `onTap` | `ACUITagVariant`, `ACUITagSize`, `ACUIIslandColor?`, `VoidCallback?` | `soft`, `medium`, —, — | Forwarded to `ACUITag`. |

## ACUIBadge

Circular or pill count badge anchored to a child's top-right corner, or
rendered standalone. Supports notification dots and island palette colors.

```dart
ACUIBadge(
  label: '3',
  islandColor: ACUIIslandColor.appRed,
  child: const ACUIAvatar(child: Text('TN')),
)
```

| Property | Type | Default | Description |
| --- | --- | --- | --- |
| `child` | `Widget?` | — | Wrapped widget; omit when `standalone` is `true`. |
| `label` | `String?` | — | Badge text; replace with a dot via `isDot`. |
| `badgeColor`, `textColor` | `Color?` | reference | Color overrides. |
| `offset` | `Offset` | `Offset.zero` | Additional translation. |
| `showBadge` | `bool` | `true` | Hides the badge while keeping the child. |
| `islandColor` | `ACUIIslandColor?` | — | Shared palette color. |
| `size` | `ACUIBadgeSize` | `medium` | `small` (16px) or `medium` (20px); dot is 10px. |
| `isDot` | `bool` | `false` | Plain notification dot without text. |
| `standalone` | `bool` | `false` | Renders just the indicator without ring/shadow. |
| `semanticLabel` | `String?` | — | Accessibility label announced for the badge. |

## ACUIAvatar

Circular or square avatar with image, custom child or placeholder surface, a
2px cream sticker ring when using placeholders and optional semantics.

```dart
ACUIAvatar(
  image: const AssetImage('assets/tom_nook.png'),
  radius: 24,
  semanticLabel: 'Tom Nook',
)

ACUIAvatar(
  child: const Text('TN'),
  shape: ACUIAvatarShape.square,
)
```

| Property | Type | Default | Description |
| --- | --- | --- | --- |
| `child` | `Widget?` | — | Placeholder content (for example initials). |
| `backgroundColor`, `foregroundColor` | `Color?` | theme primary | Placeholder colors. |
| `radius` | `double` | `20.0` | Radius; total size is `radius * 2`. |
| `image` | `ImageProvider?` | — | Cover image; takes precedence over `child`. |
| `shape` | `ACUIAvatarShape` | `circle` | `circle` or `square` (8px radius). |
| `semanticLabel` | `String?` | — | Announces the avatar as an image with this label. |

## ACUIDivider

Decorative horizontal divider with reference styles: dashed brown, thin
hairline, fine hairline, yellow wave and teal squiggle.

```dart
const ACUIDivider(style: ACUIDividerStyle.waveYellow)
```

| Property | Type | Default | Description |
| --- | --- | --- | --- |
| `color` | `Color?` | style | Color override. |
| `thickness` | `double?` | style | Stroke thickness override. |
| `indent`, `endIndent` | `double` | `0.0` | Leading/trailing insets. |
| `height` | `double?` | style | Total layout height. |
| `style` | `ACUIDividerStyle` | `dashedBrown` | `dashedBrown`, `thin`, `hairline`, `waveYellow`, `squiggle`. |

### ACUIVerticalDivider

Vertical counterpart of `ACUIDivider` for rows and toolbars.

| Property | Type | Default | Description |
| --- | --- | --- | --- |
| `color` | `Color?` | theme border | Line color. |
| `thickness` | `double` | `2.0` | Line thickness. |
| `indent`, `endIndent` | `double` | `0.0` | Top/bottom insets. |
| `width` | `double?` | `thickness` | Total layout width. |

## ACUIContainer

Lightweight styled box around Flutter's `Container` with ACUI defaults
(surface color and rounded corners). Use it when `ACUICard` is heavier than
needed or when you need direct layout control.

```dart
ACUIContainer(
  padding: const EdgeInsets.all(ACUISpacing.md),
  alignment: Alignment.center,
  child: const Text('Plain surface'),
)
```

| Property | Type | Default | Description |
| --- | --- | --- | --- |
| `child` | `Widget?` | — | Box content. |
| `width`, `height` | `double?` | — | Explicit size. |
| `padding`, `margin` | `EdgeInsetsGeometry?` | — | Spacing. |
| `color` | `Color?` | theme content | Background color. |
| `borderRadius` | `double?` | ACUI radius | Corner radius. |
| `alignment` | `AlignmentGeometry?` | — | Child alignment. |

## ACUISection

Labeled content section with bold title, optional description, trailing action
and automatic vertical spacing. Ideal for settings pages and forms.

```dart
ACUISection(
  title: 'Account',
  description: 'Your profile information',
  action: ACUIButton(
    variant: ACUIButtonVariant.link,
    onPressed: () {},
    child: const Text('Edit'),
  ),
  content: const ACUITextField(placeholder: 'Username'),
)
```

| Property | Type | Default | Description |
| --- | --- | --- | --- |
| `title` | `String` | — | Section heading. Required. |
| `content` | `Widget` | — | Section body. Required. |
| `description` | `String?` | — | Subtitle below the title. |
| `action` | `Widget?` | — | Trailing widget next to the title. |
| `padding` | `EdgeInsetsGeometry?` | `vertical: 16` | Outer padding. |

## ACUIListView and ACUIListViewBuilder

Scrollable vertical or horizontal lists with automatic spacing. Use
`ACUIListView` for a known small set of children and `ACUIListViewBuilder`
(`ListView.separated`) for long, lazily built lists.

```dart
ACUIListView(
  scrollDirection: Axis.horizontal,
  spacing: ACUISpacing.sm,
  children: const [ACUITag(label: Text('Fishing')), ACUITag(label: Text('Bugs'))],
)

ACUIListViewBuilder(
  itemCount: items.length,
  spacing: ACUISpacing.sm,
  itemBuilder: (context, index) => ACUIListTile(title: Text(items[index])),
)
```

| Property | `ACUIListView` | `ACUIListViewBuilder` |
| --- | --- | --- |
| Required | `children` | `itemCount`, `itemBuilder` |
| `spacing` | `double` — default `ACUISpacing.xs` | same |
| `padding` | `EdgeInsets` — default `EdgeInsets.zero` | same |
| `scrollDirection` | `Axis` — default `vertical` | same |

**Tip:** give the list bounded height when used inside a `Column`, or expand
it inside a `Scaffold`/`Expanded`.

## ACUIGridView and ACUIGridViewBuilder

Scrollable grid with configurable columns, spacing and child aspect ratio.
`ACUIGridView` accepts children; `ACUIGridViewBuilder` accepts `itemCount`
and `itemBuilder`.

```dart
ACUIGridView(
  crossAxisCount: 2,
  mainAxisSpacing: ACUISpacing.md,
  crossAxisSpacing: ACUISpacing.md,
  childAspectRatio: 1.4,
  children: const [
    ACUICard(child: Center(child: Text('Apple'))),
    ACUICard(child: Center(child: Text('Pear'))),
  ],
)
```

| Property | Type | Default | Description |
| --- | --- | --- | --- |
| `children` / `itemCount` + `itemBuilder` | `List<Widget>` / `int` + `IndexedWidgetBuilder` | — | Grid content (required per variant). |
| `crossAxisCount` | `int` | `2` | Number of columns. |
| `mainAxisSpacing`, `crossAxisSpacing` | `double` | `ACUISpacing.md` | Row/column gaps. |
| `padding` | `EdgeInsets` | `EdgeInsets.zero` | Outer padding. |
| `childAspectRatio` | `double` | `1.0` | Width/height ratio of each tile. |

## ACUIListTile

Tappable list row with leading, title, subtitle, trailing, hover tint, soft
blue selected state, keyboard activation and clear semantics.

```dart
ACUIListTile(
  leading: const ACUIAvatar(child: Text('TN')),
  title: const Text('Tom Nook'),
  subtitle: const Text('Island representative'),
  trailing: const ACUIBadge(label: '2', standalone: true),
  selected: true,
  onTap: () {},
)
```

| Property | Type | Default | Description |
| --- | --- | --- | --- |
| `leading`, `title`, `subtitle`, `trailing` | `Widget?` | — | Row slots. |
| `onTap` | `VoidCallback?` | — | Tap callback; omit for a non-interactive row. |
| `padding` | `EdgeInsets` | `horizontal: 16, vertical: 12` | Inner padding. |
| `backgroundColor`, `selectedColor` | `Color?` | theme | Surface overrides. |
| `selected` | `bool` | `false` | Applies the soft blue selection state. |
| `enabled` | `bool` | `true` | Dims the row and disables interaction when `false`. |

## ACUIExpansionPanel

Accordion panel with cream surface, teal rotating caret and a 300ms reveal.
Supports disabled state, initial expansion and change callbacks.

```dart
ACUIExpansionPanel(
  title: 'Museum donations',
  subtitle: '12 of 40 fossils',
  initiallyExpanded: true,
  onExpansionChanged: (expanded) {},
  content: const Text('Fossil details...'),
)
```

| Property | Type | Default | Description |
| --- | --- | --- | --- |
| `title` | `String` | — | Header title. Required. |
| `content` | `Widget` | — | Collapsible body. Required. |
| `subtitle` | `String?` | — | Optional supporting text. |
| `initiallyExpanded` | `bool` | `false` | Starts expanded. |
| `onExpansionChanged` | `ValueChanged<bool>?` | — | Called with the new expanded state. |
| `margin` | `EdgeInsets` | `bottom: 12` | Outer margin. |
| `enabled` | `bool` | `true` | Disables toggling when `false`. |

**Accessibility:** header is focusable, toggles with Enter/Space, exposes
expanded/collapsed semantics and a visible focus ring.

## ACUITable

Ledger-style data table with headers, sortable columns, custom cells and
optional row taps. For pagination, search and selection use `ACUIDataTable`.

```dart
ACUITable<Villager>(
  columns: [
    const ACUITableColumn<Villager>(key: 'name', label: 'Name', sortable: true),
    ACUITableColumn<Villager>(
      key: 'personality',
      label: 'Personality',
      cellBuilder: (v) => ACUITag(label: Text(v.personality.name)),
    ),
  ],
  rows: villagers,
  rowBuilder: (row, column) => switch (column.key) {
    'name' => row.name,
    _ => '',
  },
  onSort: (key, direction) {},
  showBorder: true,
)
```

| Property | Type | Default | Description |
| --- | --- | --- | --- |
| `columns` | `List<ACUITableColumn<T>>` | — | Column definitions. Required. |
| `rows` | `List<T>` | — | Row data. Required. |
| `rowBuilder` | `String Function(T row, ACUITableColumn<T> column)` | — | Default cell text per row/column. Required. |
| `onRowTap` | `void Function(T row)?` | — | Row tap callback. |
| `onSort` | `void Function(String columnKey, ACUITableSortDirection direction)?` | — | Sort callback; enables sortable headers. |
| `sortColumnKey`, `sortDirection` | `String?`, `ACUITableSortDirection?` | — | Current sort indicator. |
| `striped` | `bool` | `true` | Alternating row backgrounds. |
| `showHeader` | `bool` | `true` | Renders the header row. |
| `headerColor`, `rowColor`, `alternateRowColor`, `borderColor` | `Color?` | theme | Color overrides. |
| `padding` | `EdgeInsets` | `horizontal: 20, vertical: 14` | Cell padding. |
| `headerPadding` | `EdgeInsets?` | derived from `padding` | Header cell padding. |
| `rowHeight`, `headerHeight` | `double?`, `double` | —, `54.0` | Row/header heights. |
| `emptyWidget` | `Widget?` | — | Rendered when `rows` is empty. |
| `borderRadius` | `double?` | `ACUIBorderRadius.table` | Outer corner radius. |
| `showBorder` | `bool` | `false` | Draws an outer border. |

**Column model:** `ACUITableColumn<T>({required key, required label, width,
flex = 1, alignment = start, sortable = false, cellBuilder, headerBuilder,
comparator})`. `ACUITableColumnAlignment` supports `start`, `center` and
`end`; `ACUITableSortDirection` supports `ascending` and `descending`.

**Utilities:** `ACUITableUtils` provides static `sort`, `sortBy`, `filter`,
`search`, `paginate`, `pageCount`, `groupBy`, `count`, `distinct` and
`process` helpers (the last returns `ACUITableProcessResult<T>` with `items`,
`totalItems`, `filteredItems`, `currentPage`, `pageSize` and `totalPages`).
`ACUITableColumnBuilder<T>` offers a fluent `.add(...)`, `.addCustom(...)`,
`.addActions(...)` and `.build()` API.

**Responsiveness:** the table scrolls horizontally on narrow screens.

## ACUIDataTable

Enhanced `ACUITable` with pagination, search, row selection, bulk actions and
sorting. Generic over the row type `T`.

```dart
ACUIDataTable<Villager>(
  columns: [
    const ACUITableColumn<Villager>(key: 'name', label: 'Name', sortable: true),
    ACUITableColumn<Villager>(
      key: 'species',
      label: 'Species',
      cellBuilder: (v) => Text(v.species),
    ),
  ],
  rows: villagers,
  rowBuilder: (row, column) => row.name,
  searchable: true,
  searchFilter: (row, query) =>
      row.name.toLowerCase().contains(query.toLowerCase()),
  selectable: true,
  onSelectionChanged: (rows) {},
  onPageChanged: (page, pageSize) {},
  onSort: (key, direction) {},
)
```

| Property | Type | Default | Description |
| --- | --- | --- | --- |
| `columns`, `rows`, `rowBuilder` | same as `ACUITable` | — | Core data configuration. Required. |
| `onRowTap`, `onSort`, `sortColumnKey`, `sortDirection` | same as `ACUITable` | — | Interaction and sorting. |
| `striped`, `showHeader`, `headerColor`, `rowColor`, `alternateRowColor`, `borderColor`, `padding`, `rowHeight`, `headerHeight`, `emptyWidget` | same as `ACUITable` | — | Visual configuration. |
| `paginated` | `bool` | `true` | Enables client-side pagination. |
| `pageSize` | `int` | `10` | Initial rows per page. |
| `pageSizeOptions` | `List<int>` | `[5, 10, 25, 50]` | Page-size selector options. |
| `onPageChanged` | `void Function(int page, int pageSize)?` | — | Page/page-size change callback. |
| `searchable` | `bool` | `true` | Shows the search bar. |
| `searchHint` | `String` | `'Search...'` | Search placeholder. |
| `searchFilter` | `bool Function(T row, String query)?` | — | Client-side row filter. |
| `onSearch` | `void Function(String query)?` | — | Search query callback. |
| `selectable` | `bool` | `false` | Adds row checkboxes. |
| `multiSelect` | `bool` | `true` | Allows multiple selected rows; `false` selects one. |
| `selectedRows` | `List<T>` | `const []` | Controlled selected rows. |
| `onSelectionChanged` | `void Function(List<T> selected)?` | — | Selection callback. |
| `bulkActions` | `List<Widget>` | `const []` | Actions shown in the toolbar when rows are selected. |
| `toolbarPadding` | `EdgeInsets` | `all: ACUISpacing.md` | Toolbar padding. |
| `showRowCount` | `bool` | `true` | Shows the row count in the toolbar. |

**Note:** selection compares rows by identity/equality in a `Set<T>`, so
reuse the same row objects and make `T` implement `==`/`hashCode` when needed.

## ACUISkeleton and ACUISkeletonText

Warm cream loading placeholders with a soft shimmer sweep. `ACUISkeleton`
renders a block or circle; `ACUISkeletonText` stacks multiple text lines with
a shorter last line.

```dart
const Column(
  crossAxisAlignment: CrossAxisAlignment.start,
  children: [
    ACUISkeleton(width: 120, height: 120, borderRadius: 20),
    SizedBox(height: 12),
    ACUISkeletonText(lines: 3),
  ],
)
```

| Property (`ACUISkeleton`) | Type | Default | Description |
| --- | --- | --- | --- |
| `width` | `double` | `double.infinity` | Placeholder width. |
| `height` | `double` | `16` | Placeholder height. |
| `borderRadius` | `double` | `12` | Corner radius for blocks. |
| `circle` | `bool` | `false` | Renders a circle (for example an avatar). |
| `baseColor`, `highlightColor` | `Color?` | reference | Shimmer colors. |

| Property (`ACUISkeletonText`) | Type | Default | Description |
| --- | --- | --- | --- |
| `lines` | `int` | `3` | Number of lines. |
| `lineHeight` | `double` | `12` | Height of each line. |
| `spacing` | `double` | `10` | Gap between lines. |
| `lastLineWidthFactor` | `double` | `0.6` | Width fraction of the final line. |

**Accessibility:** skeletons are excluded from semantics (decorative).

## ACUIEmptyState

Friendly empty placeholder with optional icon, title, description, dashed card
wrapper and primary action button.

```dart
ACUIEmptyState(
  title: 'No fossils yet',
  message: 'Donate fossils to Blathers to start your museum collection.',
  actionLabel: 'Visit museum',
  action: () {},
  bordered: true,
)
```

| Property | Type | Default | Description |
| --- | --- | --- | --- |
| `message` | `String` | — | Main description. Required. |
| `title` | `String?` | — | Optional heading. |
| `icon` | `Widget?` | — | Artwork/icon shown above the text. |
| `action` | `VoidCallback?` | — | Primary action callback. |
| `actionLabel` | `String?` | — | Label for the action button; required to show it. |
| `bordered` | `bool` | `false` | Wraps the state in a dashed card. |
| `size` | `ACUIEmptyStateSize` | `medium` | `small`, `medium` or `large`. |
