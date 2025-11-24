import 'package:flutter/widgets.dart';
import '../../core/acui_app.dart';

/// A styled container - like a simple box for organizing your items.
///
/// ACUIContainer wraps Flutter's Container with sensible ACUI defaults:
/// rounded corners and surface color. Use it when ACUICard feels too heavy
/// or you need more layout control.
///
/// ## What it does
///
/// Provides a box with configurable dimensions, padding, margins, colors,
/// and border radius. Defaults to theme surface color and 12px rounded corners.
///
/// ## Contract
///
/// **All props optional:**
/// - `child`: Content widget
/// - `width`: Fixed width
/// - `height`: Fixed height
/// - `padding`: Internal spacing
/// - `margin`: External spacing
/// - `color`: Background color (default: theme surface)
/// - `borderRadius`: Corner rounding (default: 12px all corners)
/// - `alignment`: Child alignment within container
///
/// ## Quick start
///
/// ```dart
/// import 'package:animal_crossing_ui/animal_crossing_ui.dart';
///
/// // Basic container
/// ACUIContainer(
///   child: Text('Hello'),
/// )
///
/// // Fixed size with padding
/// ACUIContainer(
///   width: 200,
///   height: 100,
///   padding: EdgeInsets.all(16),
///   child: Center(child: Text('Centered')),
/// )
///
/// // Custom color and radius
/// ACUIContainer(
///   color: ACUIColors.leafGreen.withValues(alpha: 0.1),
///   borderRadius: BorderRadius.circular(20),
///   padding: EdgeInsets.all(24),
///   child: Text('Custom styled'),
/// )
/// ```
///
/// ## Developer tips
///
/// **ACUICard vs ACUIContainer:** Use ACUICard for content grouping with default
/// padding. Use ACUIContainer for custom layouts or when you need full control:
/// ```dart
/// // Good - card for standard content
/// ACUICard(child: Text('Info'))
///
/// // Good - container for custom layout
/// ACUIContainer(
///   width: 100,
///   height: 100,
///   alignment: Alignment.center,
///   child: Icon(Icons.star),
/// )
/// ```
///
/// **Performance:** Lightweight wrapper around Container - no concerns.
///
/// ## Common patterns
///
/// **Color accent:**
/// ```dart
/// ACUIContainer(
///   color: ACUIColors.skyBlue.withValues(alpha: 0.2),
///   padding: EdgeInsets.all(12),
///   child: Row(
///     children: [
///       Icon(Icons.info),
///       SizedBox(width: 8),
///       Text('Information'),
///     ],
///   ),
/// )
/// ```
///
/// See also: ACUICard (standard content container), Container (Flutter's base widget)
class ACUIContainer extends StatelessWidget {
  const ACUIContainer({
    this.child,
    this.width,
    this.height,
    this.padding,
    this.margin,
    this.color,
    this.borderRadius,
    this.alignment,
    super.key,
  });

  final Widget? child;
  final double? width;
  final double? height;
  final EdgeInsetsGeometry? padding;
  final EdgeInsetsGeometry? margin;
  final Color? color;
  final BorderRadius? borderRadius;
  final AlignmentGeometry? alignment;

  @override
  Widget build(BuildContext context) {
    final themeData = ACUITheme.of(context);

    return Container(
      width: width,
      height: height,
      padding: padding,
      margin: margin,
      alignment: alignment,
      decoration: BoxDecoration(
        color: color ?? themeData.surfaceColor,
        borderRadius: borderRadius ?? BorderRadius.circular(12),
      ),
      child: child,
    );
  }
}
