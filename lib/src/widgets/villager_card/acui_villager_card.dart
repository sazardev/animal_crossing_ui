import 'dart:math' as math;

import 'package:flutter/widgets.dart';

import '../../core/acui_app.dart';
import '../../feedback/acui_sound.dart';
import '../../feedback/acui_sound_scope.dart';
import '../../theme/acui_color_utils.dart';
import '../../theme/acui_palette.dart';
import '../../theme/acui_reference_tokens.dart';
import '../../theme/acui_spacing.dart';
import '../../theme/acui_text_styles.dart';
import '../../utils/acui_border_radius.dart';
import '../../utils/acui_responsive.dart';

/// Villager personality types.
enum VillagerPersonality {
  lazy,
  jock,
  cranky,
  smug,
  normal,
  peppy,
  snooty,
  sisterly,
}

/// A villager profile card with island palette badge, painted portrait
/// placeholder (no emoji/icon fonts), catchphrase bubble and optional
/// favorite marker.
class ACUIVillagerCard extends StatelessWidget {
  const ACUIVillagerCard({
    required this.name,
    required this.personality,
    this.species,
    this.photo,
    this.catchphrase,
    this.isFavorite = false,
    this.onTap,
    super.key,
  });

  final String name;
  final VillagerPersonality personality;
  final String? species;
  final Widget? photo;
  final String? catchphrase;
  final bool isFavorite;
  final VoidCallback? onTap;

  ACUIIslandColor get _tone => switch (personality) {
    VillagerPersonality.lazy => ACUIIslandColor.appGreen,
    VillagerPersonality.jock => ACUIIslandColor.appOrange,
    VillagerPersonality.cranky => ACUIIslandColor.appBlue,
    VillagerPersonality.smug => ACUIIslandColor.purple,
    VillagerPersonality.normal => ACUIIslandColor.appPink,
    VillagerPersonality.peppy => ACUIIslandColor.appTeal,
    VillagerPersonality.snooty => ACUIIslandColor.brown,
    VillagerPersonality.sisterly => ACUIIslandColor.appRed,
  };

  String get _personalityName => switch (personality) {
    VillagerPersonality.lazy => 'Lazy',
    VillagerPersonality.jock => 'Jock',
    VillagerPersonality.cranky => 'Cranky',
    VillagerPersonality.smug => 'Smug',
    VillagerPersonality.normal => 'Normal',
    VillagerPersonality.peppy => 'Peppy',
    VillagerPersonality.snooty => 'Snooty',
    VillagerPersonality.sisterly => 'Sisterly',
  };

