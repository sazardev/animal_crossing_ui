import 'package:flutter/widgets.dart';
import '../../core/acui_app.dart';
import '../../theme/acui_spacing.dart';
import '../../theme/acui_text_styles.dart';
import '../../utils/acui_border_radius.dart';

/// Villager personality types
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

/// A villager card widget with Animal Crossing style - meet your neighbors! 🏘️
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

  @override
  Widget build(BuildContext context) {
    final theme = ACUITheme.of(context);

    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 180,
        padding: const EdgeInsets.all(ACUISpacing.md),
        decoration: BoxDecoration(
          color: theme.surfaceColor,
          borderRadius: BorderRadius.circular(ACUIBorderRadius.lg),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Photo
            Stack(
              clipBehavior: Clip.none,
              children: [
                Container(
                  width: 100,
                  height: 100,
                  decoration: BoxDecoration(
                    color: _getPersonalityColor().withOpacity(0.2),
                    shape: BoxShape.circle,
                  ),
                  child:
                      photo ??
                      Center(
                        child: Text('🦝', style: const TextStyle(fontSize: 48)),
                      ),
                ),
                // Favorite star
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
                      child: Center(
                        child: Text('⭐', style: const TextStyle(fontSize: 14)),
                      ),
                    ),
                  ),
              ],
            ),
            const SizedBox(height: ACUISpacing.sm),
            // Name
            Text(
              name,
              style: ACUITextStyles.bodyLarge.copyWith(
                color: theme.textColor,
                fontWeight: FontWeight.w700,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: ACUISpacing.xxs),
            // Personality badge
            Container(
              padding: const EdgeInsets.symmetric(
                horizontal: ACUISpacing.sm,
                vertical: ACUISpacing.xxs,
              ),
              decoration: BoxDecoration(
                color: _getPersonalityColor(),
                borderRadius: BorderRadius.circular(ACUIBorderRadius.sm),
              ),
              child: Text(
                _getPersonalityName(),
                style: ACUITextStyles.labelSmall.copyWith(
                  color: theme.surfaceColor,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
            if (species != null) ...[
              const SizedBox(height: ACUISpacing.xs),
              Text(
                species!,
                style: ACUITextStyles.bodySmall.copyWith(
                  color: theme.textColor.withOpacity(0.7),
                ),
              ),
            ],
            if (catchphrase != null) ...[
              const SizedBox(height: ACUISpacing.sm),
              Container(
                padding: const EdgeInsets.all(ACUISpacing.sm),
                decoration: BoxDecoration(
                  color: theme.backgroundColor,
                  borderRadius: BorderRadius.circular(ACUIBorderRadius.sm),
                ),
                child: Text(
                  '"$catchphrase"',
                  style: ACUITextStyles.bodySmall.copyWith(
                    color: theme.textColor,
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
    );
  }

  String _getPersonalityName() {
    switch (personality) {
      case VillagerPersonality.lazy:
        return 'Lazy';
      case VillagerPersonality.jock:
        return 'Jock';
      case VillagerPersonality.cranky:
        return 'Cranky';
      case VillagerPersonality.smug:
        return 'Smug';
      case VillagerPersonality.normal:
        return 'Normal';
      case VillagerPersonality.peppy:
        return 'Peppy';
      case VillagerPersonality.snooty:
        return 'Snooty';
      case VillagerPersonality.sisterly:
        return 'Sisterly';
    }
  }

  Color _getPersonalityColor() {
    switch (personality) {
      case VillagerPersonality.lazy:
        return const Color(0xFF9ACD7B); // Green
      case VillagerPersonality.jock:
        return const Color(0xFFE74C3C); // Red
      case VillagerPersonality.cranky:
        return const Color(0xFF7F8C8D); // Gray
      case VillagerPersonality.smug:
        return const Color(0xFFE6B8E6); // Purple
      case VillagerPersonality.normal:
        return const Color(0xFFFFB7C5); // Pink
      case VillagerPersonality.peppy:
        return const Color(0xFFFFB347); // Orange
      case VillagerPersonality.snooty:
        return const Color(0xFF9B59B6); // Dark purple
      case VillagerPersonality.sisterly:
        return const Color(0xFF3498DB); // Blue
    }
  }
}
