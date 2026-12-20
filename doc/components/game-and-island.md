# Game · Island

Playful, island-themed components. Their artwork is drawn with custom
`CustomPainter`s (no emoji or icon fonts), so they stay crisp, themeable and
independent of Material.

## ACUIBellCounter

Currency display with optional bell icon, comma-separated number formatting
and smooth count animation (`easeOutCubic`) whenever `amount` changes.

```dart
ACUIBellCounter(amount: 45000)
```

| Property | Type | Default | Description |
| --- | --- | --- | --- |
| `amount` | `int` | — | Bell count to display. Required. |
| `animated` | `bool` | `true` | Animates changes to `amount`. |
| `showIcon` | `bool` | `true` | Shows the painted bell icon. |
| `duration` | `Duration` | `1000ms` | Count animation duration. |
| `color` | `Color?` | theme warning | Bell icon and text color. |
| `backgroundColor` | `Color?` | surface | Container background. |
| `padding` | `EdgeInsets` | `all: ACUISpacing.md` | Inner padding. |

## ACUIWeatherWidget

Flat weather card with painted condition glyph, temperature, condition name
and optional location/details.

```dart
const ACUIWeatherWidget(
  condition: WeatherCondition.sunny,
  temperature: 24,
  location: 'Island North',
  showDetails: true,
)
```

| Property | Type | Default | Description |
| --- | --- | --- | --- |
| `condition` | `WeatherCondition` | — | `sunny`, `cloudy`, `rainy`, `snowy` or `clear`. Required. |
| `temperature` | `int` | — | Temperature in degrees. Required. |
| `location` | `String?` | — | Optional location label. |
| `showDetails` | `bool` | `true` | Shows condition label and details. |
| `backgroundColor` | `Color?` | theme | Card color override. |

## ACUISeasonalBanner

Flat tinted card with a painted seasonal motif, season title and optional
message with contrast-aware text.

```dart
const ACUISeasonalBanner(
  season: Season.autumn,
  message: 'Acorns and mushrooms are in season.',
)
```

| Property | Type | Default | Description |
| --- | --- | --- | --- |
| `season` | `Season` | — | `spring`, `summer`, `autumn` or `winter`. Required. |
| `message` | `String?` | — | Optional supporting copy. |
| `showIcon` | `bool` | `true` | Draws the seasonal motif. |

## ACUIVillagerCard

Villager profile card with island palette badge, painted portrait placeholder
(or custom `photo`), personality label, species/catchphrase bubble and optional
favorite marker.

```dart
ACUIVillagerCard(
  name: 'Raymond',
  personality: VillagerPersonality.smug,
  species: 'Cat',
  catchphrase: 'Crisp!',
  isFavorite: true,
  onTap: () {},
)
```

| Property | Type | Default | Description |
| --- | --- | --- | --- |
| `name` | `String` | — | Villager name. Required. |
| `personality` | `VillagerPersonality` | — | `lazy`, `jock`, `cranky`, `smug`, `normal`, `peppy`, `snooty` or `sisterly`. Required. |
| `species` | `String?` | — | Optional species label. |
| `photo` | `Widget?` | — | Custom portrait; otherwise a painted face placeholder. |
| `catchphrase` | `String?` | — | Speech bubble text. |
| `isFavorite` | `bool` | `false` | Shows the favorite star marker. |
| `onTap` | `VoidCallback?` | — | Tap callback. |

## ACUIFossilDisplay

Fossil display tile for museum donations with painted bone placeholder
artwork, optional custom icon, size control and a donated check badge.

```dart
ACUIFossilDisplay(
  name: 'T. rex skull',
  isDonated: true,
  onTap: () {},
)
```

| Property | Type | Default | Description |
| --- | --- | --- | --- |
| `name` | `String` | — | Fossil name. Required. |
| `isDonated` | `bool` | — | Shows the donated check badge. Required. |
| `icon` | `Widget?` | — | Replaces the painted bone artwork. |
| `onTap` | `VoidCallback?` | — | Tap callback. |
| `size` | `double` | `100` | Tile size. |

## ACUIFruitCounter

Harvest counter for five fruit types with painted fruit artwork, quantity and
optional increment/decrement controls.

```dart
ACUIFruitCounter(
  fruitType: FruitType.apple,
  count: 12,
  onIncrement: () {},
  onDecrement: () {},
)
```

| Property | Type | Default | Description |
| --- | --- | --- | --- |
| `fruitType` | `FruitType` | — | `apple`, `orange`, `pear`, `peach` or `cherry`. Required. |
| `count` | `int` | — | Current quantity. Required. |
| `onIncrement` | `VoidCallback?` | — | Called when tapping `+`. |
| `onDecrement` | `VoidCallback?` | — | Called when tapping `−`. |
| `showControls` | `bool` | `true` | Shows the increment/decrement buttons. |

## ACUICatalogCard

Catalog card with painted placeholder artwork (or custom `image`), price in
Bells, optional category label, owned check badge and tap handling.

```dart
ACUICatalogCard(
  name: 'Log bench',
  price: 2640,
  category: 'Furniture',
  isOwned: true,
  onTap: () {},
)
```

| Property | Type | Default | Description |
| --- | --- | --- | --- |
| `name` | `String` | — | Item name. Required. |
| `price` | `int` | — | Price in Bells. Required. |
| `image` | `Widget?` | — | Custom artwork; defaults to the painted package placeholder. |
| `isOwned` | `bool` | `false` | Displays the owned check badge. |
| `category` | `String?` | — | Optional category label. |
| `onTap` | `VoidCallback?` | — | Tap callback. |
| `backgroundColor`, `ownedBadgeColor` | `Color?` | theme | Color overrides. |

## ACUIMessageBottle

