part of '../acui_text_field.dart';

/// Size metrics for the pill input.
class _TextFieldMetrics {
  const _TextFieldMetrics({
    required this.height,
    required this.horizontalPadding,
    required this.fontSize,
    required this.radius,
    required this.shadowOffset,
  });

  final double height;
  final double horizontalPadding;
  final double fontSize;
  final double radius;
  final double shadowOffset;

  factory _TextFieldMetrics.resolve(ACUITextFieldSize size) {
    switch (size) {
      case ACUITextFieldSize.small:
        return const _TextFieldMetrics(
          height: 32,
          horizontalPadding: 14,
          fontSize: 12,
          radius: 40,
          shadowOffset: 2,
        );
      case ACUITextFieldSize.middle:
        return const _TextFieldMetrics(
          height: 40,
          horizontalPadding: 18,
          fontSize: 14,
          radius: 50,
          shadowOffset: 3,
        );
      case ACUITextFieldSize.large:
        return const _TextFieldMetrics(
          height: 48,
          horizontalPadding: 22,
          fontSize: 16,
          radius: 50,
          shadowOffset: 4,
        );
    }
  }
}

/// Resolved colors and bottom elevation shadows for a text field state.
///
/// The reference Input has no outline: its shape reads through the cream
/// surface, optional bottom "3D" shadow, colored status shadows and the yellow
/// focus shadow + glow.
class _TextFieldVisuals {
  const _TextFieldVisuals({
    required this.background,
    required this.textColor,
    required this.placeholderColor,
    required this.shadows,
  });

  final Color background;
  final Color textColor;
  final Color placeholderColor;
  final List<BoxShadow> shadows;

  factory _TextFieldVisuals.resolve({
    required ACUITextField widget,
    required ACUIThemeData theme,
    required bool enabled,
    required bool hovered,
    required bool focused,
    required _TextFieldMetrics metrics,
  }) {
    final background =
        widget.backgroundColor ??
        (enabled ? theme.inputColor : theme.inputDisabledColor);
    final textColor =
        widget.textColor ??
        (enabled ? ACUIReferenceColors.inputText : theme.textDisabledColor);
    final placeholderColor = widget.placeholderColor ?? theme.textDisabledColor;

    return _TextFieldVisuals(
      background: background,
      textColor: textColor,
      placeholderColor: placeholderColor,
      shadows: _resolveShadows(
        widget: widget,
        theme: theme,
        enabled: enabled,
        hovered: hovered,
        focused: focused,
        metrics: metrics,
      ),
    );
  }

  static List<BoxShadow> _resolveShadows({
    required ACUITextField widget,
    required ACUIThemeData theme,
    required bool enabled,
    required bool hovered,
    required bool focused,
    required _TextFieldMetrics metrics,
  }) {
    if (!enabled) return const [];

    if (widget.status == ACUITextFieldStatus.error) {
      return [
        BoxShadow(
          color: theme.errorActiveColor,
          offset: const Offset(0, 3),
        ),
      ];
    }
    if (widget.status == ACUITextFieldStatus.warning) {
      return [
        BoxShadow(
          color: theme.warningActiveColor,
          offset: const Offset(0, 3),
        ),
      ];
    }

    final hasRestingElevation = widget.shadow || widget.borderColor != null;
    if (focused) {
      return [
        BoxShadow(
          color: widget.focusedBorderColor ?? ACUIColors.focusYellowDark,
          offset: Offset(0, metrics.shadowOffset),
        ),
        BoxShadow(
          color: theme.focusColor.withValues(alpha: 0.15),
          spreadRadius: 3,
        ),
      ];
    }

    if (!hasRestingElevation) return const [];
    return [
      BoxShadow(
        color: hovered
            ? (widget.borderColor == null
                  ? ACUIColors.shadowInputHover
                  : acuiDarken(widget.borderColor!, 0.15))
            : (widget.borderColor ?? ACUIColors.shadowInput),
        offset: Offset(0, metrics.shadowOffset),
      ),
    ];
  }
}
