part of '../acui_button.dart';

extension _ButtonTextVariants on _ButtonStyleResolver {
  _ButtonVisual _text() {
    var background = ACUIReferenceColors.transparent;
    final foreground =
        textColor ?? color ?? (danger ? theme.errorColor : theme.textColor);
    if (_active) {
      if (pressed) {
        background = danger
            ? theme.errorColor.withValues(alpha: 0.12)
            : acuiDarken(theme.secondaryBackgroundColor, 0.05);
      } else if (hovered) {
        background = danger
            ? theme.errorColor.withValues(alpha: 0.08)
            : theme.secondaryBackgroundColor;
      }
    }
    return _disabledAware(
      background: background,
      foreground: foreground,
      border: ACUIReferenceColors.transparent,
      shadows: const [],
      translateY: 0,
    );
  }

  _ButtonVisual _link() {
    var foreground =
        textColor ?? color ?? (danger ? theme.errorColor : theme.primaryColor);
    var opacity = 1.0;
    if (_active) {
      if (pressed) {
        foreground =
            textColor ??
            color ??
            (danger ? theme.errorActiveColor : theme.primaryActiveColor);
      } else if (hovered) {
        foreground =
            textColor ??
            color ??
            (danger ? theme.errorHoverColor : theme.primaryHoverColor);
        opacity = 0.85;
      }
    }
    final visual = _disabledAware(
      background: ACUIReferenceColors.transparent,
      foreground: foreground,
      border: ACUIReferenceColors.transparent,
      shadows: const [],
      translateY: 0,
    );
    return _ButtonVisual(
      background: visual.background,
      foreground: visual.foreground,
      border: visual.border,
      shadows: visual.shadows,
      translateY: visual.translateY,
      opacity: disabled ? 0.5 : opacity,
    );
  }
}