  @override
  Widget build(BuildContext context) {
    final theme = ACUITheme.of(context);
    final isMobile = ACUIResponsive.isMobile(context);
    final cardWidth = ACUIResponsive.value<double>(
      context: context,
      mobile: 160.0,
      tablet: 180.0,
      desktop: 190.0,
    );
    final photoSize = ACUIResponsive.value<double>(
      context: context,
      mobile: 90.0,
      tablet: 100.0,
      desktop: 100.0,
    );
    final tone = _tone;
    final badgeForeground = acuiForegroundOn(
      tone.solid,
      light: ACUIReferenceColors.white,
    );
    final label = [
      name,
      '$_personalityName personality',
      ?species,
      if (catchphrase != null) '"$catchphrase"',
      if (isFavorite) 'Favorite',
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
            padding: EdgeInsets.all(
              isMobile ? ACUISpacing.sm : ACUISpacing.md,
            ),
            decoration: BoxDecoration(
              color: theme.contentColor,
              borderRadius: BorderRadius.circular(ACUIBorderRadius.lg),
              border: Border.all(color: theme.borderLightColor, width: 1.5),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Stack(
                  clipBehavior: Clip.none,
                  children: [
                    Container(
                      width: photoSize,
                      height: photoSize,
                      decoration: BoxDecoration(
                        color: tone.tagSoftBackground,
                        shape: BoxShape.circle,
                      ),
                      child:
                          photo ??
                          CustomPaint(
                            painter: _VillagerFacePainter(
                              color: tone.tagSoftText,
                              accent: tone.solid,
                            ),
                          ),
                    ),
                    if (isFavorite)
                      Positioned(
                        top: -4,
                        right: -4,
                        child: Container(
                          width: 28,
                          height: 28,
                          decoration: BoxDecoration(
                            color: theme.warningColor,
                            shape: BoxShape.circle,
                          ),
                          child: CustomPaint(
                            painter: _SmallStarPainter(color: theme.textColor),
                          ),
                        ),
                      ),
                  ],
                ),
                SizedBox(height: isMobile ? ACUISpacing.xs : ACUISpacing.sm),
                Text(
                  name,
                  style:
                      (isMobile
                              ? ACUITextStyles.bodyMedium
                              : ACUITextStyles.bodyLarge)
                          .copyWith(
                            color: theme.textColor,
                            fontWeight: FontWeight.w700,
                          ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: ACUISpacing.xxs),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: ACUISpacing.sm,
                    vertical: ACUISpacing.xxs,
                  ),
                  decoration: BoxDecoration(
                    color: tone.solid,
                    borderRadius: BorderRadius.circular(ACUIBorderRadius.sm),
                  ),
                  child: Text(
                    _personalityName,
                    style: ACUITextStyles.labelSmall.copyWith(
                      color: badgeForeground,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                if (species != null) ...[
                  const SizedBox(height: ACUISpacing.xs),
                  Text(
                    species!,
                    style: ACUITextStyles.bodySmall.copyWith(
                      color: theme.textMutedColor,
                    ),
                  ),
                ],
                if (catchphrase != null) ...[
                  SizedBox(height: isMobile ? ACUISpacing.xs : ACUISpacing.sm),
                  Container(
                    padding: const EdgeInsets.all(ACUISpacing.sm),
                    decoration: BoxDecoration(
                      color: theme.backgroundColor,
                      borderRadius: BorderRadius.circular(
                        ACUIBorderRadius.sm,
                      ),
                    ),
                    child: Text(
                      '"$catchphrase"',
                      style: ACUITextStyles.bodySmall.copyWith(
                        color: theme.bodyTextColor,
                        fontStyle: FontStyle.italic,
                      ),
                      textAlign: TextAlign.center,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _VillagerFacePainter extends CustomPainter {
  const _VillagerFacePainter({required this.color, required this.accent});

  final Color color;
  final Color accent;

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;
    final center = Offset(w / 2, h / 2);
    final line = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = w * 0.045
      ..strokeCap = StrokeCap.round;

    // Ears
    final earPaint = Paint()
      ..color = accent.withValues(alpha: 0.55)
      ..style = PaintingStyle.fill;
    canvas.drawCircle(Offset(w * 0.24, h * 0.3), w * 0.13, earPaint);
    canvas.drawCircle(Offset(w * 0.76, h * 0.3), w * 0.13, earPaint);

    // Head
    canvas.drawCircle(
      center,
      w * 0.3,
      Paint()..color = color.withValues(alpha: 0.14),
    );
    canvas.drawCircle(center, w * 0.3, line);

    // Eyes
    final eyePaint = Paint()..color = color;
    canvas.drawCircle(Offset(w * 0.41, h * 0.48), w * 0.035, eyePaint);
    canvas.drawCircle(Offset(w * 0.59, h * 0.48), w * 0.035, eyePaint);

    // Smile
    canvas.drawArc(
      Rect.fromCenter(
        center: Offset(w * 0.5, h * 0.56),
        width: w * 0.18,
        height: h * 0.12,
      ),
      0.15,
      math.pi - 0.3,
      false,
      line,
    );
  }

  @override
  bool shouldRepaint(_VillagerFacePainter oldDelegate) =>
      oldDelegate.color != color || oldDelegate.accent != accent;
}

class _SmallStarPainter extends CustomPainter {
  const _SmallStarPainter({required this.color});

  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final c = Offset(size.width / 2, size.height / 2);
    final radius = size.shortestSide * 0.34;
    final path = Path();
    for (var i = 0; i < 10; i++) {
      final angle = -math.pi / 2 + i * math.pi / 5;
      final r = i.isEven ? radius : radius * 0.45;
      final p = c + Offset(math.cos(angle), math.sin(angle)) * r;
      if (i == 0) {
        path.moveTo(p.dx, p.dy);
      } else {
        path.lineTo(p.dx, p.dy);
      }
    }
    canvas.drawPath(path..close(), Paint()..color = color);
  }

  @override
  bool shouldRepaint(_SmallStarPainter oldDelegate) =>
      oldDelegate.color != color;
}
