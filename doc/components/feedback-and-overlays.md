# Feedback & Overlays

Inline notices, dialogs, transient messages, tooltips and progress
indicators.

## ACUIBanner

Inline notification banner with tinted background, 2px colored border,
18px radius, warm shadow, circular icon chip and optional dismiss button.

```dart
ACUIBanner(
  type: ACUIBannerType.success,
  title: 'Island rating',
  message: 'Your island reached 5 stars!',
  onDismiss: () {},
)
```

| Property | Type | Default | Description |
| --- | --- | --- | --- |
| `message` | `String` | — | Main banner text. Required. |
| `type` | `ACUIBannerType` | `info` | `info`, `warning`, `success` or `error`. |
| `title` | `String?` | — | Optional heading. |
| `leading` | `Widget?` | — | Replaces the default tone icon. |
| `trailing` | `Widget?` | — | Trailing widget; when omitted and `onDismiss` is set, a dismiss button is shown. |
| `onDismiss` | `VoidCallback?` | — | Dismiss callback. |

## ACUIAlert and showACUIAlert

Compact confirmation alert in the cream blob-modal style with a yellow
primary button and an optional outlined cancel button. The
`showACUIAlert` helper opens it with the shared fade + zoom modal route and
returns `true` when confirmed, `false` when cancelled, or `null` when
dismissed.

```dart
final confirmed = await showACUIAlert(
  context: context,
  title: 'Move out?',
  message: 'This villager will leave your island.',
  confirmText: 'Move out',
  cancelText: 'Stay',
);
```

| Property | Type | Default | Description |
| --- | --- | --- | --- |
| `title` | `String` | — | Alert heading. Required. |
| `message` | `String` | — | Alert body. Required. |
| `confirmText` | `String` | `'OK'` | Confirm button label. |
| `cancelText` | `String?` | — | When set, renders the cancel button. |
| `confirmColor`, `cancelColor` | `Color?` | theme | Button color overrides. |

`showACUIAlert` accepts `context`, `title`, `message`, `confirmText`,
`cancelText`, `confirmColor` and `cancelColor`. The barrier is not
dismissible.

## ACUIDialog and showACUIDialog

Modal dialog with cream parchment panel, bold brown title, muted body copy and
pill footer buttons. Defaults to the organic blob silhouette (`game`); use
`rounded` for the classic 22px rounded rectangle.

```dart
final result = await showACUIDialog<bool>(
  context: context,
  builder: (context) => ACUIDialog(
    title: const Text('Island settings'),
    content: const Text('Apply the new island theme?'),
    onClose: () => Navigator.of(context).pop(false),
    actions: [
      ACUIModalButton(
        label: 'Cancel',
        onPressed: () => Navigator.of(context).pop(false),
      ),
      ACUIModalButton(
        label: 'Apply',
        primary: true,
        onPressed: () => Navigator.of(context).pop(true),
      ),
    ],
  ),
);
```

| Property | Type | Default | Description |
| --- | --- | --- | --- |
| `title` | `Widget?` | — | Header title; defaults to headline style. |
| `content` | `Widget?` | — | Scrollable body content. |
| `actions` | `List<Widget>` | `const []` | Footer buttons; they wrap onto new lines on narrow screens. |
| `padding` | `EdgeInsets?` | variant | Content padding. |
| `backgroundColor` | `Color?` | theme content | Surface color. |
| `width` | `double` | `520` | Maximum dialog width. |
| `variant` | `ACUIDialogVariant` | `game` | `game` (blob) or `rounded`. |
| `onClose` | `VoidCallback?` | — | When set, displays the header close button. |
| `showCloseButton` | `bool` | `true` | Shows the close button when `onClose` is provided. |

`showACUIDialog<T>` accepts `context`, `builder`, `barrierDismissible`
(default `true`) and `barrierColor` (default shared dialog mask), and returns
`Future<T?>`.

**Accessibility:** dialogs have a modal barrier with a dismiss label, the
close button exposes a "Close" label and activates with keyboard, and footer
actions wrap in a responsive layout.

