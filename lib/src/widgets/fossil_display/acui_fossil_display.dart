import 'package:flutter/widgets.dart';

import '../../core/acui_app.dart';
import '../../theme/acui_color_utils.dart';
import '../../theme/acui_reference_tokens.dart';
import '../../theme/acui_spacing.dart';
import '../../theme/acui_text_styles.dart';
import '../../utils/acui_border_radius.dart';
import '../common/acui_svg_icon.dart';

/// A fossil display tile for museum donations with painted bone placeholder
/// artwork and a donated check badge (no emoji/icon fonts).
class ACUIFossilDisplay extends StatelessWidget {
  const ACUIFossilDisplay({
    required this.name,
    required this.isDonated,
    this.icon,
    this.onTap,
    this.size = 100,
    super.key,
  });

  final String name;
  final bool isDonated;
  final Widget? icon;
  final VoidCallback? onTap;
  final double size;

  @override
  Widget build(BuildContext context) {
    final theme = ACUITheme.of(context);
    final checkForeground = acuiForegroundOn(
      theme.successColor,
      light: ACUIReferenceColors.white,
    );

    return Semantics(
      container: true,
      button: onTap != null,
      label: '$name. ${isDonated ? 'Donated' : 'Not donated'}',
      child: ExcludeSemantics(
        child: GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: onTap,
          child: Container(
            width: size,
            padding: const EdgeInsets.all(ACUISpacing.sm),
            decoration: BoxDecoration(
              color: theme.contentColor,
              borderRadius: BorderRadius.circular(ACUIBorderRadius.md),
              border: Border.all(color: theme.borderLightColor, width: 1.5),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: size - 32,
                  height: size - 32,
                  decoration: BoxDecoration(
                    color: isDonated
                        ? theme.successColor.withValues(alpha: 0.12)
                        : theme.backgroundColor,
                    borderRadius: BorderRadius.circular(
                      ACUIBorderRadius.sm,
                    ),
                  ),
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      icon ??
                          CustomPaint(
                            size: Size.square((size - 32) * 0.52),
                            painter: _FossilBonePainter(
                              color: isDonated
                                  ? theme.successColor
                                  : theme.textDisabledColor,
                            ),
                          ),
                      if (isDonated)
                        Positioned(
                          top: 4,
                          right: 4,
                          child: Container(
                            width: 20,
                            height: 20,
                            alignment: Alignment.center,
                            decoration: BoxDecoration(
                              color: theme.successColor,
                              shape: BoxShape.circle,
                            ),
                            child: ACUISvgIcon(
                              ACUISvgIcons.check,
                              size: 12,
                              color: checkForeground,
                            ),
                          ),
                        ),
                    ],
                  ),
                ),
                const SizedBox(height: ACUISpacing.xs),
                Text(
                  name,
                  style: ACUITextStyles.labelSmall.copyWith(
                    color: theme.textColor,
                  ),
                  textAlign: TextAlign.center,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _FossilBonePainter extends CustomPainter {
  const _FossilBonePainter({required this.color});

  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.fill;
    final w = size.width;
    final h = size.height;
    canvas.save();
    canvas.translate(w / 2, h / 2);
    canvas.rotate(-0.6);
    final shaft = Rect.fromCenter(
      center: Offset.zero,
      width: w * 0.58,
      height: h * 0.18,
    );
    canvas.drawRRect(
      RRect.fromRectAndRadius(shaft, Radius.circular(h * 0.09)),
      paint,
    );
    for (final side in [-1.0, 1.0]) {
      final x = side * w * 0.29;
      canvas.drawCircle(Offset(x, -h * 0.1), w * 0.11, paint);
      canvas.drawCircle(Offset(x, h * 0.1), w * 0.11, paint);
    }
    canvas.restore();
  }

  @override
  bool shouldRepaint(_FossilBonePainter oldDelegate) =>
      oldDelegate.color != color;
}
