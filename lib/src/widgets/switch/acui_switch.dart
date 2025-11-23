import 'package:flutter/widgets.dart';
import '../../core/acui_app.dart';

/// A toggle switch like turning on the lights in your island home.
///
/// ACUISwitch provides a sliding toggle for boolean settings with smooth
/// animations. The circular thumb slides left-to-right with a satisfying
/// 200ms transition.
///
/// ## What it does
///
/// Displays a pill-shaped toggle with a circular thumb that slides between
/// on and off positions. Automatically animates color and position changes.
///
/// ## Contract
///
/// **Required:**
/// - `value`: Current on/off state (true/false)
/// - `onChanged`: Callback when toggled (null disables interaction)
///
/// **Optional:**
/// - `activeColor`: Background when on (default: theme primary)
/// - `inactiveColor`: Background when off (default: theme border color)
/// - `thumbColor`: Thumb circle color (default: theme surface/white)
/// - `width`: Total width in pixels (default: 50)
/// - `height`: Total height in pixels (default: 28)
///
/// **Behavior:**
/// - Tapping anywhere toggles via onChanged callback
/// - 200ms smooth animation for thumb position and colors
/// - Thumb diameter equals height (creates perfect circle)
///
/// ## Quick start
///
/// ```dart
/// import 'package:animal_crossing_ui/animal_crossing_ui.dart';
///
/// // Basic switch
/// bool _enabled = false;
/// ACUISwitch(
///   value: _enabled,
///   onChanged: (val) => setState(() => _enabled = val),
/// )
///
/// // With label
/// Row(
///   mainAxisAlignment: MainAxisAlignment.spaceBetween,
///   children: [
///     Text('Dark Mode'),
///     ACUISwitch(
///       value: _darkMode,
///       onChanged: (val) => setState(() => _darkMode = val),
///     ),
///   ],
/// )
///
/// // Disabled
/// ACUISwitch(
///   value: true,
///   onChanged: null, // Null disables
/// )
///
/// // Custom size and colors
/// ACUISwitch(
///   value: _on,
///   onChanged: _toggle,
///   width: 60,
///   height: 32,
///   activeColor: ACUIColors.leafGreen,
///   thumbColor: Colors.white,
/// )
/// ```
///
/// ## Developer tips
///
/// **Settings pages:** Use switches for instant-apply toggles (vs checkboxes
/// that might require a save button):
/// ```dart
/// Column(
///   children: [
///     _buildSetting('Notifications', _notifs, (val) {
///       setState(() => _notifs = val);
///       _saveSettings();
///     }),
///     _buildSetting('Auto-save', _autoSave, (val) {
///       setState(() => _autoSave = val);
///       _saveSettings();
///     }),
///   ],
/// )
///
/// Widget _buildSetting(String label, bool value, ValueChanged<bool> onChanged) {
///   return Padding(
///     padding: EdgeInsets.symmetric(vertical: 12, horizontal: 16),
///     child: Row(
///       mainAxisAlignment: MainAxisAlignment.spaceBetween,
///       children: [
///         Text(label, style: ACUITextStyles.bodyLarge),
///         ACUISwitch(value: value, onChanged: onChanged),
///       ],
///     ),
///   );
/// }
/// ```
///
/// **Responsive sizing:** For mobile, consider larger sizes for easier tapping:
/// ```dart
/// ACUISwitch(
///   value: _value,
///   onChanged: _toggle,
///   width: ACUIResponsive.of(context).isMobile ? 56 : 50,
///   height: ACUIResponsive.of(context).isMobile ? 32 : 28,
/// )
/// ```
///
/// **Accessibility:** Wrap in Semantics for screen readers:
/// ```dart
/// Semantics(
///   label: 'Enable dark mode',
///   toggled: _darkMode,
///   child: ACUISwitch(value: _darkMode, onChanged: _toggle),
/// )
/// ```
///
/// **Performance:** Uses AnimatedContainer and AnimatedPositioned - efficient
/// implicit animations with no concerns.
///
/// ## Common patterns
///
/// **Settings list:**
/// ```dart
/// ListView(
///   children: [
///     ACUICard(
///       child: Column(
///         children: [
///           _switchTile('Notifications', _notifs, _toggleNotifs),
///           Divider(),
///           _switchTile('Auto-save', _autoSave, _toggleAutoSave),
///           Divider(),
///           _switchTile('Dark mode', _darkMode, _toggleDarkMode),
///         ],
///       ),
///     ),
///   ],
/// )
///
/// Widget _switchTile(String label, bool value, ValueChanged<bool> onChanged) {
///   return Padding(
///     padding: EdgeInsets.symmetric(vertical: 12, horizontal: 16),
///     child: Row(
///       mainAxisAlignment: MainAxisAlignment.spaceBetween,
///       children: [
///         Column(
///           crossAxisAlignment: CrossAxisAlignment.start,
///           children: [
///             Text(label, style: ACUITextStyles.bodyLarge),
///             Text('Enable $label feature', style: ACUITextStyles.bodySmall),
///           ],
///         ),
///         ACUISwitch(value: value, onChanged: onChanged),
///       ],
///     ),
///   );
/// }
/// ```
///
/// **Feature toggle with confirmation:**
/// ```dart
/// ACUISwitch(
///   value: _premiumMode,
///   onChanged: (val) async {
///     if (val && !_isPremium) {
///       final upgrade = await showACUIDialog<bool>(
///         context: context,
///         builder: (_) => ACUIDialog(
///           title: Text('Upgrade Required'),
///           content: Text('This feature requires premium.'),
///           actions: [
///             ACUIButton(
///               variant: ACUIButtonVariant.text,
///               onPressed: () => Navigator.pop(context, false),
///               child: Text('Cancel'),
///             ),
///             ACUIButton(
///               onPressed: () => Navigator.pop(context, true),
///               child: Text('Upgrade'),
///             ),
///           ],
///         ),
///       );
///       if (upgrade == true) _handleUpgrade();
///     } else {
///       setState(() => _premiumMode = val);
///     }
///   },
/// )
/// ```
///
/// ## Composition
///
/// Works beautifully with:
/// - `ACUICard`: Group switches in settings cards
/// - `ACUIListTile`: Create labeled switch rows
/// - `ACUIScaffold`: Build settings screens
///
/// ## Platform notes
///
/// - **All platforms:** Consistent sliding animation
/// - **Mobile:** 50x28px is good, consider 56x32px for better touch targets
/// - **Desktop:** Hover effects not built-in (wrap in MouseRegion if desired)
/// - **Keyboard:** No built-in keyboard support
///
/// See also: ACUICheckbox for checkable items, ACUIRadio for single-choice selection
class ACUISwitch extends StatelessWidget {
  const ACUISwitch({
    required this.value,
    required this.onChanged,
    this.activeColor,
    this.inactiveColor,
    this.thumbColor,
    this.width = 50.0,
    this.height = 28.0,
    super.key,
  });

  final bool value;
  final ValueChanged<bool>? onChanged;
  final Color? activeColor;
  final Color? inactiveColor;
  final Color? thumbColor;
  final double width;
  final double height;

  @override
  Widget build(BuildContext context) {
    final theme = ACUITheme.of(context);
    final effectiveActiveColor = activeColor ?? theme.primaryColor;
    final effectiveInactiveColor = inactiveColor ?? theme.borderColor;
    final effectiveThumbColor = thumbColor ?? theme.surfaceColor;

    return GestureDetector(
      onTap: onChanged != null ? () => onChanged!(!value) : null,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        width: width,
        height: height,
        decoration: BoxDecoration(
          color: value ? effectiveActiveColor : effectiveInactiveColor,
          borderRadius: BorderRadius.circular(height / 2),
        ),
        child: Stack(
          children: [
            AnimatedPositioned(
              duration: const Duration(milliseconds: 200),
              curve: Curves.easeInOut,
              left: value ? width - height : 0,
              child: Container(
                width: height,
                height: height,
                decoration: BoxDecoration(
                  color: effectiveThumbColor,
                  shape: BoxShape.circle,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
