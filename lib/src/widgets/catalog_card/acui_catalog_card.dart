import 'package:flutter/widgets.dart';
import '../../core/acui_app.dart';
import '../../theme/acui_spacing.dart';
import '../../theme/acui_text_styles.dart';
import '../../utils/acui_border_radius.dart';

/// A catalog card widget with Animal Crossing style - for browsing items! 📖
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

    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 140,
        decoration: BoxDecoration(
          color: backgroundColor ?? theme.surfaceColor,
          borderRadius: BorderRadius.circular(ACUIBorderRadius.md),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Image/Icon area
            Stack(
              children: [
                Container(
                  height: 120,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: theme.backgroundColor,
                    borderRadius: const BorderRadius.only(
                      topLeft: Radius.circular(ACUIBorderRadius.md),
                      topRight: Radius.circular(ACUIBorderRadius.md),
                    ),
                  ),
                  child: image != null
                      ? ClipRRect(
                          borderRadius: const BorderRadius.only(
                            topLeft: Radius.circular(ACUIBorderRadius.md),
                            topRight: Radius.circular(ACUIBorderRadius.md),
                          ),
                          child: image,
                        )
                      : Center(
                          child: Icon(
                            IconData(0xe047, fontFamily: 'MaterialIcons'),
                            size: 48,
                            color: theme.textColor.withOpacity(0.3),
                          ),
                        ),
                ),
                // Owned badge
                if (isOwned)
                  Positioned(
                    top: 8,
                    right: 8,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: ownedBadgeColor ?? theme.successColor,
                        borderRadius: BorderRadius.circular(
                          ACUIBorderRadius.sm,
                        ),
                      ),
                      child: Text(
                        '✓',
                        style: ACUITextStyles.labelSmall.copyWith(
                          color: theme.surfaceColor,
                          fontSize: 12,
                        ),
                      ),
                    ),
                  ),
              ],
            ),
            // Info area
            Padding(
              padding: const EdgeInsets.all(ACUISpacing.sm),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (category != null) ...[
                    Text(
                      category!,
                      style: ACUITextStyles.labelSmall.copyWith(
                        color: theme.textColor.withOpacity(0.6),
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 2),
                  ],
                  Text(
                    name,
                    style: ACUITextStyles.bodyMedium.copyWith(
                      color: theme.textColor,
                      fontWeight: FontWeight.w600,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      // Bell icon (simple painted circle)
                      CustomPaint(
                        size: const Size(14, 14),
                        painter: _SimpleBellPainter(theme.primaryColor),
                      ),
                      const SizedBox(width: 4),
                      Text(
                        '$price',
                        style: ACUITextStyles.bodyMedium.copyWith(
                          color: theme.primaryColor,
                          fontWeight: FontWeight.w700,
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
    );
  }
}

class _SimpleBellPainter extends CustomPainter {
  _SimpleBellPainter(this.color);

  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.fill;

    // Simple bell shape - just a circle with a bottom rectangle
    canvas.drawCircle(
      Offset(size.width * 0.5, size.height * 0.4),
      size.width * 0.35,
      paint,
    );
    canvas.drawRect(
      Rect.fromLTWH(
        size.width * 0.35,
        size.height * 0.65,
        size.width * 0.3,
        size.height * 0.2,
      ),
      paint,
    );
  }

  @override
  bool shouldRepaint(_SimpleBellPainter oldDelegate) =>
      color != oldDelegate.color;
}
