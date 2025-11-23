import 'package:flutter/widgets.dart';

/// Simple icon rendering without Material dependencies.
///
/// ## What it does
///
/// Renders IconData (font icons) as text using the icon's font family. This is
/// a lightweight alternative to Material's Icon widget, maintaining the ACUI
/// philosophy of zero Material/Cupertino dependencies.
///
/// ## Contract
///
/// - **icon**: IconData to render (required) - use Icons from material_icons or custom fonts
/// - **size**: Icon size in logical pixels (optional, uses default text size if null)
/// - **color**: Icon color (optional, inherits from parent if null)
///
/// Rendering: Uses Text widget with icon font family and codePoint. Enables
/// ligatures for proper icon display.
///
/// ## Quick start
///
/// ```dart
/// // Basic icon
/// ACUIIcon(Icons.home, size: 24, color: theme.primaryColor)
///
/// // Icon without explicit size (inherits)
/// ACUIIcon(Icons.favorite)
///
/// // Large icon
/// ACUIIcon(Icons.star, size: 48, color: theme.warningColor)
///
/// // Icon inheriting color from parent
/// DefaultTextStyle(
///   style: TextStyle(color: Colors.red),
///   child: ACUIIcon(Icons.error, size: 20),
/// )
/// ```
///
/// ## Developer tips
///
/// **Material Icons**: This works with Icons class from 'package:flutter/material.dart':
/// ```dart
/// import 'package:flutter/material.dart' show Icons;
/// ACUIIcon(Icons.check_circle, size: 24)
/// ```
///
/// **Custom icon fonts**: Provide IconData with custom font family:
/// ```dart
/// const customIcon = IconData(0xe900, fontFamily: 'CustomIcons');
/// ACUIIcon(customIcon, size: 24)
/// ```
///
/// **Why not Material Icon?**: Material's Icon widget pulls in Material theme
/// dependencies. ACUIIcon is a pure widget using only Text and IconData.
///
/// **Accessibility**: Icons alone aren't accessible. Wrap in Semantics:
/// ```dart
/// Semantics(
///   label: 'Settings',
///   button: true,
///   child: GestureDetector(
///     onTap: openSettings,
///     child: ACUIIcon(Icons.settings, size: 24),
///   ),
/// )
/// ```
///
/// ## Common patterns
///
/// **Button icons**:
/// ```dart
/// ACUIButton(
///   label: 'Save',
///   leading: ACUIIcon(Icons.save, size: 20),
///   onPressed: () {},
/// )
/// ```
///
/// **List tile icons**:
/// ```dart
/// ACUIListTile(
///   leading: ACUIIcon(Icons.person, size: 24),
///   title: Text('Profile'),
///   trailing: ACUIIcon(Icons.chevron_right, size: 20),
/// )
/// ```
///
/// **Status indicators**:
/// ```dart
/// Row(
///   children: [
///     ACUIIcon(
///       Icons.check_circle,
///       size: 16,
///       color: theme.successColor,
///     ),
///     SizedBox(width: ACUISpacing.xs),
///     Text('Verified'),
///   ],
/// )
/// ```
///
/// ## Composition
///
/// Works with any IconData source (Material Icons, custom fonts, etc.)
///
/// ## Platform notes
///
/// - Renders as Text with icon font family
/// - No Material dependencies
/// - FontFeature.enable('liga') ensures proper icon ligatures
/// - Works identically on all platforms
///
/// See also: [IconData], [Text]
class ACUIIcon extends StatelessWidget {
  const ACUIIcon(this.icon, {this.size, this.color, super.key});

  final IconData icon;
  final double? size;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    return Text(
      String.fromCharCode(icon.codePoint),
      style: TextStyle(
        fontFamily: icon.fontFamily,
        package: icon.fontPackage,
        fontSize: size,
        color: color,
        fontFeatures: const [FontFeature.enable('liga')],
      ),
    );
  }
}
