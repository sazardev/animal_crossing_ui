import 'package:flutter/widgets.dart';

import '../../utils/acui_border_radius.dart';
import '../../utils/acui_shadows.dart';
import '../common/acui_blob_clipper.dart';

/// Shared modal surface supporting the organic blob ("game") silhouette and
/// the rounded-rectangle variant.
class ACUIModalSurface extends StatelessWidget {
  const ACUIModalSurface({
    required this.child,
    required this.backgroundColor,
    required this.padding,
    this.gameShape = true,
    this.maxWidth,
    this.maxHeight,
    super.key,
  });

  final Widget child;
  final Color backgroundColor;
  final EdgeInsets padding;
  final bool gameShape;
  final double? maxWidth;
  final double? maxHeight;

  @override
  Widget build(BuildContext context) {
    final content = Padding(padding: padding, child: child);
    final Widget surface;
    if (gameShape) {
      surface = ClipPath(
        clipper: ACUIBlobClipper(),
        child: ColoredBox(color: backgroundColor, child: content),
      );
    } else {
      surface = Container(
        decoration: BoxDecoration(
          color: backgroundColor,
          borderRadius: BorderRadius.circular(ACUIBorderRadius.modal),
          boxShadow: ACUIShadows.xl,
        ),
        child: content,
      );
    }

    return ConstrainedBox(
      constraints: BoxConstraints(
        maxWidth: maxWidth ?? double.infinity,
        maxHeight: maxHeight ?? double.infinity,
      ),
      child: surface,
    );
  }
}
