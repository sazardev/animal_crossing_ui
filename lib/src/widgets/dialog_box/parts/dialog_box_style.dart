part of '../acui_dialog_box.dart';

/// Resolved colors for the speech box and its optional name ribbon.
class _DialogBoxColors {
  const _DialogBoxColors({
    required this.background,
    required this.text,
    required this.ribbon,
    required this.ribbonText,
    required this.border,
    required this.shadow,
  });

  final Color background;
  final Color text;
  final Color ribbon;
  final Color ribbonText;
  final Color border;
  final Color shadow;

  factory _DialogBoxColors.resolve({
    required ACUIDialogBox widget,
    required ACUIThemeData theme,
  }) {
    final ribbon = widget.characterColor ?? ACUIColors.focusYellow;
    return _DialogBoxColors(
      background: widget.backgroundColor ?? theme.contentColor,
      text: widget.textColor ?? theme.bodyTextColor,
      ribbon: ribbon,
      ribbonText: isLightIslandColor(ribbon)
          ? ACUIColors.textBody
          : ACUIColors.textPrimary,
      border: ACUIReferenceColors.dialogBorder,
      shadow: ACUIColors.shadowButton.withValues(alpha: theme.isDark ? 0.5 : 1),
    );
  }
}
