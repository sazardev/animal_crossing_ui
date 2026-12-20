# Navigation & Pickers

Tab bars, app bars, drawers, menus, screen scaffolds and date/time pickers.

## ACUITabBar

Rounded parchment tab bar with a light header strip and compact pill tabs.
The active tab is a teal pill with cream text and a filled dot; inactive tabs
show an outlined dot. Supports icons, hover states, keyboard focus rings and
optional container/shadow.

```dart
ACUITabBar(
  tabs: const ['Overview', 'Items', 'Villagers'],
  currentIndex: _index,
  onTabSelected: (index) => setState(() => _index = index),
)
```

| Property | Type | Default | Description |
| --- | --- | --- | --- |
| `tabs` | `List<String>` | — | Tab labels. Required. |
| `currentIndex` | `int` | — | Selected tab index. Required. |
| `onTabSelected` | `ValueChanged<int>` | — | Selection callback. Required. |
| `icons` | `List<Widget?>?` | — | Optional leading icons aligned with `tabs`. |
| `backgroundColor`, `selectedColor`, `unselectedColor` | `Color?` | theme | Color overrides. |
| `showContainer` | `bool` | `true` | Renders the outer parchment container. |
| `activeShadow` | `bool` | `true` | Adds the soft shadow under the active pill. |

## ACUITabView

Page switcher for tab content. Uses an `IndexedStack` so every child keeps
its state and plays a gentle 4px lift + fade (250ms) whenever
`currentIndex` changes.

```dart
ACUITabView(
  currentIndex: _index,
  children: const [
    Text('Overview content'),
    Text('Items content'),
    Text('Villagers content'),
  ],
)
```

| Property | Type | Default | Description |
| --- | --- | --- | --- |
| `children` | `List<Widget>` | — | One page per tab. Required. |
| `currentIndex` | `int` | — | Index of the visible page. Required. |

## ACUIAppBar

Application bar with cream parchment surface, 2px bottom hairline, bold
20px title, rounded leading slot and hoverable action items. Text contrast is
computed against the background.

```dart
ACUIAppBar(
  title: const Text('Island Guide'),
  leading: ACUIButton(
    variant: ACUIButtonVariant.text,
    onPressed: () {},
    child: const Text('Back'),
  ),
  actions: [
    ACUIButton(
      variant: ACUIButtonVariant.text,
      onPressed: () {},
      child: const Text('Save'),
    ),
  ],
)
```

| Property | Type | Default | Description |
| --- | --- | --- | --- |
| `leading` | `Widget?` | — | Left slot (menu/back control). |
| `title` | `Widget?` | — | Center/start title widget. |
| `actions` | `List<Widget>` | `const []` | Trailing action widgets. |
| `backgroundColor`, `borderColor` | `Color?` | theme | Surface/border overrides. |
| `height` | `double` | `56.0` | Bar height. |
| `padding` | `EdgeInsets` | `horizontal: 16` | Horizontal padding. |
| `centerTitle` | `bool` | `false` | Centers the title. |

## ACUIBottomNavigationBar

Bottom navigation bar with pill-shaped selected items, optional icons and
labels, hover feedback and keyboard/semantics support.

```dart
ACUIBottomNavigationBar(
  currentIndex: _tab,
  onTap: (index) => setState(() => _tab = index),
  items: const [
    ACUIBottomNavigationBarItem(label: 'Today'),
    ACUIBottomNavigationBarItem(label: 'Map'),
    ACUIBottomNavigationBarItem(label: 'Settings'),
  ],
)
```

| Property | Type | Default | Description |
| --- | --- | --- | --- |
| `items` | `List<ACUIBottomNavigationBarItem>` | — | Destination items. Required. |
| `currentIndex` | `int` | — | Selected index. Required. |
| `onTap` | `ValueChanged<int>` | — | Tap callback. Required. |
| `backgroundColor`, `selectedColor`, `unselectedColor` | `Color?` | theme | Color overrides. |
| `height` | `double` | `68` | Bar height. |

**Item model:** `ACUIBottomNavigationBarItem({icon, label})` — both optional
widgets/strings; supply at least one.

## ACUIDrawer, ACUIDrawerHeader and showACUIDrawer

Cream parchment sidebar with rounded right corners, optional header/footer,
sections of items and divider control. `showACUIDrawer` slides a drawer in
from the left over a soft scrim.

```dart
ACUIDrawer(
  header: const ACUIDrawerHeader(child: Text('Island Menu')),
  sections: [
    ACUIDrawerSection(
      title: 'Main',
      items: [
        ACUIDrawerItem(title: 'Home', isSelected: true, onTap: () {}),
        ACUIDrawerItem(title: 'Villagers', onTap: () {}),
      ],
    ),
  ],
  footer: const Padding(
    padding: EdgeInsets.all(16),
    child: Text('Version 0.8.0'),
  ),
  elevation: 12,
)

showACUIDrawer(context: context, drawer: myDrawer);
```

