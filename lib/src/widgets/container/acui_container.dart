import 'package:flutter/widgets.dart';
import '../../core/acui_app.dart';

/// A flexible container widget with Animal Crossing flat design.
/// Simple, clean, and customizable - perfect for wrapping content.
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
