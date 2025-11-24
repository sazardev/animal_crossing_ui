import 'package:flutter/widgets.dart';
import '../../core/acui_app.dart';

/// A radio button like choosing your island layout at the start.
///
/// ACUIRadio provides single-choice selection from a group of options. Only
/// one radio in a group can be selected at a time, making it perfect for
/// mutually exclusive choices.
///
/// ## What it does
///
/// Displays a circular radio button that can be part of a radio group. Shows
/// a filled inner circle when selected. Generic type T allows any value type.
///
/// ## Contract
///
/// **Required:**
/// - `value`: The value this radio represents (type T)
/// - `groupValue`: Currently selected value in the group (type T?)
/// - `onChanged`: Callback when tapped (null disables)
///
/// **Optional:**
/// - `activeColor`: Outer circle when selected (default: theme primary)
/// - `inactiveColor`: Outer circle when not selected (default: theme surface)
/// - `fillColor`: Inner dot color when selected (default: theme surface/white)
/// - `size`: Radio size in pixels (default: 24)
///
/// **Behavior:**
/// - Radio is selected when value == groupValue
/// - Tapping calls onChanged(value)
/// - Only one radio in a group can be selected
///
/// ## Quick start
///
/// ```dart
/// import 'package:animal_crossing_ui/animal_crossing_ui.dart';
///
/// // Basic radio group
/// enum Fruit { apple, orange, pear }
/// Fruit? _selected;
///
/// Column(
///   children: [
///     Row(
///       children: [
///         ACUIRadio<Fruit>(
///           value: Fruit.apple,
///           groupValue: _selected,
///           onChanged: (val) => setState(() => _selected = val),
///         ),
///         SizedBox(width: 8),
///         Text('Apple'),
///       ],
///     ),
///     Row(
///       children: [
///         ACUIRadio<Fruit>(
///           value: Fruit.orange,
///           groupValue: _selected,
///           onChanged: (val) => setState(() => _selected = val),
///         ),
///         SizedBox(width: 8),
///         Text('Orange'),
///       ],
///     ),
///   ],
/// )
///
/// // With strings
/// String? _size = 'M';
/// ACUIRadio<String>(
///   value: 'L',
///   groupValue: _size,
///   onChanged: (val) => setState(() => _size = val),
/// )
///
/// // Disabled
/// ACUIRadio<int>(
///   value: 1,
///   groupValue: 1,
///   onChanged: null, // Null disables
/// )
/// ```
///
/// ## Developer tips
///
/// **Use ACUIRadioListTile instead:** For most cases, ACUIRadioListTile is
/// more convenient as it includes the label:
/// ```dart
/// ACUIRadioListTile<Fruit>(
///   value: Fruit.apple,
///   groupValue: _selected,
///   onChanged: (val) => setState(() => _selected = val),
///   title: Text('Apple'),
/// )
/// ```
///
/// **Type safety:** Use enums or specific types rather than dynamic:
/// ```dart
/// // Good
/// enum PaymentMethod { card, cash, miles }
/// ACUIRadio<PaymentMethod>(...)
///
/// // Avoid
/// ACUIRadio<dynamic>(...)
/// ```
///
/// **Accessibility:** Wrap in Semantics:
/// ```dart
/// Semantics(
///   label: 'Select apple',
///   selected: _selected == Fruit.apple,
///   child: ACUIRadio<Fruit>(...),
/// )
/// ```
///
/// **Performance:** Lightweight widget, no concerns in long lists.
///
/// ## Common patterns
///
/// **Form selection:**
/// ```dart
/// enum ShirtSize { small, medium, large }
/// ShirtSize? _size;
///
/// Column(
///   crossAxisAlignment: CrossAxisAlignment.start,
///   children: [
///     Text('Select size:', style: ACUITextStyles.labelLarge),
///     SizedBox(height: 8),
///     ...ShirtSize.values.map((size) {
///       return Padding(
///         padding: EdgeInsets.symmetric(vertical: 4),
///         child: Row(
///           children: [
///             ACUIRadio<ShirtSize>(
///               value: size,
///               groupValue: _size,
///               onChanged: (val) => setState(() => _size = val),
///             ),
///             SizedBox(width: 8),
///             Text(size.name.toUpperCase()),
///           ],
///         ),
///       );
///     }),
///   ],
/// )
/// ```
///
/// ## Composition
///
/// Works beautifully with:
/// - `ACUICard`: Group radio options in cards
/// - `ACUIScaffold`: Build selection forms
/// - Use ACUIRadioListTile for better ergonomics
///
/// ## Platform notes
///
/// - **All platforms:** Consistent circular appearance
/// - **Touch targets:** 24px is small - consider wrapping in larger tappable area
/// - **Keyboard:** No built-in keyboard navigation
///
/// See also: ACUIRadioListTile (more convenient), ACUICheckbox (multiple selection)
class ACUIRadio<T> extends StatelessWidget {
  const ACUIRadio({
    required this.value,
    required this.groupValue,
    required this.onChanged,
    this.activeColor,
    this.inactiveColor,
    this.fillColor,
    this.size = 24.0,
    super.key,
  });