| Property (`ACUIDrawer`) | Type | Default | Description |
| --- | --- | --- | --- |
| `header` | `Widget?` | — | Top area (usually `ACUIDrawerHeader`). |
| `sections` | `List<ACUIDrawerSection>` | `const []` | Grouped drawer items. |
| `footer` | `Widget?` | — | Bottom area. |
| `width` | `double` | `280` | Drawer width. |
| `backgroundColor` | `Color?` | theme content | Panel color. |
| `elevation` | `double` | `0` | Adds a soft right shadow when greater than 0. |

`ACUIDrawerHeader` accepts `child`, `decoration`, `padding` and `margin`.

**Models:** `ACUIDrawerSection({required items, title, showDivider = true})`
and `ACUIDrawerItem({required title, subtitle, leading, trailing, onTap,
isSelected = false})`. Items support hover and keyboard activation.
`showACUIDrawer({required context, required drawer, barrierDismissible =
true, barrierColor})` returns `Future<void>`.

## ACUINavigationDrawer and ACUINavigationDrawerItem

Sidebar navigation drawer with a scrollable children area, soft blue selected
state and hover tint. Unlike `ACUIDrawer`, it takes arbitrary widgets.

```dart
ACUINavigationDrawer(
  header: const Padding(
    padding: EdgeInsets.all(16),
    child: Text('Island Menu'),
  ),
  footer: const Padding(
    padding: EdgeInsets.all(16),
    child: Text('v0.8.0'),
  ),
  children: [
    ACUINavigationDrawerItem(label: 'Home', selected: true, onTap: () {}),
    ACUINavigationDrawerItem(label: 'Projects', onTap: () {}),
  ],
)
```

| Property (`ACUINavigationDrawer`) | Type | Default | Description |
| --- | --- | --- | --- |
| `children` | `List<Widget>` | — | Scrollable navigation rows. Required. |
| `header`, `footer` | `Widget?` | — | Optional top/bottom areas. |
| `backgroundColor` | `Color?` | theme content | Panel color. |
| `width` | `double` | `280` | Drawer width. |

`ACUINavigationDrawerItem({required label, required onTap, icon, selected =
false})` renders a focusable, keyboard-activatable row with optional icon.

## ACUIMenu and showACUIMenu

Floating cream context menu positioned at an offset, with hover highlighting,
keyboard activation (Enter/Space), Escape to dismiss and backdrop dismissal.
Use `showACUIMenu<T>` to open it as a route and receive the selected value.

```dart
final action = await showACUIMenu<String>(
  context: context,
  position: const Offset(40, 80),
  items: const [
    ACUIMenuItem(label: 'Copy', value: 'copy'),
    ACUIMenuItem(label: 'Paste', value: 'paste'),
    ACUIMenuItem(label: 'Delete', value: 'delete'),
  ],
);
```

| API | Signature |
| --- | --- |
| `showACUIMenu<T>` | `Future<T?> showACUIMenu<T>({required BuildContext context, required List<ACUIMenuItem<T>> items, required Offset position})` |
| `ACUIMenu<T>` | `ACUIMenu({required items, required position})` — renders the floating menu in place. |
| `ACUIMenuItem<T>` | `ACUIMenuItem({required String label, required T value, VoidCallback? onTap, Widget? leading, Widget? trailing})` |

**Accessibility:** each row is a semantic button, Escape closes the menu and
the route dismisses on outside taps.

## ACUIScaffold

Complete screen layouts with ten built-in architectures, optional app bar,
drawer overlay and bottom navigation bar. Automatically adapts to mobile,
tablet and desktop breakpoints and wires the drawer menu button into the
default app bar.

```dart
ACUIScaffold(
  type: ACUIScaffoldType.withDrawer,
  title: 'Home',
  drawer: ACUIDrawer(
    sections: [
      ACUIDrawerSection(
        items: [
          ACUIDrawerItem(title: 'Home', isSelected: true, onTap: () {}),
          ACUIDrawerItem(title: 'Settings', onTap: () {}),
        ],
      ),
    ],
  ),
  bottomNavigationBar: ACUIBottomNavigationBar(
    currentIndex: _tab,
    onTap: (index) => setState(() => _tab = index),
    items: const [
      ACUIBottomNavigationBarItem(label: 'Home'),
      ACUIBottomNavigationBarItem(label: 'Map'),
    ],
  ),
  child: const Center(child: Text('Welcome to your island')),
)
```

### Layout types

