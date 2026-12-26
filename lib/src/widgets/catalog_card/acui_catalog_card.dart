import 'package:flutter/widgets.dart';

import '../../core/acui_app.dart';
import '../../feedback/acui_sound.dart';
import '../../feedback/acui_sound_scope.dart';
import '../../theme/acui_color_utils.dart';
import '../../theme/acui_reference_tokens.dart';
import '../../theme/acui_spacing.dart';
import '../../theme/acui_text_styles.dart';
import '../../utils/acui_border_radius.dart';
import '../../utils/acui_responsive.dart';
import '../common/acui_svg_icon.dart';

/// A catalog card with painted placeholder artwork, price in Bells and an
/// optional owned check badge (custom SVG/check painter, no emoji).
class ACUICatalogCard extends StatelessWidget {
  const ACUICatalogCard({
    required this.name,
    required this.price,
    this.image,
    this.isOwned = false,
    this.category,
    this.onTap,
    this.backgroundColor,
    this.ownedBadgeColor,
    super.key,
  });

  final String name;
  final int price;
  final Widget? image;
  final bool isOwned;
  final String? category;
  final VoidCallback? onTap;
  final Color? backgroundColor;
  final Color? ownedBadgeColor;

  @override
  Widget build(BuildContext context) {
    final theme = ACUITheme.of(context);
    final isMobile = ACUIResponsive.isMobile(context);
    final cardWidth = ACUIResponsive.value<double>(
      context: context,
      mobile: 130.0,
      tablet: 140.0,
      desktop: 150.0,
    );
    final badgeColor = ownedBadgeColor ?? theme.successColor;
    final badgeForeground = acuiForegroundOn(
      badgeColor,
      light: ACUIReferenceColors.white,
    );
    final label = [
      name,
      ?category,
      '$price Bells',
      if (isOwned) 'Owned',
    ].join('. ');

    return Semantics(
      container: true,
      button: onTap != null,
      label: label,
      child: ExcludeSemantics(
        child: GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: onTap == null
              ? null
              : () {
                  ACUISounds.play(context, ACUISound.tap);
                  onTap!();
                },
          child: Container(
            width: cardWidth,
            decoration: BoxDecoration(
              color: backgroundColor ?? theme.contentColor,
              borderRadius: BorderRadius.circular(ACUIBorderRadius.md),
              border: Border.all(color: theme.borderLightColor, width: 1.5),
            ),
            clipBehavior: Clip.antiAlias,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Stack(
                  children: [
                    Container(
                      height: cardWidth * 0.85,
                      width: double.infinity,
                      color: theme.backgroundColor,
                      child: image != null
                          ? ClipRRect(
                              borderRadius: const BorderRadius.only(
                                topLeft: Radius.circular(ACUIBorderRadius.md),
                                topRight: Radius.circular(ACUIBorderRadius.md),
                              ),
                              child: image,
                            )
                          : CustomPaint(
                              painter: _PackageGlyphPainter(
                                color: theme.textDisabledColor,
                              ),
                            ),
                    ),
                    if (isOwned)
                      Positioned(
                        top: 8,
                        right: 8,
                        child: Container(
                          width: 22,
                          height: 22,
                          alignment: Alignment.center,
                          decoration: BoxDecoration(
                            color: badgeColor,
                            shape: BoxShape.circle,
                          ),
                          child: ACUISvgIcon(
                            ACUISvgIcons.check,
                            size: 13,
                            color: badgeForeground,
                          ),
                        ),
                      ),
                  ],
                ),
                Padding(
                  padding: const EdgeInsets.all(ACUISpacing.sm),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      if (category != null) ...[
                        Text(
                          category!,
                          style: ACUITextStyles.labelSmall.copyWith(
                            color: theme.textMutedColor,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                        const SizedBox(height: 2),
                      ],
                      Text(
                        name,
                        style:
                            (isMobile
                                    ? ACUITextStyles.bodySmall
                                    : ACUITextStyles.bodyMedium)
                                .copyWith(
                                  color: theme.textColor,
                                  fontWeight: FontWeight.w600,
                                ),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                      const SizedBox(height: 4),
                      Row(
                        children: [
                          CustomPaint(
                            size: const Size(14, 14),
                            painter: _CatalogBellPainter(
                              color: theme.primaryColor,
                            ),
                          ),
                          const SizedBox(width: 4),
                          Flexible(
                            child: Text(
                              '$price',
                              style:
                                  (isMobile
                                          ? ACUITextStyles.bodySmall
                                          : ACUITextStyles.bodyMedium)
                                      .copyWith(
                                        color: theme.primaryColor,
                                        fontWeight: FontWeight.w700,
                                      ),
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _PackageGlyphPainter extends CustomPainter {
  const _PackageGlyphPainter({required this.color});

  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;
    final box = Rect.fromCenter(
      center: Offset(w / 2, h / 2),
      width: w * 0.3,
      height: h * 0.26,
    );
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.4
      ..strokeJoin = StrokeJoin.round
      ..strokeCap = StrokeCap.round;
    canvas.drawRRect(
      RRect.fromRectAndRadius(box, const Radius.circular(4)),
      paint,
    );
    canvas.drawLine(
      Offset(box.left, box.top + box.height * 0.32),
      Offset(box.right, box.top + box.height * 0.32),
      paint,
    );
    canvas.drawLine(
      Offset(box.center.dx, box.top + box.height * 0.32),
      Offset(box.center.dx, box.top + box.height * 0.46),
      paint,
    );
  }

  @override
  bool shouldRepaint(_PackageGlyphPainter oldDelegate) =>
      oldDelegate.color != color;
}

class _CatalogBellPainter extends CustomPainter {
  const _CatalogBellPainter({required this.color});

  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;
    final fill = Paint()..color = color;
    final dome = Path()
      ..moveTo(w * 0.16, h * 0.72)
      ..quadraticBezierTo(w * 0.26, h * 0.56, w * 0.26, h * 0.38)
      ..quadraticBezierTo(w * 0.5, h * 0.12, w * 0.74, h * 0.38)
      ..quadraticBezierTo(w * 0.74, h * 0.56, w * 0.84, h * 0.72)
      ..close();
    canvas.drawPath(dome, fill);
    canvas.drawCircle(Offset(w * 0.5, h * 0.82), w * 0.09, fill);
    canvas.drawCircle(Offset(w * 0.5, h * 0.2), w * 0.06, fill);
  }

  @override
  bool shouldRepaint(_CatalogBellPainter oldDelegate) =>
      oldDelegate.color != color;
}
