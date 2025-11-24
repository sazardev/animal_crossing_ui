import 'package:flutter/widgets.dart';
import '../../core/acui_app.dart';
import '../../theme/acui_spacing.dart';
import '../../theme/acui_text_styles.dart';
import '../../utils/acui_border_radius.dart';
import '../../utils/acui_responsive.dart';

/// Achievement badge types
enum AchievementTier { bronze, silver, gold, platinum }

/// An achievement badge widget with Animal Crossing style - earn your Nook Miles! 🏆
/// Flat design without gradients or shadows.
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
  final int? reward; // Nook Miles reward
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final theme = ACUITheme.of(context);
    final tierColor = _getTierColor();
    final showProgress = progress != null && maxProgress != null;
    final isMobile = ACUIResponsive.isMobile(context);
    final iconSize = ACUIResponsive.value<double>(
      context: context,
      mobile: 56.0,
      tablet: 64.0,
      desktop: 64.0,
    );
    final emojiSize = ACUIResponsive.value<double>(
      context: context,
      mobile: 28.0,
      tablet: 32.0,
      desktop: 32.0,
    );

    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.all(isMobile ? ACUISpacing.sm : ACUISpacing.md),
        decoration: BoxDecoration(
          color: isUnlocked ? tierColor.withValues(alpha: 0.1) : theme.surfaceColor,
          borderRadius: BorderRadius.circular(ACUIBorderRadius.lg),
          border: Border.all(
            color: isUnlocked ? tierColor : theme.textColor.withValues(alpha: 0.2),
            width: 2,
          ),
        ),
        child: Row(
          children: [
            // Badge icon
            Container(
              width: iconSize,
              height: iconSize,
              decoration: BoxDecoration(
                color: isUnlocked ? tierColor : theme.backgroundColor,
                shape: BoxShape.circle,
              ),
              child: Center(
                child: Text(
                  isUnlocked ? _getTierEmoji() : '🔒',
                  style: TextStyle(fontSize: emojiSize),
                ),
              ),
            ),
            SizedBox(width: isMobile ? ACUISpacing.sm : ACUISpacing.md),
            // Info
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  // Title and tier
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
                          _getTierName(),
                          style: ACUITextStyles.labelSmall.copyWith(
                            color: theme.surfaceColor,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: ACUISpacing.xxs),
                  // Description
                  Text(
                    description,
                    style: ACUITextStyles.bodySmall.copyWith(
                      color: theme.textColor.withValues(alpha: 0.7),
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  // Progress bar
                  if (showProgress) ...[
                    const SizedBox(height: ACUISpacing.sm),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              '$progress / $maxProgress',
                              style: ACUITextStyles.labelSmall.copyWith(
                                color: theme.textColor.withValues(alpha: 0.8),
                              ),
                            ),
                            if (reward != null)
                              Row(
                                children: [
                                  Text(
                                    '🎫',
                                    style: const TextStyle(fontSize: 12),
                                  ),
                                  const SizedBox(width: 2),
                                  Text(
                                    '$reward',
                                    style: ACUITextStyles.labelSmall.copyWith(
                                      color: tierColor,
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                ],
                              ),
                          ],
                        ),
                        const SizedBox(height: ACUISpacing.xxs),
                        Stack(
                          children: [
                            Container(
                              height: 6,
                              decoration: BoxDecoration(
                                color: theme.backgroundColor,
                                borderRadius: BorderRadius.circular(
                                  ACUIBorderRadius.sm,
                                ),
                              ),
                            ),
                            FractionallySizedBox(
                              widthFactor: (progress! / maxProgress!).clamp(
                                0.0,
                                1.0,
                              ),
                              child: Container(
                                height: 6,
                                decoration: BoxDecoration(
                                  color: tierColor,
                                  borderRadius: BorderRadius.circular(
                                    ACUIBorderRadius.sm,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ],
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  String _getTierName() {
    switch (tier) {
      case AchievementTier.bronze:
        return 'Bronze';
      case AchievementTier.silver:
        return 'Silver';
      case AchievementTier.gold:
        return 'Gold';
      case AchievementTier.platinum:
        return 'Platinum';
    }
  }

  String _getTierEmoji() {
    switch (tier) {
      case AchievementTier.bronze:
        return '🥉';
      case AchievementTier.silver:
        return '🥈';
      case AchievementTier.gold:
        return '🥇';
      case AchievementTier.platinum:
        return '💎';
    }
  }

  Color _getTierColor() {
    switch (tier) {
      case AchievementTier.bronze:
        return const Color(0xFFCD7F32); // Bronze
      case AchievementTier.silver:
        return const Color(0xFFC0C0C0); // Silver
      case AchievementTier.gold:
        return const Color(0xFFFFD700); // Gold
      case AchievementTier.platinum:
        return const Color(0xFF00CED1); // Turquoise
    }
  }
}
