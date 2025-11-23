import 'package:flutter/widgets.dart';
import '../../core/acui_app.dart';
import '../../theme/acui_theme_data.dart';

/// Banner types for different contexts
enum ACUIBannerType { info, warning, success, error }

/// An informational banner widget with Animal Crossing style.
/// Flat, colorful, and friendly - perfect for notifications and alerts.
class ACUIBanner extends StatelessWidget {
  const ACUIBanner({
    required this.message,
    this.type = ACUIBannerType.info,
    this.title,
    this.leading,
    this.trailing,
    this.onDismiss,
    super.key,
  });

  final String message;
  final ACUIBannerType type;
  final String? title;
  final Widget? leading;
  final Widget? trailing;
  final VoidCallback? onDismiss;

  Color _getColorForType(ACUIThemeData themeData) {
    switch (type) {
      case ACUIBannerType.info:
        return themeData.primaryColor;
      case ACUIBannerType.warning:
        return const Color(0xFFFFCC66); // Warm yellow
      case ACUIBannerType.success:
        return const Color(0xFF88DD88); // Fresh green
      case ACUIBannerType.error:
        return const Color(0xFFFF8888); // Soft red
    }
  }

  @override
  Widget build(BuildContext context) {
    final themeData = ACUITheme.of(context);
    final bannerColor = _getColorForType(themeData);

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: bannerColor.withOpacity(0.15),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          // Leading icon
          if (leading != null) ...[
            SizedBox(width: 24, height: 24, child: leading),
            const SizedBox(width: 12),
          ],

          // Content
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                // Title
                if (title != null) ...[
                  Text(
                    title!,
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: themeData.textColor,
                    ),
                  ),
                  const SizedBox(height: 4),
                ],

                // Message
                Text(
                  message,
                  style: TextStyle(
                    fontSize: 14,
                    color: themeData.textColor.withOpacity(0.8),
                  ),
                ),
              ],
            ),
          ),

          // Trailing or dismiss button
          if (trailing != null) ...[
            const SizedBox(width: 12),
            SizedBox(width: 24, height: 24, child: trailing),
          ] else if (onDismiss != null) ...[
            const SizedBox(width: 12),
            GestureDetector(
              onTap: onDismiss,
              child: Container(
                width: 24,
                height: 24,
                decoration: BoxDecoration(
                  color: themeData.textColor.withOpacity(0.1),
                  shape: BoxShape.circle,
                ),
                child: Center(
                  child: Text(
                    '×',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: themeData.textColor.withOpacity(0.6),
                      height: 1.0,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}
