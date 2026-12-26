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

/// Achievement badge tiers.
enum AchievementTier { bronze, silver, gold, platinum }

/// A flat Nook Miles style achievement card with a painted medal/lock glyph,
/// progress bar and optional reward. Emits button semantics when tappable.
class ACUIAchievementBadge extends StatelessWidget {
  const ACUIAchievementBadge({
    required this.title,
    required this.description,
    this.tier = AchievementTier.bronze,
    this.progress,
    this.maxProgress,
    this.isUnlocked = false,
    this.reward,
    this.onTap,
    super.key,
  });

  final String title;
  final String description;
  final AchievementTier tier;
  final int? progress;
  final int? maxProgress;
  final bool isUnlocked;
  final int? reward;
  final VoidCallback? onTap;

  Color get _tierColor => switch (tier) {
    AchievementTier.bronze => ACUIReferenceColors.achievementBronze,
    AchievementTier.silver => ACUIReferenceColors.achievementSilver,
    AchievementTier.gold => ACUIIslandColor.appYellow.solid,
    AchievementTier.platinum => ACUIIslandColor.appTeal.solid,
  };

  String get _tierName => switch (tier) {
    AchievementTier.bronze => 'Bronze',
    AchievementTier.silver => 'Silver',
    AchievementTier.gold => 'Gold',
    AchievementTier.platinum => 'Platinum',
  };

  @override
  Widget build(BuildContext context) {
    final theme = ACUITheme.of(context);
    final tierColor = _tierColor;
    final showProgress = progress != null && maxProgress != null;
    final isMobile = ACUIResponsive.isMobile(context);
    final iconSize = isMobile ? 56.0 : 64.0;
    final badgeForeground = acuiForegroundOn(
      tierColor,
      light: ACUIReferenceColors.white,
    );
    final progressValue = showProgress && maxProgress! > 0
        ? (progress! / maxProgress!).clamp(0.0, 1.0)
        : 0.0;
    final semanticsLabel = [
      title,
      description,
      '$_tierName tier',
      if (showProgress) '${progress!} of $maxProgress progress',
      if (reward != null) '$reward reward',
      if (isUnlocked) 'Unlocked' else 'Locked',
    ].join('. ');

    return Semantics(
      container: true,
      button: onTap != null,
      label: semanticsLabel,
      child: ExcludeSemantics(
        child: GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: onTap == null
              ? null
              : () {
                  ACUISounds.play(context, ACUISound.reward);
                  onTap!();
                },
          child: Container(
            padding: EdgeInsets.all(
              isMobile ? ACUISpacing.sm : ACUISpacing.md,
            ),
            decoration: BoxDecoration(
              color: isUnlocked
                  ? Color.alphaBlend(
                      tierColor.withValues(alpha: 0.12),
                      theme.contentColor,
                    )
                  : theme.contentColor,
              borderRadius: BorderRadius.circular(ACUIBorderRadius.lg),
              border: Border.all(
                color: isUnlocked ? tierColor : theme.borderColor,
                width: 2,
              ),
            ),
            child: Row(
              children: [
                Container(
                  width: iconSize,
                  height: iconSize,
                  decoration: BoxDecoration(
                    color: isUnlocked ? tierColor : theme.backgroundColor,
                    shape: BoxShape.circle,
                  ),
                  child: CustomPaint(
                    painter: _AchievementGlyphPainter(
                      unlocked: isUnlocked,
                      color: isUnlocked
                          ? badgeForeground
                          : theme.textDisabledColor,
                    ),
                  ),
                ),
                SizedBox(
                  width: isMobile ? ACUISpacing.sm : ACUISpacing.md,
                ),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              title,
                              style:
                                  (isMobile
                                          ? ACUITextStyles.bodyMedium
                                          : ACUITextStyles.bodyLarge)
                                      .copyWith(
                                        color: theme.textColor,
                                        fontWeight: FontWeight.w700,
                                      ),
                            ),
                          ),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: ACUISpacing.sm,
                              vertical: ACUISpacing.xxs,
                            ),
                            decoration: BoxDecoration(
                              color: tierColor,
                              borderRadius: BorderRadius.circular(
                                ACUIBorderRadius.sm,
                              ),
                            ),
                            child: Text(
                              _tierName,
                              style: ACUITextStyles.labelSmall.copyWith(
                                color: badgeForeground,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: ACUISpacing.xxs),
                      Text(
                        description,
                        style: ACUITextStyles.bodySmall.copyWith(
                          color: theme.textMutedColor,
                        ),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                      if (showProgress) ...[
                        const SizedBox(height: ACUISpacing.sm),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              '$progress / $maxProgress',
                              style: ACUITextStyles.labelSmall.copyWith(
                                color: theme.bodyTextColor,
                              ),
                            ),
                            if (reward != null)
                              Row(
                                children: [
                                  Text(
                                    'Reward ',
                                    style: ACUITextStyles.labelSmall.copyWith(
                                      color: theme.textMutedColor,
                                    ),
                                  ),
                                  Text(
                                    '$reward',
                                    style: ACUITextStyles.labelSmall.copyWith(
                                      color: theme.bodyTextColor,
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                ],
                              ),
                          ],
                        ),
                        const SizedBox(height: ACUISpacing.xxs),
                        ClipRRect(
                          borderRadius: BorderRadius.circular(
                            ACUIBorderRadius.sm,
                          ),
                          child: Stack(
                            children: [
                              Container(
                                height: 6,
                                color: theme.backgroundColor,
                              ),
                              FractionallySizedBox(
                                widthFactor: progressValue,
                                child: Container(
                                  height: 6,
                                  color: tierColor,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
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

class _AchievementGlyphPainter extends CustomPainter {
  const _AchievementGlyphPainter({required this.unlocked, required this.color});

  final bool unlocked;
  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final r = size.shortestSide * 0.5;
    if (!unlocked) {
      final body = RRect.fromRectAndRadius(
        Rect.fromCenter(
          center: center + Offset(0, r * 0.14),
          width: r * 0.62,
          height: r * 0.5,
        ),
        Radius.circular(r * 0.1),
      );
      canvas.drawRRect(body, Paint()..color = color);
      canvas.drawArc(
        Rect.fromCircle(center: center - Offset(0, r * 0.16), radius: r * 0.2),
        math.pi,
        math.pi,
        false,
        Paint()
          ..color = color
          ..style = PaintingStyle.stroke
          ..strokeWidth = r * 0.12
          ..strokeCap = StrokeCap.round,
      );
      return;
    }
    final star = _starPath(center + Offset(0, r * 0.02), r * 0.42);
    canvas.drawPath(star, Paint()..color = color);
  }

  Path _starPath(Offset c, double radius) {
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
    return path..close();
  }

  @override
  bool shouldRepaint(_AchievementGlyphPainter oldDelegate) =>
      oldDelegate.unlocked != unlocked || oldDelegate.color != color;
}
