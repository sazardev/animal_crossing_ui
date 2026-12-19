import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';

import '../../core/acui_app.dart';
import '../../theme/acui_color_utils.dart';
import '../../theme/acui_reference_tokens.dart';
import '../../theme/acui_spacing.dart';
import '../../theme/acui_text_styles.dart';
import '../../theme/acui_theme_data.dart';
import '../../utils/acui_border_radius.dart';
import '../../utils/acui_responsive.dart';

/// A NookPhone app item. [icon] accepts a short text glyph or emoji supplied
/// by the caller; the phone chrome itself uses painted indicators only.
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
  final String icon;
  final Color? color;
  final int? badge;
}

/// A flat NookPhone shell with painted status indicators, app grid and home
/// bar. App tiles are keyboard/screen-reader friendly buttons.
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
        color: theme.contentColor,
        borderRadius: BorderRadius.circular(ACUIBorderRadius.xl),
        border: Border.all(
          color: theme.borderColor,
          width: isMobile ? 6.0 : 8.0,
        ),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                '9:41',
                style: ACUITextStyles.bodySmall.copyWith(
                  color: theme.textMutedColor,
                ),
              ),
              Row(
                children: [
                  CustomPaint(
                    size: const Size(14, 10),
                    painter: _SignalPainter(color: theme.textMutedColor),
                  ),
                  const SizedBox(width: 4),
                  CustomPaint(
                    size: const Size(18, 10),
                    painter: _BatteryPainter(color: theme.textMutedColor),
                  ),
                ],
              ),
            ],
          ),
          SizedBox(height: isMobile ? ACUISpacing.md : ACUISpacing.lg),
          _buildAppGrid(theme, isMobile),
          SizedBox(height: isMobile ? ACUISpacing.md : ACUISpacing.lg),
          Container(
            width: isMobile ? 80.0 : 100.0,
            height: 4,
            decoration: BoxDecoration(
              color: theme.borderColor,
              borderRadius: BorderRadius.circular(2),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAppGrid(ACUIThemeData theme, bool isMobile) {
    final safeColumns = columns <= 0 ? 1 : columns;
    final rows = (apps.length / safeColumns).ceil();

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
            children: List.generate(safeColumns, (colIndex) {
              final index = rowIndex * safeColumns + colIndex;
              if (index >= apps.length) {
                return SizedBox(
                  width: isMobile ? 56.0 : 64.0,
                  height: isMobile ? 72.0 : 80.0,
                );
              }
              return _buildAppIcon(theme, apps[index], isMobile);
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
    final iconSize = isMobile ? 24.0 : 28.0;
    final tileColor = app.color ?? theme.primaryColor;
    final foreground = acuiForegroundOn(
      tileColor,
      light: ACUIReferenceColors.white,
    );
    const badgeColor = ACUIReferenceColors.notificationBadge;
    final badgeForeground = acuiForegroundOn(
      badgeColor,
      light: ACUIReferenceColors.white,
    );
    final label = [
      app.name,
      if (app.badge != null && app.badge! > 0) '${app.badge} notifications',
    ].join(', ');

    return Semantics(
      button: true,
      label: label,
      child: Focus(
        onKeyEvent: (node, event) {
          if (event is KeyDownEvent &&
              (event.logicalKey == LogicalKeyboardKey.enter ||
                  event.logicalKey == LogicalKeyboardKey.space)) {
            onAppTap?.call(app);
            return KeyEventResult.handled;
          }
          return KeyEventResult.ignored;
        },
        child: GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: () => onAppTap?.call(app),
          child: SizedBox(
            width: isMobile ? 56.0 : 64.0,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Stack(
                  clipBehavior: Clip.none,
                  children: [
                    Container(
                      width: iconContainerSize,
                      height: iconContainerSize,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        color: tileColor,
                        borderRadius: BorderRadius.circular(
                          ACUIBorderRadius.md,
                        ),
                      ),
                      child: ExcludeSemantics(
                        child: Text(
                          app.icon,
                          style: TextStyle(
                            fontSize: iconSize,
                            fontWeight: FontWeight.w700,
                            color: foreground,
                          ),
                        ),
                      ),
                    ),
                    if (app.badge != null && app.badge! > 0)
                      Positioned(
                        top: -4,
                        right: -4,
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 5,
                            vertical: 2,
                          ),
                          constraints: const BoxConstraints(minWidth: 18),
                          alignment: Alignment.center,
                          decoration: const BoxDecoration(
                            color: badgeColor,
                            shape: BoxShape.circle,
                          ),
                          child: ExcludeSemantics(
                            child: Text(
                              app.badge! > 99 ? '99+' : '${app.badge}',
                              style: ACUITextStyles.labelSmall.copyWith(
                                color: badgeForeground,
                                fontSize: 10,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                        ),
                      ),
                  ],
                ),
                const SizedBox(height: ACUISpacing.xs),
                ExcludeSemantics(
                  child: Text(
                    app.name,
                    style: ACUITextStyles.labelSmall.copyWith(
                      color: theme.textColor,
                    ),
                    textAlign: TextAlign.center,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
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

class _SignalPainter extends CustomPainter {
  const _SignalPainter({required this.color});

  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..color = color;
    final barWidth = size.width / 5;
    for (var i = 0; i < 4; i++) {
      final height = size.height * (0.35 + i * 0.22);
      canvas.drawRRect(
        RRect.fromRectAndRadius(
          Rect.fromLTWH(
            i * barWidth * 1.25,
            size.height - height,
            barWidth,
            height,
          ),
          Radius.circular(barWidth / 3),
        ),
        paint,
      );
    }
  }

  @override
  bool shouldRepaint(_SignalPainter oldDelegate) => oldDelegate.color != color;
}

class _BatteryPainter extends CustomPainter {
  const _BatteryPainter({required this.color});

  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final stroke = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.4;
    final body = RRect.fromRectAndRadius(
      Rect.fromLTWH(0, 0.5, size.width * 0.86, size.height - 1),
      const Radius.circular(2.5),
    );
    canvas.drawRRect(body, stroke);
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(
          size.width * 0.18,
          size.height * 0.28,
          size.width * 0.5,
          size.height * 0.44,
        ),
        const Radius.circular(1.5),
      ),
      Paint()..color = color,
    );
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(
          size.width * 0.9,
          size.height * 0.3,
          size.width * 0.1,
          size.height * 0.4,
        ),
        const Radius.circular(1),
      ),
      Paint()..color = color,
    );
  }

  @override
  bool shouldRepaint(_BatteryPainter oldDelegate) => oldDelegate.color != color;
}
