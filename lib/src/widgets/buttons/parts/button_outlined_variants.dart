part of '../acui_button.dart';

extension _ButtonOutlinedVariants on _ButtonStyleResolver {
  _ButtonVisual _secondary() => _outlined(dashed: false);

  _ButtonVisual _dashed() => _outlined(dashed: true);

  _ButtonVisual _outlined({required bool dashed}) {
    final hasCustomColor = color != null;
    final restingBackground = theme.backgroundColor;
    final restingForeground = hasCustomColor
        ? acuiForegroundOn(
            color!,
            light: ACUIReferenceColors.white,
          )
        : (danger ? theme.errorColor : theme.textColor);
    final restingBorder = hasCustomColor
        ? acuiDarken(color!, 0.18)
        : (danger ? theme.errorColor : theme.borderColor);

    var background = ghost
        ? ACUIReferenceColors.transparent
        : (color ?? restingBackground);
    var foreground = ghost
        ? (textColor ??
              (hasCustomColor
                  ? color!
                  : (danger ? theme.errorColor : theme.primaryColor)))
        : (textColor ?? restingForeground);
    var border = ghost
        ? (borderColor ?? ACUIReferenceColors.transparent)
        : (borderColor ?? restingBorder);
    var shadows = ghost ? const <BoxShadow>[] : ACUIShadows.sm;
    var translateY = 0.0;

    if (_active) {
      if (pressed) {
        translateY = 0;
        if (ghost) {
          foreground =
              textColor ??
              (danger ? theme.errorActiveColor : theme.primaryActiveColor);
          background = (hasCustomColor ? color! : foreground).withValues(
            alpha: 0.12,
          );
        } else if (hasCustomColor) {
          background = acuiDarken(color!, 0.06);
          border = borderColor ?? acuiDarken(color!, 0.26);
        } else {
          foreground =
              textColor ??
              (danger ? theme.errorColor : theme.primaryActiveColor);
          border =
              borderColor ??
              (danger ? theme.errorActiveColor : theme.primaryActiveColor);
        }
      } else if (hovered) {
        translateY = -1;
        if (ghost) {
          final ghostInk =
              textColor ??
              (hasCustomColor
                  ? color!
                  : (danger ? theme.errorColor : theme.primaryColor));
          foreground =
              textColor ??
              (hasCustomColor
                  ? acuiDarken(color!, 0.12)
                  : (danger ? theme.errorHoverColor : theme.primaryHoverColor));
          border = borderColor ?? foreground;
          background = ghostInk.withValues(alpha: 0.08);
        } else {
          shadows = dashed ? ACUIShadows.sm : ACUIShadows.md;
          if (hasCustomColor) {
            background = acuiLighten(color!, 0.06);
            border = borderColor ?? acuiDarken(color!, 0.24);
          } else {
            foreground =
                textColor ?? (danger ? theme.errorColor : theme.primaryColor);
            border =
                borderColor ??
                (danger ? theme.errorHoverColor : theme.primaryColor);
          }
        }
      }
      if (!ghost && textColor == null && hasCustomColor) {
        foreground = acuiForegroundOn(
          background,
          light: ACUIReferenceColors.white,
        );
      }
    }

    return _disabledAware(
      background: background,
      foreground: foreground,
      border: border,
      shadows: shadows,
      translateY: translateY,
    );
  }
}
