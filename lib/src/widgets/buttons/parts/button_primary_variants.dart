part of '../acui_button.dart';

extension _ButtonPrimaryVariants on _ButtonStyleResolver {
  _ButtonVisual _primary() {
    if (loading && !ghost) {
      final fill =
          color ??
          (danger ? theme.errorColor : ACUIReferenceColors.buttonLoading);
      final stroke =
          borderColor ??
          (color != null || danger
              ? acuiLighten(fill, 0.35)
              : ACUIReferenceColors.buttonLoadingBorder);
      return _ButtonVisual(
        background: fill,
        foreground:
            textColor ??
            (color == null
                ? ACUIReferenceColors.white
                : acuiForegroundOn(
                    fill,
                    light: ACUIReferenceColors.white,
                  )),
        border: stroke,
        shadows: const [],
        translateY: 0,
        opacity: disabled ? 0.5 : 1,
      );
    }

    final hasCustomColor = color != null;
    final baseBackground = hasCustomColor
        ? color!
        : danger
        ? theme.errorColor
        : (theme.isDark ? theme.contentColor : theme.backgroundColor);

    var background = baseBackground;
    var foreground =
        textColor ??
        (hasCustomColor
            ? acuiForegroundOn(
                background,
                light: ACUIReferenceColors.white,
              )
            : danger
            ? ACUIReferenceColors.white
            : theme.textColor);
    var border = borderColor ?? background;
    var translateY = 0.0;
    final shadowBase = danger && !hasCustomColor
        ? theme.errorActiveColor
        : hasCustomColor
        ? acuiDarken(color!, 0.28)
        : theme.shadowColor;
    final shadows = ghost || disabled
        ? const <BoxShadow>[]
        : [
            BoxShadow(
              color: shadowBase,
              offset: Offset(0, pressed ? 1 : (hovered ? 6 : 5)),
            ),
          ];

    if (ghost) {
      final ghostInk =
          textColor ??
          (hasCustomColor
              ? color!
              : (danger ? theme.errorColor : theme.primaryColor));
      background = ACUIReferenceColors.transparent;
      border = borderColor ?? ACUIReferenceColors.transparent;
      foreground = ghostInk;
    }

    if (_active) {
      if (pressed) {
        translateY = 2;
        if (ghost) {
          foreground =
              textColor ??
              (danger ? theme.errorActiveColor : theme.primaryActiveColor);
          background = (hasCustomColor ? color! : foreground).withValues(
            alpha: 0.14,
          );
        } else if (danger && !hasCustomColor) {
          background = theme.errorActiveColor;
          border = borderColor ?? background;
        } else if (hasCustomColor) {
          background = acuiDarken(color!, 0.08);
          border = borderColor ?? background;
        }
      } else if (hovered) {
        translateY = -1;
        if (ghost) {
          final ghostBase = hasCustomColor
              ? color!
              : (danger ? theme.errorColor : theme.primaryColor);
          foreground =
              textColor ??
              (hasCustomColor
                  ? acuiDarken(color!, 0.12)
                  : (danger ? theme.errorHoverColor : theme.primaryHoverColor));
          border = borderColor ?? foreground;
          background = ghostBase.withValues(alpha: 0.08);
        } else if (danger && !hasCustomColor) {
          background = theme.errorHoverColor;
          border = borderColor ?? background;
        } else if (hasCustomColor) {
          background = acuiLighten(color!, 0.06);
          border = borderColor ?? background;
        }
      }
      if (!ghost && textColor == null && hasCustomColor) {
        foreground = acuiForegroundOn(
          background,
          light: ACUIReferenceColors.white,
        );
      }
    }

    return _ButtonVisual(
      background: background,
      foreground: foreground,
      border: border,
      shadows: shadows,
      translateY: translateY,
      opacity: disabled ? 0.5 : 1,
    );
  }
}
