# Actions & Inputs

Interactive controls for triggering actions, entering text and choosing values.

## ACUIButton

Tactile Animal Crossing–style button with five visual variants, three sizes,
loading state, icon slot, keyboard activation and a focus ring.

```dart
ACUIButton(
  onPressed: () {},
  variant: ACUIButtonVariant.primary,
  size: ACUIButtonSize.medium,
  icon: const Text('+'),
  child: const Text('Create island'),
)
```

| Property | Type | Default | Description |
| --- | --- | --- | --- |
| `onPressed` | `VoidCallback?` | — | Tap callback. When `null`, the button is disabled. |
| `child` | `Widget` | — | Button label/content. Required. |
| `variant` | `ACUIButtonVariant` | `primary` | Visual style. |
| `size` | `ACUIButtonSize` | `medium` | `small` (32px), `medium` (45px) or `large` (48px) height. |
| `color` | `Color?` | theme | Custom background. |
| `textColor` | `Color?` | contrast | Custom foreground; defaults to a WCAG-aware ink. |
| `borderColor` | `Color?` | variant | Custom border color. |
| `fullWidth` | `bool` | `false` | Expands to the available width. |
| `disabled` | `bool` | `false` | Forces the disabled visual/behavior even with an `onPressed`. |
| `danger` | `bool` | `false` | Uses the theme error color. |
| `ghost` | `bool` | `false` | Transparent surface for low-emphasis actions. |
| `loading` | `bool` | `false` | Shows an inline spinner and blocks activation. |
| `icon` | `Widget?` | — | Optional leading icon. |

**Variants:** `primary` (cream game surface with pixel-stacked 3D shadow),
`secondary` (outlined with soft elevation), `dashed` (dashed border),
`text` (minimal hover background) and `link` (teal link style).

**Accessibility:** exposes button semantics with enabled/disabled state,
activates with Enter/Space when focused and draws a visible focus ring.

## ACUITextField

Pill-shaped input field with optional 3D shadow, prefix/suffix widgets, clear
button, validation status and multiline support.

```dart
ACUITextField(
  placeholder: 'Island name',
  allowClear: true,
  onChanged: (value) {},
)
```

| Property | Type | Default | Description |
| --- | --- | --- | --- |
| `controller` | `TextEditingController?` | — | External text controller. |
| `focusNode` | `FocusNode?` | — | External focus node. |
| `placeholder` | `String` | `''` | Hint text when empty. |
| `onChanged` | `ValueChanged<String>?` | — | Called on every text change. |
| `onSubmitted` | `ValueChanged<String>?` | — | Called on keyboard submit. |
| `enabled` | `bool` | `true` | Disables focus and input when `false`. |
| `obscureText` | `bool` | `false` | Masks input for passwords. |
| `maxLines` | `int?` | `1` | `1` for single-line; `null`/larger for multiline. |
| `autofocus` | `bool` | `false` | Requests focus on mount. |
| `keyboardType` | `TextInputType?` | — | Keyboard layout hint. |
| `textInputAction` | `TextInputAction?` | — | Keyboard action key. |
| `textAlign` | `TextAlign` | `start` | Horizontal text alignment. |
| `textStyle`, `placeholderStyle` | `TextStyle?` | theme | Typography overrides. |
| `padding` | `EdgeInsets?` | size | Inner padding. |
| `backgroundColor`, `borderColor`, `focusedBorderColor`, `textColor`, `placeholderColor` | `Color?` | theme | Color overrides. |
| `size` | `ACUITextFieldSize` | `middle` | `small`, `middle`, `large`. |
| `status` | `ACUITextFieldStatus` | `none` | `none`, `error` or `warning`; colored status shadows always render. |
| `shadow` | `bool` | `false` | Adds the pixel-stacked 3D shadow. |
| `prefix`, `suffix` | `Widget?` | — | Leading/trailing content. |
| `allowClear` | `bool` | `false` | Shows a clear button when the field is not empty. |
| `onClear` | `VoidCallback?` | — | Called after the clear button empties the field. |

**Accessibility:** uses Flutter's editable text semantics and focus handling;
provide a visible label/placeholder and keep placeholder contrast readable.

## ACUISearchBar

Pill-shaped search input with a painted magnifier, clear button and yellow
focus ring.

