# Shared primitives

Reusable building blocks exported for custom components and modals.

## ACUIHoverBuilder

Reusable hover-state builder that centralizes `MouseRegion` boilerplate and
keeps hover state local to the hoverable subtree.

```dart
ACUIHoverBuilder(
  onHoverChanged: (hovered) {},
  builder: (context, hovered) => Text(hovered ? 'Hovering' : 'Idle'),
)
```

| Property | Type | Default | Description |
| --- | --- | --- | --- |
| `builder` | `Widget Function(BuildContext context, bool hovered)` | — | Builds content from hover state. Required. |
| `cursor` | `MouseCursor` | `SystemMouseCursors.click` | Cursor shown while hovering. |
| `enabled` | `bool` | `true` | Disables hover tracking when `false`. |
| `onHoverChanged` | `ValueChanged<bool>?` | — | Called when hover enters/leaves. |

## ACUIIcon

Lightweight icon renderer without Material dependencies. Renders an `IconData`
font glyph as `Text` using the icon's font family, ligature features, color and
optional size.

```dart
const ACUIIcon(
  IconData(0xe5d2, fontFamily: 'MaterialIcons'),
  size: 20,
)
```

| Property | Type | Default | Description |
| --- | --- | --- | --- |
| `icon` | `IconData` | — | Glyph to render (positional). Required. |
| `size` | `double?` | inherited | Glyph size. |
| `color` | `Color?` | inherited | Glyph color. |

> `ACUIIcon` renders a plain glyph without its own semantic label. Wrap it in
> `Semantics(label: ...)` when the icon carries standalone meaning.

> The icon font referenced by `IconData` must be available in the app (for
> example bundled Material Icons or a custom icon font). For island artwork,
> prefer the package's painted components or `CustomPainter`.

## ACUIModalSurface

Shared modal surface supporting the organic blob ("game") silhouette and the
rounded-rectangle variant, with constrained max width/height.

```dart
ACUIModalSurface(
  backgroundColor: theme.contentColor,
  padding: const EdgeInsets.fromLTRB(48, 44, 48, 32),
  maxWidth: 420,
  gameShape: true,
  child: const Text('Blob surface'),
)
```

| Property | Type | Default | Description |
| --- | --- | --- | --- |
| `child` | `Widget` | — | Surface content. Required. |
| `backgroundColor` | `Color` | — | Surface color. Required. |
| `padding` | `EdgeInsets` | — | Inner padding. Required. |
| `gameShape` | `bool` | `true` | Uses `ACUIBlobClipper` when `true`, rounded rectangle otherwise. |
| `maxWidth`, `maxHeight` | `double?` | unbounded | Maximum constraints. |

## ACUIModalButton

Footer button for modals and alerts: 40px pill with 2px warm border, 18px
label, hover/press/focus states and keyboard activation. The primary variant
is filled with focus yellow.

```dart
ACUIModalButton(
  label: 'Story',
  onPressed: () {},
  primary: true,
)
```

| Property | Type | Default | Description |
| --- | --- | --- | --- |
| `label` | `String` | — | Button text. Required. |
| `onPressed` | `VoidCallback?` | — | Tap callback; `null` disables the button. |
| `primary` | `bool` | `false` | Fills with the focus-yellow primary style. |
| `color`, `textColor`, `borderColor` | `Color?` | theme | Color overrides; foreground uses contrast-aware ink. |

## ACUIBlobClipper

`CustomClipper<Path>` that clips its child to the organic Animal Island blob
shape used by game modals.

```dart
ClipPath(
  clipper: ACUIBlobClipper(),
  child: const ColoredBox(color: Color(0xFFF8F8F0)),
)
```

## ACUIDialogCloseButton

32px circular close button used in `ACUIDialog` headers. It supports hover,
keyboard activation, a focus ring and an accessible "Close" label.

```dart
ACUIDialogCloseButton(onTap: () => Navigator.of(context).pop())
```

| Property | Type | Default | Description |
| --- | --- | --- | --- |
| `onTap` | `VoidCallback` | — | Close callback. Required. |
