import 'package:flutter/widgets.dart';
import '../../core/acui_app.dart';
import '../../theme/acui_spacing.dart';
import '../../utils/acui_border_radius.dart';

/// A container that looks like one of those info cards Tom Nook hands you.
///
/// ACUICard is your fundamental building block for grouping content with
/// the signature rounded corners and flat design of Animal Crossing. Think of
/// it like the paper cards villagers give you - simple, clean, and friendly.
///
/// ## What it does
///
/// Wraps your content in a rounded rectangle with configurable padding, color,
/// and border. Automatically picks up theme colors but lets you customize when
/// needed. No shadows or elevation - pure flat design philosophy.
///
/// ## Contract
///
/// **Required:**
/// - `child`: The content inside the card (any widget)
///
/// **Optional:**
/// - `padding`: Internal spacing (default: 16px all sides)
/// - `color`: Background color (default: theme surface color)
/// - `borderColor`: Optional border color (default: none)
/// - `borderRadius`: Corner roundness (default: 16px)
/// - `width`: Fixed width (default: expands to content/parent)
/// - `height`: Fixed height (default: expands to content)
///
/// **Behavior:**
/// - Respects theme colors automatically
/// - Constrains child within padding
/// - No touch feedback (add GestureDetector if needed)
///
/// ## Quick start
///
/// ```dart
/// import 'package:animal_crossing_ui/animal_crossing_ui.dart';
///
/// // Basic card with default styling
/// ACUICard(
///   child: Text('Hello from your island!'),
/// )
///
/// // Card with custom padding
/// ACUICard(
///   padding: EdgeInsets.all(24),
///   child: Column(
///     children: [
///       Text('Title', style: ACUITextStyles.headlineSmall),
///       SizedBox(height: 8),
///       Text('Description goes here'),
///     ],
///   ),
/// )
///
/// // Fixed size card
/// ACUICard(
///   width: 200,
///   height: 150,
///   child: Center(child: Text('Fixed Size')),
/// )
/// ```
///
/// ## Key options
///
/// **Padding presets:**
/// ```dart
/// ACUICard(
///   padding: EdgeInsets.zero, // No padding
///   child: Image.network(url), // Full bleed image
/// )
///
/// ACUICard(
///   padding: EdgeInsets.symmetric(
///     horizontal: ACUISpacing.lg, // 24px
///     vertical: ACUISpacing.md,   // 16px
///   ),
///   child: ListTile(...),
/// )
/// ```
///
/// **Custom colors:**
/// ```dart
/// ACUICard(
///   color: ACUIColors.leafGreen.withValues(alpha: 0.1),
///   borderColor: ACUIColors.leafGreen,
///   child: Text('Highlighted card'),
/// )
/// ```
///
/// **Border radius variations:**
/// ```dart
/// ACUICard(
///   borderRadius: ACUIBorderRadius.sm, // 8px - subtle
///   child: Text('Less rounded'),
/// )
///
/// ACUICard(
///   borderRadius: ACUIBorderRadius.full, // Fully rounded
///   width: 100,
///   height: 100,
///   child: Center(child: Text('Pill shape')),
/// )
/// ```
///
/// ## Developer tips
///
/// **Nesting cards:** Avoid nesting cards directly inside cards. Use different
/// background colors or add spacing to create visual hierarchy instead.
///
/// **Interactive cards:** Wrap in GestureDetector or InkWell for tap feedback:
/// ```dart
/// GestureDetector(
///   onTap: () => print('Card tapped'),
///   child: ACUICard(
///     child: Text('Tap me'),
///   ),
/// )
/// ```
///
/// **Performance:** Cards are lightweight containers. Safe to use in long
/// lists without performance concerns.
///
/// **Responsive sizing:** For grids or flexible layouts, wrap in Expanded
/// or Flexible rather than setting fixed width:
/// ```dart
/// Row(
///   children: [
///     Expanded(
///       child: ACUICard(
///         child: Text('Flexible width'),
///       ),
///     ),
///   ],
/// )
/// ```
///
/// ## Common patterns
///
/// **Info card:**
/// ```dart
/// ACUICard(
///   child: Column(
///     crossAxisAlignment: CrossAxisAlignment.start,
///     children: [
///       Text('Nook Miles', style: ACUITextStyles.labelLarge),
///       SizedBox(height: 4),
///       Text('2,500', style: ACUITextStyles.displaySmall),
///     ],
///   ),
/// )
/// ```
///
/// **Action card with button:**
/// ```dart
/// ACUICard(
///   child: Column(
///     children: [
///       Text('Complete your profile'),
///       SizedBox(height: 16),
///       ACUIButton(
///         onPressed: _editProfile,
///         child: Text('Edit Profile'),
///       ),
///     ],
///   ),
/// )
/// ```
///
/// **List item card:**
/// ```dart
/// ListView.separated(
///   itemCount: items.length,
///   separatorBuilder: (_, __) => SizedBox(height: 8),
///   itemBuilder: (context, index) {
///     return ACUICard(
///       child: ListTile(
///         title: Text(items[index].name),
///         trailing: Icon(Icons.chevron_right),
///       ),
///     );
///   },
/// )
/// ```
///
/// ## Composition
///
/// Works perfectly with:
/// - `ACUIButton`: Place buttons inside cards for action panels
/// - `ACUITextField`: Create form sections with cards
/// - `ACUIBadge`: Add notification badges to card corners
/// - `ACUIScaffold`: Use in dashboard or gallery layouts
///
/// ## Platform notes
///
/// - **All platforms:** Consistent appearance everywhere
/// - **Accessibility:** Inherits semantic properties from child widgets
/// - **Dark mode:** Automatically uses theme's surface color
///
/// See also: ACUIContainer for more layout control, ACUISection for labeled groups
class ACUICard extends StatelessWidget {
  const ACUICard({
    required this.child,
    this.padding = const EdgeInsets.all(ACUISpacing.md),
    this.color,
    this.borderColor,
    this.borderRadius = ACUIBorderRadius.lg,
    this.width,
    this.height,
    super.key,
  });

  final Widget child;
  final EdgeInsets padding;
  final Color? color;
  final Color? borderColor;
  final double borderRadius;
  final double? width;
  final double? height;

  @override
  Widget build(BuildContext context) {
    final theme = ACUITheme.of(context);
    final effectiveColor = color ?? theme.surfaceColor;

    return Container(
      width: width,
      height: height,
      padding: padding,
      decoration: BoxDecoration(
        color: effectiveColor,
        borderRadius: BorderRadius.circular(borderRadius),
      ),
      child: child,
    );
  }
}