```dart
ACUISearchBar(
  placeholder: 'Search villagers',
  onChanged: (query) {},
  onSubmitted: (query) {},
)
```

| Property | Type | Default | Description |
| --- | --- | --- | --- |
| `controller` | `TextEditingController?` | — | External controller. |
| `onChanged` | `ValueChanged<String>?` | — | Called as the query changes. |
| `onSubmitted` | `ValueChanged<String>?` | — | Called on submit. |
| `placeholder` | `String` | `'Search...'` | Hint text. |
| `backgroundColor`, `textColor`, `placeholderColor`, `iconColor` | `Color?` | theme | Color overrides. |
| `showClearButton` | `bool` | `true` | Show the round clear button when text is present. |
| `padding` | `EdgeInsets` | `horizontal: 16, vertical: 10` | Inner padding. |
| `autofocus` | `bool` | `false` | Requests focus on mount. |

## ACUIDropdown

Select control with a white trigger, rotating caret and an overlay butter-yellow
menu supporting hover, keyboard navigation and disabled items.

```dart
ACUIDropdown<String>(
  value: _selected,
  hint: const Text('Choose a fruit'),
  items: const [
    ACUIDropdownItem(value: 'apple', child: Text('Apple')),
    ACUIDropdownItem(value: 'pear', child: Text('Pear')),
  ],
  onChanged: (value) => setState(() => _selected = value),
)
```

| Property | Type | Default | Description |
| --- | --- | --- | --- |
| `value` | `T?` | — | Currently selected value. |
| `items` | `List<ACUIDropdownItem<T>>` | — | Options shown in the overlay. Required. |
| `onChanged` | `ValueChanged<T?>?` | — | Selection callback. |
| `hint` | `Widget?` | — | Placeholder shown when `value` is `null`. |
| `backgroundColor`, `textColor`, `iconColor` | `Color?` | theme | Trigger overrides. |
| `padding` | `EdgeInsets` | `horizontal: 13, vertical: 8` | Trigger padding. |

**Models:** `ACUIDropdownItem<T>({required value, required child})` where
`child` is the option row widget.

**Accessibility:** the overlay manages focus, moves the active row with
arrow keys, selects with Enter and closes with Escape; tapping outside
dismisses the menu.

## ACUISwitch

Pill toggle with inset track shadow, animated cream handle, optional inner
labels, loading spinner and keyboard activation.

```dart
ACUISwitch(
  value: _notifications,
  activeText: 'ON',
  inactiveText: 'OFF',
  onChanged: (value) => setState(() => _notifications = value),
)
```

| Property | Type | Default | Description |
| --- | --- | --- | --- |
| `value` | `bool` | — | Current state. Required. |
| `onChanged` | `ValueChanged<bool>?` | — | Toggle callback; disable by passing `null`. |
| `activeColor`, `activeBorderColor`, `inactiveColor`, `inactiveBorderColor`, `thumbColor` | `Color?` | theme/reference | Color overrides. |
| `width` | `double` | `52.0` | Track width. |
| `height` | `double` | `28.0` | Track height. |
| `loading` | `bool` | `false` | Shows a spinner on the handle and ignores toggles. |
| `activeText`, `inactiveText` | `String?` | — | Optional labels drawn inside the track. |
| `semanticLabel` | `String?` | — | Accessibility label announced for the switch. |

**Accessibility:** focusable, activates with Enter/Space, renders a yellow
focus ring and exposes toggle semantics.

## ACUICheckbox

Circular cream checkbox with a self-drawing white checkmark, mint fill and an
optional six-dot splash burst. Supports an inline tappable label.

```dart
ACUICheckbox(
  value: _accepted,
  onChanged: (value) => setState(() => _accepted = value ?? false),
  label: const Text('I agree to the island rules'),
)
```

| Property | Type | Default | Description |
| --- | --- | --- | --- |
| `value` | `bool` | — | Checked state. Required. |
| `onChanged` | `ValueChanged<bool>?` | — | Callback; when `null` the checkbox is disabled. |
| `activeColor`, `activeBorderColor`, `inactiveColor`, `inactiveBorderColor`, `checkColor` | `Color?` | theme/reference | Box color overrides. |
| `size` | `double` | `22.0` | Box diameter. |
| `label` | `Widget?` | — | Inline label that shares the tap target. |
| `labelStyle` | `TextStyle?` | theme | Label typography. |
| `showSplash` | `bool` | `true` | Plays the dot burst animation when checked. |
| `semanticLabel` | `String?` | — | Accessibility label when no label widget is provided. |

