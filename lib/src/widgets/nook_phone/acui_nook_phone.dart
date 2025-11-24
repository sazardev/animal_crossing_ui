import 'package:flutter/widgets.dart';
import '../../core/acui_app.dart';
import '../../theme/acui_spacing.dart';
import '../../theme/acui_text_styles.dart';
import '../../theme/acui_theme_data.dart';
import '../../utils/acui_border_radius.dart';
import '../../utils/acui_responsive.dart';

/// A NookPhone app item
class ACUINookPhoneApp {
  const ACUINookPhoneApp({
    required this.id,
    required this.name,
    required this.icon,
    this.color,
    this.badge,
  });

  final String id;
  final String name;
  final String icon; // Emoji
  final Color? color;
  final int? badge; // Notification badge
}

/// A NookPhone widget with Animal Crossing style - your island phone! 📱
/// Flat design without gradients or shadows.
class ACUINookPhone extends StatelessWidget {
  const ACUINookPhone({
    required this.apps,
    this.onAppTap,
    this.columns = 4,
    super.key,
  });

  final List<ACUINookPhoneApp> apps;
  final ValueChanged<ACUINookPhoneApp>? onAppTap;
  final int columns;

  @override
  Widget build(BuildContext context) {
    final theme = ACUITheme.of(context);
    final isMobile = ACUIResponsive.isMobile(context);

    return Container(
      constraints: BoxConstraints(
        maxWidth: ACUIResponsive.value<double>(
          context: context,
          mobile: double.infinity,
          tablet: 350.0,
          desktop: 380.0,
        ),
      ),
      padding: EdgeInsets.all(isMobile ? ACUISpacing.md : ACUISpacing.lg),
      decoration: BoxDecoration(
        color: theme.backgroundColor,
        borderRadius: BorderRadius.circular(ACUIBorderRadius.xl),
        border: Border.all(
          color: theme.textColor.withValues(alpha: 0.1),
          width: isMobile ? 6.0 : 8.0,
        ),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Status bar
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                '9:41',
                style: ACUITextStyles.bodySmall.copyWith(
                  color: theme.textColor.withValues(alpha: 0.6),
                ),
              ),
              Row(
                children: [
                  Text('📶', style: const TextStyle(fontSize: 12)),
                  const SizedBox(width: 4),
                  Text('🔋', style: const TextStyle(fontSize: 12)),
                ],
              ),
            ],
          ),
          SizedBox(height: isMobile ? ACUISpacing.md : ACUISpacing.lg),
          // App grid
          _buildAppGrid(theme, isMobile),
          SizedBox(height: isMobile ? ACUISpacing.md : ACUISpacing.lg),
          // Home indicator
          Container(
            width: isMobile ? 80.0 : 100.0,
            height: 4,
            decoration: BoxDecoration(
              color: theme.textColor.withValues(alpha: 0.3),
              borderRadius: BorderRadius.circular(2),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAppGrid(ACUIThemeData theme, bool isMobile) {
    final rows = (apps.length / columns).ceil();

    return Column(
      children: List.generate(rows, (rowIndex) {
        return Padding(
          padding: EdgeInsets.only(
            bottom: rowIndex < rows - 1
                ? (isMobile ? ACUISpacing.sm : ACUISpacing.md)
                : 0,
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: List.generate(columns, (colIndex) {
              final index = rowIndex * columns + colIndex;
              if (index >= apps.length) {
                return SizedBox(
                  width: isMobile ? 56.0 : 64.0,
                  height: isMobile ? 72.0 : 80.0,
                );
              }

              final app = apps[index];
              return _buildAppIcon(theme, app, isMobile);
            }),
          ),
        );
      }),
    );
  }

  Widget _buildAppIcon(
    ACUIThemeData theme,
    ACUINookPhoneApp app,
    bool isMobile,
  ) {
    final iconContainerSize = isMobile ? 48.0 : 56.0;
    final iconSize = isMobile ? 28.0 : 32.0;

    return GestureDetector(
      onTap: () => onAppTap?.call(app),
      child: SizedBox(
        width: isMobile ? 56.0 : 64.0,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // App icon
            Stack(
              clipBehavior: Clip.none,
              children: [
                Container(
                  width: iconContainerSize,
                  height: iconContainerSize,
                  decoration: BoxDecoration(
                    color: app.color ?? theme.primaryColor,
                    borderRadius: BorderRadius.circular(ACUIBorderRadius.md),
                  ),
                  child: Center(
                    child: Text(app.icon, style: TextStyle(fontSize: iconSize)),
                  ),
                ),
                // Badge
                if (app.badge != null && app.badge! > 0)
                  Positioned(
                    top: -4,
                    right: -4,
                    child: Container(
                      padding: const EdgeInsets.all(4),
                      decoration: BoxDecoration(
                        color: const Color(0xFFE74C3C),
                        shape: BoxShape.circle,
                      ),
                      child: Text(
                        '${app.badge! > 99 ? '99+' : app.badge}',
                        style: ACUITextStyles.labelSmall.copyWith(
                          color: theme.surfaceColor,
                          fontSize: 10,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ),
              ],
            ),
            const SizedBox(height: ACUISpacing.xs),
            // App name
            Text(
              app.name,
              style: ACUITextStyles.labelSmall.copyWith(color: theme.textColor),
              textAlign: TextAlign.center,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ),
      ),
    );
  }
}