  final T value;
  final T? groupValue;
  final ValueChanged<T?>? onChanged;
  final Color? activeColor;
  final Color? inactiveColor;
  final Color? fillColor;
  final double size;

  bool get _isSelected => value == groupValue;

  @override
  Widget build(BuildContext context) {
    final theme = ACUITheme.of(context);
    final effectiveActiveColor = activeColor ?? theme.primaryColor;
    final effectiveInactiveColor = inactiveColor ?? theme.surfaceColor;
    final effectiveFillColor = fillColor ?? theme.surfaceColor;

    return GestureDetector(
      onTap: onChanged != null ? () => onChanged!(value) : null,
      child: Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: _isSelected ? effectiveActiveColor : effectiveInactiveColor,
        ),
        child: _isSelected
            ? Center(
                child: Container(
                  width: size * 0.5,
                  height: size * 0.5,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: effectiveFillColor,
                  ),
                ),
              )
            : null,
      ),
    );
  }
}

/// A radio button with label - like choosing from Tom Nook's catalog list.
///
/// ACUIRadioListTile combines ACUIRadio with title and optional subtitle text,
/// making form creation much easier. The entire row is tappable for better UX.
///
/// ## What it does
///
/// Displays a radio button with label text in a single tappable row. Handles
/// layout and padding automatically. Generic type T allows any value type.
///
/// ## Contract
///
/// **Required:**
/// - `value`: The value this radio represents (type T)
/// - `groupValue`: Currently selected value in the group (type T?)
/// - `onChanged`: Callback when tapped (null disables)
/// - `title`: Main label widget (usually Text)
///
/// **Optional:**
/// - `subtitle`: Secondary label below title (usually Text)
/// - `activeColor`: Radio color when selected (default: theme primary)
/// - `inactiveColor`: Radio color when not selected (default: theme surface)
/// - `fillColor`: Inner dot color when selected (default: theme surface/white)
/// - `radioSize`: Radio size in pixels (default: 24)
/// - `padding`: Row padding (default: 8px vertical, 12px horizontal)
///
/// **Behavior:**
/// - Selected when value == groupValue
/// - Entire row is tappable
/// - Title appears to the right of radio
/// - Subtitle appears below title if provided
///
/// ## Quick start
///
/// ```dart
/// import 'package:animal_crossing_ui/animal_crossing_ui.dart';
///
/// // Basic usage
/// enum Fruit { apple, orange, pear }
/// Fruit? _selected;
///
/// Column(
///   children: [
///     ACUIRadioListTile<Fruit>(
///       value: Fruit.apple,
///       groupValue: _selected,
///       onChanged: (val) => setState(() => _selected = val),
///       title: Text('Apple'),
///     ),
///     ACUIRadioListTile<Fruit>(
///       value: Fruit.orange,
///       groupValue: _selected,
///       onChanged: (val) => setState(() => _selected = val),
///       title: Text('Orange'),
///     ),
///   ],
/// )
///
/// // With subtitle
/// ACUIRadioListTile<String>(
///   value: 'premium',
///   groupValue: _plan,
///   onChanged: (val) => setState(() => _plan = val),
///   title: Text('Premium Plan'),
///   subtitle: Text('Unlimited features for \$9.99/month'),
/// )
///
/// // Custom styling
/// ACUIRadioListTile<int>(
///   value: 1,
///   groupValue: _rating,
///   onChanged: _setRating,
///   title: Text('Excellent', style: ACUITextStyles.bodyLarge),
///   activeColor: ACUIColors.leafGreen,
///   radioSize: 28,
///   padding: EdgeInsets.all(16),
/// )
/// ```
///
/// ## Developer tips
///
/// **Prefer over manual layout:** This is much cleaner than building Row manually:
/// ```dart
/// // Good - clean and tappable
/// ACUIRadioListTile<String>(
///   value: 'option',
///   groupValue: _selected,
///   onChanged: _onChange,
///   title: Text('Option'),
/// )
///
/// // Avoid - more verbose, not fully tappable
/// Row(
///   children: [
///     ACUIRadio<String>(value: 'option', groupValue: _selected, onChanged: _onChange),
///     SizedBox(width: 8),
///     Text('Option'),
///   ],
/// )
/// ```
///
/// **In scrollable lists:**
/// ```dart
/// ListView(
///   children: options.map((option) {
///     return ACUIRadioListTile<String>(
///       value: option.id,
///       groupValue: _selectedId,
///       onChanged: (val) => setState(() => _selectedId = val),
///       title: Text(option.name),
///       subtitle: Text(option.description),
///     );
///   }).toList(),
/// )
/// ```
///
/// **With cards:**
/// ```dart
/// ACUICard(
///   child: Column(
///     children: ShippingMethod.values.map((method) {
///       return ACUIRadioListTile<ShippingMethod>(
///         value: method,
///         groupValue: _shipping,
///         onChanged: (val) => setState(() => _shipping = val),
///         title: Text(method.name),
///         subtitle: Text(method.price),
///       );
///     }).toList(),
///   ),
/// )
/// ```
///
/// **Performance:** Lightweight, safe to use in long lists with ListView.builder.
///
/// ## Common patterns
///
/// **Settings selection:**
/// ```dart
/// enum Theme { light, dark, system }
/// Theme _theme = Theme.system;
///
/// ACUICard(
///   child: Column(
///     crossAxisAlignment: CrossAxisAlignment.start,
///     children: [
///       Padding(
///         padding: EdgeInsets.all(16),
///         child: Text('Theme', style: ACUITextStyles.headlineSmall),
///       ),
///       ACUIRadioListTile<Theme>(
///         value: Theme.light,
///         groupValue: _theme,
///         onChanged: (val) => _setTheme(val),
///         title: Text('Light'),
///         subtitle: Text('Always use light colors'),
///       ),
///       ACUIRadioListTile<Theme>(
///         value: Theme.dark,
///         groupValue: _theme,
///         onChanged: (val) => _setTheme(val),
///         title: Text('Dark'),
///         subtitle: Text('Always use dark colors'),
///       ),
///       ACUIRadioListTile<Theme>(
///         value: Theme.system,
///         groupValue: _theme,
///         onChanged: (val) => _setTheme(val),
///         title: Text('System'),
///         subtitle: Text('Follow system settings'),
///       ),
///     ],
///   ),
/// )
/// ```
///
/// **Payment method selection:**
/// ```dart
/// enum PaymentMethod { card, paypal, applepay }
/// PaymentMethod? _payment;
///
/// Column(
///   crossAxisAlignment: CrossAxisAlignment.start,
///   children: [
///     Text('Payment Method', style: ACUITextStyles.headlineSmall),
///     SizedBox(height: 16),
///     ...PaymentMethod.values.map((method) {
///       return ACUIRadioListTile<PaymentMethod>(
///         value: method,
///         groupValue: _payment,
///         onChanged: (val) => setState(() => _payment = val),
///         title: Text(_getPaymentName(method)),
///         subtitle: Text(_getPaymentDescription(method)),
///       );
///     }),
///   ],
/// )
/// ```
///
/// ## Composition
///
/// Works beautifully with:
/// - `ACUICard`: Group related radio options
/// - `ACUIScaffold`: Build selection forms
/// - `ListView`: Create scrollable option lists
///
/// ## Platform notes
///
/// - **All platforms:** Fully tappable row for better UX
/// - **Mobile:** Consider larger padding for easier tapping
/// - **Accessibility:** Title and subtitle are readable by screen readers
///
/// See also: ACUIRadio (basic radio), ACUICheckbox (multiple selection)
class ACUIRadioListTile<T> extends StatelessWidget {
  const ACUIRadioListTile({
    required this.value,
    required this.groupValue,
    required this.onChanged,
    required this.title,
    this.subtitle,
    this.activeColor,
    this.inactiveColor,
    this.fillColor,
    this.radioSize = 24.0,
    this.padding = const EdgeInsets.symmetric(vertical: 8.0, horizontal: 12.0),
    super.key,
  });

