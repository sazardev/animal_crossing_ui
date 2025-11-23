import 'package:flutter/widgets.dart';
import '../../core/acui_app.dart';

/// A divider widget with Animal Crossing style.
/// Does not use Material or Cupertino dependencies.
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

/// A vertical divider widget with Animal Crossing style.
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
