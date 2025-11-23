import 'package:flutter/widgets.dart';
import '../../core/acui_app.dart';

/// A horizontal line separator like the paths on your island.
///
/// ACUIDivider creates a simple horizontal line for visually separating content.
/// Uses flat design with configurable thickness and color.
///
/// ## What it does
///
/// Displays a horizontal line with optional indentation from sides. Takes up
/// vertical space equal to its height (or thickness if height not specified).
///
/// ## Contract
///
/// **All props optional:**
/// - `color`: Line color (default: theme border color)
/// - `thickness`: Line thickness in pixels (default: 2)
/// - `indent`: Left margin in pixels (default: 0)
/// - `endIndent`: Right margin in pixels (default: 0)
/// - `height`: Total height including spacing (default: equals thickness)
///
/// ## Quick start
///
/// ```dart
/// import 'package:animal_crossing_ui/animal_crossing_ui.dart';
///
/// // Basic divider
/// Column(
///   children: [
///     Text('Section 1'),
///     ACUIDivider(),
///     Text('Section 2'),
///   ],
/// )
///
/// // With indentation
/// ACUIDivider(
///   indent: 16,
///   endIndent: 16,
/// )
///
/// // Custom color and thickness
/// ACUIDivider(
///   color: ACUIColors.accentRed,
///   thickness: 4,
/// )
/// ```
///
/// ## Developer tips
///
/// **In lists:** Separate list items:
/// ```dart
/// Column(
///   children: [
///     ListTile(title: Text('Item 1')),
///     ACUIDivider(),
///     ListTile(title: Text('Item 2')),
///     ACUIDivider(),
///     ListTile(title: Text('Item 3')),
///   ],
/// )
/// ```
///
/// **ListView.separated:** Use with separated for cleaner code:
/// ```dart
/// ListView.separated(
///   itemCount: items.length,
///   separatorBuilder: (_, __) => ACUIDivider(),
///   itemBuilder: (_, index) => ListTile(title: Text(items[index])),
/// )
/// ```
///
/// ## Common patterns
///
/// **Settings sections:**
/// ```dart
/// Column(
///   children: [
///     Text('General', style: ACUITextStyles.headlineSmall),
///     SizedBox(height: 8),
///     _buildSetting('Dark mode', _darkMode),
///     _buildSetting('Notifications', _notifs),
///     SizedBox(height: 16),
///     ACUIDivider(),
///     SizedBox(height: 16),
///     Text('Privacy', style: ACUITextStyles.headlineSmall),
///     _buildSetting('Analytics', _analytics),
///   ],
/// )
/// ```
///
/// See also: ACUIVerticalDivider for vertical separation
class ACUIDivider extends StatelessWidget {
  const ACUIDivider({
    this.color,
    this.thickness = 2.0,
    this.indent = 0.0,
    this.endIndent = 0.0,
    this.height,
    super.key,
  });

  final Color? color;
  final double thickness;
  final double indent;
  final double endIndent;
  final double? height;

  @override
  Widget build(BuildContext context) {
    final theme = ACUITheme.of(context);
    final effectiveColor = color ?? theme.borderColor;

    return SizedBox(
      height: height ?? thickness,
      child: Center(
        child: Container(
          height: thickness,
          margin: EdgeInsets.only(left: indent, right: endIndent),
          decoration: BoxDecoration(color: effectiveColor),
        ),
      ),
    );
  }
}

/// A vertical line separator for side-by-side content.
///
/// ACUIVerticalDivider creates a vertical line for separating columns or
/// horizontal layouts. Works like ACUIDivider but oriented vertically.
///
/// ## What it does
///
/// Displays a vertical line with optional indentation from top/bottom. Takes
/// up horizontal space equal to its width (or thickness if width not specified).
///
/// ## Contract
///
/// **All props optional:**
/// - `color`: Line color (default: theme border color)
/// - `thickness`: Line thickness in pixels (default: 2)
/// - `indent`: Top margin in pixels (default: 0)
/// - `endIndent`: Bottom margin in pixels (default: 0)
/// - `width`: Total width including spacing (default: equals thickness)
///
/// ## Quick start
///
/// ```dart
/// import 'package:animal_crossing_ui/animal_crossing_ui.dart';
///
/// // Basic vertical divider
/// Row(
///   children: [
///     Text('Left'),
///     ACUIVerticalDivider(),
///     Text('Right'),
///   ],
/// )
///
/// // In sidebar layout
/// Row(
///   children: [
///     SidebarContent(),
///     ACUIVerticalDivider(indent: 16, endIndent: 16),
///     Expanded(child: MainContent()),
///   ],
/// )
/// ```
///
/// See also: ACUIDivider for horizontal separation
class ACUIVerticalDivider extends StatelessWidget {
  const ACUIVerticalDivider({
    this.color,
    this.thickness = 2.0,
    this.indent = 0.0,
    this.endIndent = 0.0,
    this.width,
    super.key,
  });

  final Color? color;
  final double thickness;
  final double indent;
  final double endIndent;
  final double? width;

  @override
  Widget build(BuildContext context) {
    final theme = ACUITheme.of(context);
    final effectiveColor = color ?? theme.borderColor;

    return SizedBox(
      width: width ?? thickness,
      child: Center(
        child: Container(
          width: thickness,
          margin: EdgeInsets.only(top: indent, bottom: endIndent),
          decoration: BoxDecoration(color: effectiveColor),
        ),
      ),
    );
  }
}
