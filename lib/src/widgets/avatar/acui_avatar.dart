import 'package:flutter/widgets.dart';

import '../../core/acui_app.dart';
import '../../theme/acui_text_styles.dart';

/// Shape of an [ACUIAvatar].
enum ACUIAvatarShape { circle, square }

/// An Animal Island avatar.
///
/// Placeholder avatars get the signature mint background (`#E6F9F6`), teal
/// glyphs, semibold text and a 2px cream "sticker" ring. Square avatars use an
/// 8px corner radius; circles are fully round.
class ACUIAvatar extends StatelessWidget {
  const ACUIAvatar({
    this.child,
    this.backgroundColor,
    this.foregroundColor,
    this.radius = 20.0,
    this.image,
    this.shape = ACUIAvatarShape.circle,
    this.semanticLabel,
    super.key,
  });

  final Widget? child;
  final Color? backgroundColor;
  final Color? foregroundColor;
  final double radius;
  final ImageProvider? image;
  final ACUIAvatarShape shape;
  final String? semanticLabel;

  @override
  Widget build(BuildContext context) {
    final theme = ACUITheme.of(context);
    final isPlaceholder = image == null;
    final effectiveBackgroundColor =
        backgroundColor ?? theme.primaryBackgroundColor;
    final effectiveForegroundColor = foregroundColor ?? theme.primaryColor;
    final size = radius * 2;

    final Widget content;
    if (image != null) {
      content = DecoratedBox(
        decoration: BoxDecoration(
          shape: shape == ACUIAvatarShape.circle
              ? BoxShape.circle
              : BoxShape.rectangle,
          borderRadius: shape == ACUIAvatarShape.circle
              ? null
              : BorderRadius.circular(8),
          image: DecorationImage(image: image!, fit: BoxFit.cover),
        ),
        child: const SizedBox.expand(),
      );
    } else if (child != null) {
      content = Center(
        child: DefaultTextStyle(
          style: ACUITextStyles.titleMedium.copyWith(
            fontSize: radius * 0.8,
            fontWeight: FontWeight.w600,
            height: 1,
            color: effectiveForegroundColor,
          ),
          maxLines: 1,
          overflow: TextOverflow.clip,
          child: child!,
        ),
      );
    } else {
      content = const SizedBox.expand();
    }

    final avatar = Container(
      width: size,
      height: size,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: isPlaceholder ? effectiveBackgroundColor : null,
        shape: shape == ACUIAvatarShape.circle
            ? BoxShape.circle
            : BoxShape.rectangle,
        borderRadius: shape == ACUIAvatarShape.circle
            ? null
            : BorderRadius.circular(8),
        border: isPlaceholder
            ? Border.all(color: theme.backgroundColor, width: 2)
            : null,
      ),
      clipBehavior: Clip.antiAlias,
      child: content,
    );

    if (semanticLabel != null) {
      return Semantics(label: semanticLabel, image: true, child: avatar);
    }
    return avatar;
  }
}