  final T value;
  final T? groupValue;
  final ValueChanged<T?>? onChanged;
  final Widget title;
  final Widget? subtitle;
  final Color? activeColor;
  final Color? inactiveColor;
  final Color? fillColor;
  final double radioSize;
  final EdgeInsets padding;

  @override
  Widget build(BuildContext context) {
    final theme = ACUITheme.of(context);

    return GestureDetector(
      onTap: onChanged != null ? () => onChanged!(value) : null,
      child: Container(
        padding: padding,
        child: Row(
          children: [
            ACUIRadio<T>(
              value: value,
              groupValue: groupValue,
              onChanged: onChanged,
              activeColor: activeColor,
              inactiveColor: inactiveColor,
              fillColor: fillColor,
              size: radioSize,
            ),
            const SizedBox(width: 12.0),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  DefaultTextStyle(
                    style: TextStyle(
                      fontSize: 16.0,
                      fontWeight: FontWeight.w500,
                      color: theme.textColor,
                    ),
                    child: title,
                  ),
                  if (subtitle != null) ...[
                    const SizedBox(height: 4.0),
                    DefaultTextStyle(
                      style: TextStyle(
                        fontSize: 14.0,
                        fontWeight: FontWeight.w400,
                        color: theme.textColor.withValues(alpha: 0.7),
                      ),
                      child: subtitle!,
                    ),
                  ],
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