| `ACUIScaffoldType` | Content | Behavior |
| --- | --- | --- |
| `simple` | `child` or `children` | Single scrollable column. Good for about pages and articles. |
| `withDrawer` | `child` or `children` | Same as simple plus an overlay `drawer` opened by the app bar menu button. |
| `dashboard` | `children` | Wrapping grid of equal-width cards; columns adapt (desktop 4, tablet 3, mobile 2) or use `dashboardColumns`. |
| `form` | `child` or `children` | Centered `ACUICard` constrained to `formMaxWidth` (default 500) with `formPadding`. |
| `list` | `children` | Lazy `ListView.separated` with spacing between rows. |
| `split` | `sidebarContent` + `child`/`children` | Desktop two-column layout with fixed-width sidebar; collapses to the simple layout on mobile. |
| `gallery` | `children` | Lazy `GridView.builder`; columns adapt (desktop 5, tablet 4, mobile 3) or use `galleryColumns`. |
| `chat` | `children` + optional builders | Reverse-ordered message list with optional `chatHeaderBuilder` above and `chatInputBuilder` below. |
| `feed` | `children` | `ListView.separated` feed; invokes `feedLoadMoreCallback` as the end nears. |
| `settings` | `children` | Single scrollable column with bottom spacing between sections. |

### Common properties

| Property | Type | Default | Description |
| --- | --- | --- | --- |
| `type` | `ACUIScaffoldType` | — | Layout architecture. Required. |
| `title` | `String?` | — | Default app bar title when no custom `appBar` is given. |
| `appBar` | `Widget?` | — | Custom app bar replacing the generated `ACUIAppBar`. |
| `drawer` | `Widget?` | — | Drawer shown by `withDrawer` and its default menu button. |
| `bottomNavigationBar` | `Widget?` | — | Fixed bottom bar. |
| `children` | `List<Widget>` | `const []` | Layout content for list/grid/feed/chat layouts. |
| `child` | `Widget?` | — | Single content widget for simple/form/split layouts. |
| `floatingActionButton` | `Widget?` | — | Positioned at the bottom-right of the content area. |
| `backgroundColor`, `padding` | `Color?`, `EdgeInsets?` | theme, `all: ACUISpacing.lg` | Screen surface and content padding. |
| `showAppBar`, `centerTitle` | `bool` | `true`, `true` | App bar visibility and title alignment. |
| `leading`, `actions` | `Widget?`, `List<Widget>` | —, `const []` | App bar leading/actions. |
| `onDrawerChanged` | `ValueChanged<bool>?` | — | Called when the overlay drawer opens/closes. |
| `drawerWidth` | `double?` | — | Optional drawer width override. |

**Type-specific properties:** `dashboardColumns`, `dashboardSpacing`,
`sidebarWidth`, `sidebarContent`, `galleryColumns`, `gallerySpacing`,
`galleryAspectRatio`, `formMaxWidth`, `formPadding`, `chatInputBuilder`,
`chatHeaderBuilder`, `feedRefreshCallback` and `feedLoadMoreCallback`.

## ACUIDatePicker and showACUIDatePicker

Cream parchment date picker dialog with month navigation, circular day
selection, disabled out-of-range days and Cancel/Confirm actions. The helper
returns the selected `DateTime`, or `null` when cancelled/dismissed.

```dart
final date = await showACUIDatePicker(
  context: context,
  initialDate: DateTime.now(),
  firstDate: DateTime(2020),
  lastDate: DateTime(2030),
);
```

| Property (`ACUIDatePicker`) | Type | Default | Description |
| --- | --- | --- | --- |
| `initialDate` | `DateTime` | — | Initially selected date. Required. |
| `firstDate`, `lastDate` | `DateTime` | — | Selectable bounds. Required when using the widget directly. |

`showACUIDatePicker({required context, required initialDate, firstDate,
lastDate})` defaults the bounds to 1900 and 2100.

## ACUITimePicker and showACUITimePicker

Cream parchment time picker with hour/minute stepper columns, an AM/PM pill
(or 24-hour format) and Cancel/Confirm actions. The helper returns a
`TimeOfDay`, or `null` when cancelled/dismissed.

```dart
final time = await showACUITimePicker(
  context: context,
  initialTime: const TimeOfDay(hour: 9, minute: 30),
  use24HourFormat: true,
);
```

| Property (`ACUITimePicker`) | Type | Default | Description |
| --- | --- | --- | --- |
| `initialTime` | `TimeOfDay` | — | Initially selected time. Required. |
| `use24HourFormat` | `bool` | `false` | Uses 00–23 hours instead of AM/PM. |

**Model:** `TimeOfDay({required int hour, required int minute})` is the
package's own value object returned by the picker (no Material import needed).
`showACUITimePicker({required context, required initialTime,
use24HourFormat = false})` opens the modal.
