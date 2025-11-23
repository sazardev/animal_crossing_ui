import 'package:flutter/widgets.dart';
import '../../core/acui_app.dart';
import '../../theme/acui_spacing.dart';
import '../../utils/acui_border_radius.dart';

/// A card widget with Animal Crossing style - rounded corners and flat colors.
/// Does not use Material or Cupertino dependencies.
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