Message-in-a-bottle card with painted bottle and note artwork. Tap to open
(or let the parent control `isOpened`) and read the message inside.

```dart
ACUIMessageBottle(
  message: 'Meet me at the pier at sunset.',
  author: 'A secret admirer',
  onOpen: () {},
)
```

| Property | Type | Default | Description |
| --- | --- | --- | --- |
| `message` | `String` | — | Note text shown when opened. Required. |
| `author` | `String?` | — | Optional author line. |
| `isOpened` | `bool` | `false` | Controlled opened state. |
| `onOpen` | `VoidCallback?` | — | Called when the bottle is opened. |

## ACUINookPhone

Flat NookPhone shell with painted status indicators, app grid, home bar and
keyboard/screen-reader-friendly app tiles.

```dart
ACUINookPhone(
  apps: const [
    ACUINookPhoneApp(id: 'camera', name: 'Camera', icon: 'C'),
    ACUINookPhoneApp(id: 'diary', name: 'Diary', icon: 'D', badge: 2),
  ],
  onAppTap: (app) {},
)
```

| Property (`ACUINookPhone`) | Type | Default | Description |
| --- | --- | --- | --- |
| `apps` | `List<ACUINookPhoneApp>` | — | App tiles. Required. |
| `onAppTap` | `ValueChanged<ACUINookPhoneApp>?` | — | Tap callback. |
| `columns` | `int` | `4` | Grid columns. |

**App model:** `ACUINookPhoneApp({required id, required name, required
String icon, color, badge})`. The package paints the phone chrome; `icon` is a
short caller-supplied glyph/string.

## ACUIProgressTracker

Collection progress card with title, optional caller-supplied glyph, a
contrast-aware percentage pill and a labeled progress bar.

```dart
const ACUIProgressTracker(
  title: 'Critterpedia',
  current: 42,
  total: 80,
  showPercentage: true,
)
```

| Property | Type | Default | Description |
| --- | --- | --- | --- |
| `title` | `String` | — | Card title. Required. |
| `current`, `total` | `int` | — | Completed and total counts. Required. |
| `icon` | `String?` | — | Optional legacy leading glyph string. |
| `showPercentage` | `bool` | `true` | Displays the percentage pill. |
| `color` | `Color?` | theme primary | Progress fill color. |

## ACUIAchievementBadge

Flat Nook Miles–style achievement card with painted medal/lock glyph, tier
coloring, progress bar, optional reward and tap support.

```dart
ACUIAchievementBadge(
  title: 'Fossil Fanatic',
  description: 'Donate 20 fossils to the museum.',
  tier: AchievementTier.gold,
  progress: 12,
  maxProgress: 20,
  reward: 500,
  isUnlocked: false,
  onTap: () {},
)
```

| Property | Type | Default | Description |
| --- | --- | --- | --- |
| `title`, `description` | `String` | — | Badge copy. Required. |
| `tier` | `AchievementTier` | `bronze` | `bronze`, `silver`, `gold` or `platinum`. |
| `progress`, `maxProgress` | `int?` | — | Progress bar values. |
| `isUnlocked` | `bool` | `false` | Shows unlocked medal instead of lock. |
| `reward` | `int?` | — | Optional Bell reward. |
| `onTap` | `VoidCallback?` | — | Makes the card tappable with button semantics. |

## ACUIInventoryGrid

Pocket-style inventory grid with item slots, selection, quantity badges,
empty slot placeholders and tap/long-press callbacks. Null entries in `items`
render as empty slots.

```dart
ACUIInventoryGrid(
  columns: 5,
  selectedIndex: 0,
  items: const [
    ACUIInventoryItem(id: 'apple', name: 'Apple', quantity: 3),
    ACUIInventoryItem(id: 'rod', name: 'Fishing rod'),
    null,
  ],
  onItemTap: (index) {},
  onItemLongPress: (index) {},
)
```

| Property (`ACUIInventoryGrid`) | Type | Default | Description |
| --- | --- | --- | --- |
| `items` | `List<ACUIInventoryItem?>` | — | Slots; `null` is an empty slot. Required. |
| `columns` | `int` | `10` | Number of columns. |
| `onItemTap` | `ValueChanged<int>?` | — | Tap callback with slot index. |
| `onItemLongPress` | `ValueChanged<int>?` | — | Long-press callback with slot index. |
| `emptySlotColor`, `itemSlotColor` | `Color?` | theme | Slot colors. |
| `selectedIndex` | `int?` | — | Highlights the selected slot. |

**Item model:** `ACUIInventoryItem({required id, required name, icon,
quantity = 1, color})`.

## ACUIReactionWheel

Circular reaction picker with a painted center smiley and accessible reaction
buttons arranged around it. Selecting a reaction animates and reports it via
`onReactionSelected`.

```dart
ACUIReactionWheel(
  reactions: const [
    ACUIReaction(id: 'joy', emoji: 'J', label: 'Joy'),
    ACUIReaction(id: 'wow', emoji: 'W', label: 'Wow'),
    ACUIReaction(id: 'heart', emoji: 'H', label: 'Love'),
  ],
  onReactionSelected: (reaction) {},
)
```

| Property | Type | Default | Description |
| --- | --- | --- | --- |
| `reactions` | `List<ACUIReaction>` | — | Reactions around the wheel. Required. |
| `onReactionSelected` | `ValueChanged<ACUIReaction>?` | — | Selection callback. |
| `size` | `double` | `280` | Overall wheel diameter. |
| `centerSize` | `double` | `80` | Center hub diameter. |

**Reaction model:** `ACUIReaction({required id, required String emoji,
label})` — `emoji` is a caller-supplied short glyph string; the center and
chrome are custom painted.
