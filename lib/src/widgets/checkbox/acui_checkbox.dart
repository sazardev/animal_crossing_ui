import 'package:flutter/widgets.dart';
import '../../core/acui_app.dart';
import '../../utils/acui_border_radius.dart';
import '../common/acui_icon.dart';

/// A checkbox that toggles like completing your daily tasks.
///
/// ACUICheckbox provides a simple boolean toggle with smooth animations and
/// the characteristic rounded, flat design of Animal Crossing. Perfect for
/// forms, settings, and task lists.
///
/// ## What it does
///
/// Displays a toggleable checkbox that animates between checked and unchecked
/// states. Shows a checkmark icon when selected. Automatically applies theme
/// colors with customization options.
///
/// ## Contract
///
/// **Required:**
/// - `value`: Current checked state (true/false)
/// - `onChanged`: Callback when toggled (null disables interaction)
///
/// **Optional:**
/// - `activeColor`: Background when checked (default: theme primary)
/// - `inactiveColor`: Background when unchecked (default: theme surface)
/// - `checkColor`: Checkmark color (default: theme surface/white)
/// - `size`: Checkbox size in pixels (default: 24)
///
/// **Behavior:**
/// - Tapping toggles the state via onChanged callback
/// - 150ms animation between states
/// - Rounded corners (8px border radius)
///
/// ## Quick start
///
/// ```dart
/// import 'package:animal_crossing_ui/animal_crossing_ui.dart';
///
/// // Basic checkbox
/// bool _agreed = false;
/// ACUICheckbox(
///   value: _agreed,
///   onChanged: (val) => setState(() => _agreed = val),
/// )
///
/// // With label (wrap in Row)
/// Row(
///   children: [
///     ACUICheckbox(
///       value: _agreed,
///       onChanged: (val) => setState(() => _agreed = val),
///     ),
///     SizedBox(width: 8),
///     Text('I agree to the terms'),
///   ],
/// )
///
/// // Disabled
/// ACUICheckbox(
///   value: true,
///   onChanged: null, // Null disables interaction
/// )
///
/// // Custom colors
/// ACUICheckbox(
///   value: _completed,
///   onChanged: (val) => setState(() => _completed = val),
///   activeColor: ACUIColors.leafGreen,
///   checkColor: Colors.white,
/// )
/// ```
///
/// ## Developer tips
///
/// **With labels:** Wrap in Row or use GestureDetector to make label tappable:
/// ```dart
/// GestureDetector(
///   onTap: () => setState(() => _value = !_value),
///   child: Row(
///     children: [
///       ACUICheckbox(value: _value, onChanged: (val) => setState(() => _value = val)),
///       SizedBox(width: 8),
///       Text('Enable notifications'),
///     ],
///   ),
/// )
/// ```
///
/// **Lists of checkboxes:**
/// ```dart
/// Column(
///   children: options.map((option) {
///     return Padding(
///       padding: EdgeInsets.symmetric(vertical: 4),
///       child: Row(
///         children: [
///           ACUICheckbox(
///             value: _selected.contains(option.id),
///             onChanged: (val) => _toggleOption(option.id),
///           ),
///           SizedBox(width: 8),
///           Text(option.label),
///         ],
///       ),
///     );
///   }).toList(),
/// )
/// ```
///
/// **Accessibility:** Wrap in Semantics for screen reader support:
/// ```dart
/// Semantics(
///   label: 'Accept terms and conditions',
///   checked: _agreed,
///   child: ACUICheckbox(value: _agreed, onChanged: _toggle),
/// )
/// ```
///
/// **Performance:** Lightweight widget with implicit animations - no concerns.
///
/// ## Common patterns
///
/// **Settings page:**
/// ```dart
/// Column(
///   children: [
///     _buildSettingRow('Dark mode', _darkMode, (val) => setState(() => _darkMode = val)),
///     _buildSettingRow('Notifications', _notifs, (val) => setState(() => _notifs = val)),
///   ],
/// )
///
/// Widget _buildSettingRow(String label, bool value, ValueChanged<bool> onChanged) {
///   return Padding(
///     padding: EdgeInsets.symmetric(vertical: 8),
///     child: Row(
///       mainAxisAlignment: MainAxisAlignment.spaceBetween,
///       children: [
///         Text(label),
///         ACUICheckbox(value: value, onChanged: onChanged),
///       ],
///     ),
///   );
/// }
/// ```
///
/// **Form validation:**
/// ```dart
/// Column(
///   crossAxisAlignment: CrossAxisAlignment.start,
///   children: [
///     Row(
///       children: [
///         ACUICheckbox(value: _agreed, onChanged: (val) => setState(() => _agreed = val)),
///         SizedBox(width: 8),
///         Text('I agree to the terms'),
///       ],
///     ),
///     if (!_agreed && _submitted)
///       Padding(
///         padding: EdgeInsets.only(left: 32, top: 4),
///         child: Text('Required', style: TextStyle(color: ACUIColors.accentRed, fontSize: 12)),
///       ),
///   ],
/// )
/// ```
///
/// ## Composition
///
/// Works beautifully with:
/// - `ACUICard`: Group checkboxes in settings cards
/// - `ACUIScaffold`: Build settings or form screens
/// - `ACUIButton`: Submit forms with checkbox agreements
///
/// ## Platform notes
///
/// - **All platforms:** Consistent appearance and behavior
/// - **Touch targets:** 24px default is small - consider 32-44px for mobile
/// - **Keyboard:** No built-in keyboard support (add FocusableActionDetector if needed)
///
/// See also: ACUIRadio for single-choice selection, ACUISwitch for toggle switches
class ACUICheckbox extends StatelessWidget {
  const ACUICheckbox({
    required this.value,
    required this.onChanged,
    this.activeColor,
    this.inactiveColor,
    this.checkColor,
    this.size = 24.0,
    super.key,
  });

  final bool value;
  final ValueChanged<bool>? onChanged;
  final Color? activeColor;
  final Color? inactiveColor;
  final Color? checkColor;
  final double size;

  @override
  Widget build(BuildContext context) {
    final theme = ACUITheme.of(context);
    final effectiveActiveColor = activeColor ?? theme.primaryColor;
    final effectiveInactiveColor = inactiveColor ?? theme.surfaceColor;
    final effectiveCheckColor = checkColor ?? theme.surfaceColor;

    return GestureDetector(
      onTap: onChanged != null ? () => onChanged!(!value) : null,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 150),
        width: size,
        height: size,
        decoration: BoxDecoration(
          color: value ? effectiveActiveColor : effectiveInactiveColor,
          borderRadius: BorderRadius.circular(ACUIBorderRadius.sm),
        ),
        child: value
            ? Center(
                child: ACUIIcon(
                  const IconData(0xe5ca, fontFamily: 'MaterialIcons'),
                  size: size * 0.7,
                  color: effectiveCheckColor,
                ),
              )
            : null,
      ),
    );
  }
}
