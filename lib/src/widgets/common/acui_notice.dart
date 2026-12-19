import 'package:flutter/widgets.dart';

import '../../core/acui_app.dart';
import '../../utils/acui_border_radius.dart';
import '../../theme/acui_colors.dart';
import '../../theme/acui_reference_tokens.dart';
import '../../theme/acui_text_styles.dart';

import 'acui_notice_icon.dart';

export '../../theme/acui_reference_tokens.dart' show ACUINoticeTone;

/// The shared notification card used by banners and toasts.
class ACUINoticeCard extends StatelessWidget {
  const ACUINoticeCard({
    required this.tone,
    required this.message,
    this.title,
    this.icon,
    this.trailing,
    this.maxWidth = 384,
    super.key,
  });

  final ACUINoticeTone tone;
  final String message;
  final String? title;
  final Widget? icon;
  final Widget? trailing;
  final double maxWidth;

  @override
  Widget build(BuildContext context) {
    final theme = ACUITheme.of(context);
    final colors = acuiNoticeColors(tone);
    return Container(
      constraints: BoxConstraints(maxWidth: maxWidth),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      decoration: BoxDecoration(
        color: colors.background,
        borderRadius: BorderRadius.circular(ACUIBorderRadius.notification),
        border: Border.all(color: colors.border, width: 2),
        boxShadow: [
          BoxShadow(
            color: colors.shadowColor,
            blurRadius: 18,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          ACUINoticeIcon(tone: tone, child: icon),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                if (title != null) ...[
                  Text(
                    title!,
                    style: ACUITextStyles.titleMedium.copyWith(
                      fontSize: 15,
                      fontWeight: FontWeight.w700,
                      height: 1.4,
                      letterSpacing: 0.15,
                      color: ACUIColors.textPrimary,
                    ),
                  ),
                  const SizedBox(height: 4),
                ],
                Text(
                  message,
                  style: ACUITextStyles.bodyMedium.copyWith(
                    fontSize: 13,
                    fontWeight: title == null
                        ? FontWeight.w600
                        : FontWeight.w500,
                    height: 1.55,
                    letterSpacing: 0.13,
                    color: title == null
                        ? theme.bodyTextColor
                        : ACUIColors.textMuted,
                  ),
                ),
              ],
            ),
          ),
          if (trailing != null) ...[const SizedBox(width: 8), trailing!],
        ],
      ),
    );
  }
}
