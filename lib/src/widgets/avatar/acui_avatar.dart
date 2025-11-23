import 'package:flutter/widgets.dart';
import '../../core/acui_app.dart';
import '../../theme/acui_text_styles.dart';

/// An avatar widget with Animal Crossing style.
/// Does not use Material or Cupertino dependencies.
class ACUIAvatar extends StatelessWidget {
  const ACUIAvatar({
    this.child,
    this.backgroundColor,
    this.foregroundColor,
    this.radius = 20.0,
    this.image,
    super.key,
  });

  final Widget? child;
  final Color? backgroundColor;
  final Color? foregroundColor;
  final double radius;
  final ImageProvider? image;

  @override
  Widget build(BuildContext context) {
    final theme = ACUITheme.of(context);
    final effectiveBackgroundColor = backgroundColor ?? theme.primaryColor;
    final effectiveForegroundColor = foregroundColor ?? theme.surfaceColor;

    return Container(
      width: radius * 2,
      height: radius * 2,
      decoration: BoxDecoration(
        color: image == null ? effectiveBackgroundColor : null,
        shape: BoxShape.circle,
        image: image != null
            ? DecorationImage(image: image!, fit: BoxFit.cover)
            : null,
      ),
      child: image == null && child != null
          ? Center(
              child: DefaultTextStyle(
                style: ACUITextStyles.titleMedium.copyWith(
                  color: effectiveForegroundColor,
                ),
                child: child!,
              ),
            )
          : null,
    );
  }
}