## ACUIDialogBox

Classic Animal Crossing speech box: cream parchment panel with thick brown
border, pixel-stacked 3D shadow, optional character name ribbon and a
typewriter message with a bouncing continue indicator. Tapping skips to the
full message and fires `onComplete`.

```dart
ACUIDialogBox(
  character: 'Tom Nook',
  message: 'Welcome to your new island!',
  textSpeed: TextSpeed.normal,
  onComplete: () {},
  onTap: () {},
)
```

| Property | Type | Default | Description |
| --- | --- | --- | --- |
| `message` | `String` | — | Message text revealed with a typewriter effect. Required. |
| `character` | `String?` | — | Speaker name shown in the pill ribbon. |
| `characterColor` | `Color?` | theme | Ribbon accent color. |
| `textSpeed` | `TextSpeed` | `normal` | `slow`, `normal` or `fast`. |
| `onComplete` | `VoidCallback?` | — | Called when the message finishes revealing. |
| `backgroundColor`, `textColor` | `Color?` | theme | Panel/text overrides. |
| `showCursor` | `bool` | `true` | Shows the bouncing continue indicator. |
| `onTap` | `VoidCallback?` | — | Tap callback. |

## ACUISnackbar and showACUISnackbar

Notification-card snackbar that slides in above the bottom edge. Use the
`showACUISnackbar` helper to insert it into the nearest overlay and remove it
after `duration`.

```dart
showACUISnackbar(
  context: context,
  message: 'Fish added to your critterpedia.',
  duration: const Duration(seconds: 3),
  action: ACUIButton(
    variant: ACUIButtonVariant.link,
    onPressed: () {},
    child: const Text('View'),
  ),
);
```

| Property (`ACUISnackbar`) | Type | Default | Description |
| --- | --- | --- | --- |
| `message` | `String` | — | Notification text. Required. |
| `backgroundColor`, `textColor` | `Color?` | theme | Color overrides. |
| `action` | `Widget?` | — | Optional trailing action widget. |

`showACUISnackbar` takes `context`, `message`, `duration` (default 3s),
`backgroundColor`, `textColor` and `action`. The snackbar container uses live
region semantics so screen readers announce the message.

## ACUIToast and ACUIToastController

Floating notification card with slide/fade animation, auto-dismiss timer and
top/center/bottom positions. Render `ACUIToast` directly for inline control or
use `ACUIToastController.instance` to insert overlays anywhere in the app.

```dart
// Direct overlay usage: wrap in a Stack/Positioned or use the controller.
ACUIToast(
  type: ACUIToastType.success,
  title: 'Saved',
  message: 'Your island was saved.',
  position: ACUIToastPosition.bottom,
)

// Global controller usage:
final controller = ACUIToastController.instance..init(context);
controller.showSuccess('Your island was saved.');
controller.showError('Could not connect to the island.');
controller.showWarning('Inventory almost full.');
controller.showInfo('New villager arrived.');
controller.clearAll();
```

| Property (`ACUIToast`) | Type | Default | Description |
| --- | --- | --- | --- |
| `message` | `String` | — | Toast text. Required. |
| `type` | `ACUIToastType` | `info` | `success`, `error`, `warning` or `info`. |
| `title` | `String?` | — | Optional heading. |
| `icon` | `String?` | — | Optional caller-supplied glyph/string icon. |
| `duration` | `Duration` | `3s` | Auto-dismiss delay. |
| `position` | `ACUIToastPosition` | `bottom` | `top`, `center` or `bottom`. |
| `onDismiss` | `VoidCallback?` | — | Called after the exit animation. |

`ACUIToastController` is a singleton (`ACUIToastController.instance`). Call
`init(context)` with a context that has an `Overlay` ancestor, then use
`showSuccess`, `showError`, `showWarning`, `showInfo` (each accepts a
`message` plus optional `title`, `icon`, `duration`, `position`) or
`clearAll()`.

## ACUITooltip