## ACUIRadio

Generic single-choice radio (`T`) with the same splash-circle motif as
`ACUICheckbox`. Use `ACUIRadioListTile` for a title/subtitle row.

```dart
ACUIRadio<String>(
  value: 'pear',
  groupValue: _fruit,
  onChanged: (value) => setState(() => _fruit = value),
  label: const Text('Pear'),
)
```

| Property | Type | Default | Description |
| --- | --- | --- | --- |
| `value` | `T` | — | Value represented by this radio. Required. |
| `groupValue` | `T?` | — | Currently selected value in the group. |
| `onChanged` | `ValueChanged<T?>?` | — | Selection callback; `null` disables the radio. |
| `activeColor`, `activeBorderColor`, `inactiveColor`, `inactiveBorderColor`, `fillColor` | `Color?` | theme/reference | Color overrides. |
| `size` | `double` | `22.0` | Circle diameter. |
| `label` | `Widget?` | — | Inline tappable label. |
| `labelStyle` | `TextStyle?` | theme | Label typography. |
| `showSplash` | `bool` | `true` | Plays the splash animation on selection. |
| `semanticLabel` | `String?` | — | Accessibility label when no label widget is given. |

### ACUIRadioListTile

Tappable radio row with `title`, optional `subtitle`, hover feedback, keyboard
activation and a selected background.

| Property | Type | Default | Description |
| --- | --- | --- | --- |
| `value`, `groupValue`, `onChanged` | `T`, `T?`, `ValueChanged<T?>?` | — | Same selection contract as `ACUIRadio`. |
| `title` | `Widget` | — | Primary row label. Required. |
| `subtitle` | `Widget?` | — | Secondary row text. |
| `activeColor`, `inactiveColor`, `fillColor` | `Color?` | theme | Color overrides. |
| `radioSize` | `double` | `22.0` | Radio circle diameter. |
| `padding` | `EdgeInsets` | `vertical: 11, horizontal: 12` | Row padding. |

## ACUISlider

Outlined cream track with mint gradient fill and a flat cream thumb. Supports
drag, tap-to-seek, keyboard arrows and screen-reader increase/decrease actions.

```dart
ACUISlider(
  value: _volume,
  onChanged: (value) => setState(() => _volume = value),
  semanticLabel: 'Volume',
)
```

| Property | Type | Default | Description |
| --- | --- | --- | --- |
| `value` | `double` | — | Current value, clamped between `min` and `max`. Required. |
| `onChanged` | `ValueChanged<double>?` | — | Value callback; `null` disables interaction. |
| `min` | `double` | `0.0` | Minimum value. |
| `max` | `double` | `1.0` | Maximum value. |
| `activeColor`, `inactiveColor`, `thumbColor` | `Color?` | theme | Color overrides. |
| `thumbSize` | `double` | `24.0` | Thumb diameter. |
| `trackHeight` | `double` | `10.0` | Track thickness. |
| `semanticLabel` | `String?` | — | Accessibility label. |

## ACUIStarRating

Playful star rating with warm-tan inactive stars, golden active stars, a tiny
face on active stars, optional half-star support and a spring pop on selection.

```dart
ACUIStarRating(
  rating: _rating,
  allowHalfStars: true,
  onRatingChanged: (value) => setState(() => _rating = value),
)
```

| Property | Type | Default | Description |
| --- | --- | --- | --- |
| `rating` | `double` | — | Current rating value. Required. |
| `maxStars` | `int` | `5` | Number of stars. |
| `starSize` | `double` | `26.0` | Size of each star. |
| `allowHalfStars` | `bool` | `false` | Lets taps select `x.5` values. |
| `onRatingChanged` | `ValueChanged<double>?` | — | Selection callback; `null` makes it read-only. |
| `activeColor`, `inactiveColor` | `Color?` | reference | Star color overrides. |
| `showFace` | `bool` | `true` | Draws the tiny face on active stars. |

**Accessibility:** exposes each star as a labeled action and updates
accordingly when `onRatingChanged` is provided.
