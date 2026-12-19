import 'package:flutter/widgets.dart';

import '../../core/acui_app.dart';
import '../../theme/acui_palette.dart';
import '../../theme/acui_reference_tokens.dart';
import '../../theme/acui_text_styles.dart';
import '../../theme/acui_motion.dart';
import '../../utils/acui_shadows.dart';

/// Size of the badge indicator.
enum ACUIBadgeSize { small, medium }

/// A circular or pill-shaped count badge in the island palette.
///
/// Wraps [child] with a badge anchored to its top-right corner (centered on
/// the corner, translated 50% / -50%), outlined with a 2px cream ring and the
/// soft elevation shadow. Set [standalone] to render the badge on its own
/// without ring/shadow, or [isDot] for a plain notification dot.
class ACUIBadge extends StatelessWidget {
  const ACUIBadge({
    this.child,
    this.label,
    this.badgeColor,
    this.textColor,
    this.offset = Offset.zero,
    this.showBadge = true,
    this.islandColor,
    this.size = ACUIBadgeSize.medium,
    this.isDot = false,
    this.standalone = false,
    this.semanticLabel,
    super.key,
  });

  final Widget? child;
  final String? label;
  final Color? badgeColor;
  final Color? textColor;
  final Offset offset;
  final bool showBadge;
  final ACUIIslandColor? islandColor;
  final ACUIBadgeSize size;
  final bool isDot;
  final bool standalone;

  /// Optional accessibility label announced for the badge itself.
  final String? semanticLabel;

  @override
  Widget build(BuildContext context) {
    final theme = ACUITheme.of(context);
    final tone = islandColor;
    final effectiveBadgeColor =
        badgeColor ?? tone?.solid ?? ACUIReferenceColors.badgeDefault;
    final effectiveTextColor =
        textColor ?? tone?.onSolid ?? ACUIReferenceColors.white;
    final isSmall = size == ACUIBadgeSize.small;
    final double diameter = isSmall ? 16 : 20;
    final double fontSize = isSmall ? 9 : 10;
    final bool isCircle = isDot || (label != null && label!.runes.length <= 2);

    Widget indicator = Container(
      height: isDot ? 10 : diameter,
      width: isDot ? 10 : (isCircle ? diameter : null),
      constraints: isDot || isCircle
          ? null
          : BoxConstraints(minWidth: diameter),
      padding: isDot || isCircle
          ? null
          : EdgeInsets.symmetric(horizontal: isSmall ? 4 : 6),
      decoration: BoxDecoration(
        color: effectiveBadgeColor,
        borderRadius: BorderRadius.circular(999),
        border: standalone
            ? null
            : Border.all(color: theme.backgroundColor, width: 2),
        boxShadow: standalone ? null : ACUIShadows.sm,
      ),
      child: isDot || label == null
          ? null
          : isCircle
          ? Center(
              child: Text(
                label!,
                maxLines: 1,
                softWrap: false,
                overflow: TextOverflow.clip,
                style: ACUITextStyles.labelMedium.copyWith(
                  fontSize: fontSize,
                  fontWeight: FontWeight.w700,
                  height: 1,
                  letterSpacing: 0,
                  color: effectiveTextColor,
                ),
              ),
            )
          : Row(
              mainAxisSize: MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  label!,
                  maxLines: 1,
                  softWrap: false,
                  style: ACUITextStyles.labelMedium.copyWith(
                    fontSize: fontSize,
                    fontWeight: FontWeight.w700,
                    height: 1,
                    color: effectiveTextColor,
                  ),
                ),
              ],
            ),
    );

    final badgeDescription =
        semanticLabel ??
        (isDot
            ? 'Notification'
            : (label == null ? 'Badge' : '$label notifications'));
    indicator = Semantics(
      container: true,
      label: badgeDescription,
      child: ExcludeSemantics(child: indicator),
    );

    if (!standalone) {
      indicator = TweenAnimationBuilder<double>(
        key: ValueKey(label),
        tween: Tween<double>(begin: 0.6, end: 1),
        duration: ACUIAnimations.normal,
        curve: ACUIAnimations.standard,
        builder: (context, value, child) {
          return Opacity(
            opacity: value.clamp(0.0, 1.0),
            child: Transform.scale(scale: value, child: child),
          );
        },
        child: indicator,
      );
    }

    if (standalone || child == null) return indicator;

    return Stack(
      clipBehavior: Clip.none,
      children: [
        child!,
        if (showBadge)
          Positioned(
            right: offset.dx,
            top: offset.dy,
            child: FractionalTranslation(
              translation: const Offset(0.5, -0.5),
              child: indicator,
            ),
          ),
      ],
    );
  }
}