Cream tooltip bubble with 2px warm border, soft elevation shadow and matching
arrow, or the organic blob variant via `island`. Appears in the overlay after
`waitDuration` on hover, and toggles on tap or long press. The trigger exposes
the message through tooltip semantics.

```dart
ACUITooltip(
  message: 'Museum donations',
  placement: ACUITooltipPlacement.top,
  child: ACUIButton(onPressed: () {}, child: const Text('Donate')),
)
```

| Property | Type | Default | Description |
| --- | --- | --- | --- |
| `message` | `String` | — | Tooltip text. Required. |
| `child` | `Widget` | — | Trigger widget. Required. |
| `backgroundColor`, `textColor` | `Color?` | theme | Bubble colors. |
| `waitDuration` | `Duration` | `500ms` | Hover delay before showing. |
| `placement` | `ACUITooltipPlacement` | `top` | `top`, `bottom`, `left` or `right`. |
| `bordered` | `bool` | `true` | Draws the border. |
| `island` | `bool` | `false` | Uses the blob silhouette. |
| `maxWidth` | `double` | `240` | Maximum bubble width. |

## ACUILinearProgress

Outlined pill progress bar with dotted cream track, 2px tan outline, gradient
fill, tone presets, optional percentage label and smooth 600ms width
transitions. Pass `value: null` for an indeterminate sliding bar.

```dart
const ACUILinearProgress(
  value: 0.65,
  size: ACUIProgressSize.middle,
  tone: ACUIProgressTone.teal,
  showLabel: true,
  labelPosition: ACUIProgressLabelPosition.right,
  semanticLabel: 'Collection progress',
)
```

| Property | Type | Default | Description |
| --- | --- | --- | --- |
| `value` | `double?` | — | Progress in `0..1`; `null` = indeterminate. |
| `color` | `Color?` | tone | Fill color override. |
| `backgroundColor` | `Color?` | reference | Track color override. |
| `height` | `double?` | from `size` | Explicit track height. |
| `size` | `ACUIProgressSize` | `middle` | `small` (14px), `middle` (24px), `large` (32px). |
| `tone` | `ACUIProgressTone` | `teal` | `teal`, `yellow`, `green`, `brown` or `pink`. |
| `showLabel` | `bool` | `false` | Displays the percentage label. |
| `labelPosition` | `ACUIProgressLabelPosition` | `right` | `left` or `right` of the track. |
| `semanticLabel` | `String?` | — | Accessibility label. |

## ACUIProgressIndicator

Circular progress ring with a mint gradient arc and soft cream track. Pass
`value: null` for an indeterminate spinner.

```dart
const ACUIProgressIndicator(
  value: 0.4,
  size: 48,
  strokeWidth: 5,
  semanticLabel: 'Loading inventory',
)
```

| Property | Type | Default | Description |
| --- | --- | --- | --- |
| `value` | `double?` | — | Progress in `0..1`; `null` = indeterminate. |
| `color`, `backgroundColor` | `Color?` | theme | Arc/track overrides. |
| `strokeWidth` | `double` | `4.0` | Stroke thickness. |
| `size` | `double` | `40.0` | Outer diameter. |
| `semanticLabel` | `String?` | — | Accessibility label for the ring. |

## ACUILoadingSpinner

Animated loading indicator with six visually distinct styles: `spinner`,
`dots`, `typing`, `fallingLetters`, `leaf` and `bells`. Optional `text` adds
a caption beneath the animation.

```dart
const ACUILoadingSpinner(
  style: ACUILoadingStyle.leaf,
  size: 48,
  text: 'Loading island...',
)
```

| Property | Type | Default | Description |
| --- | --- | --- | --- |
| `style` | `ACUILoadingStyle` | `spinner` | `spinner`, `dots`, `typing`, `fallingLetters`, `leaf` or `bells`. |
| `size` | `double` | `40.0` | Animation size. |
| `color` | `Color?` | theme | Stroke/fill color. |
| `text` | `String?` | — | Optional caption below the indicator. |
| `strokeWidth` | `double` | `4.0` | Stroke width for painted styles. |
