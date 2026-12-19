part of '../acui_button.dart';

/// Resolved size metrics for a button.
class _ButtonMetrics {
  const _ButtonMetrics({
    required this.height,
    required this.padding,
    required this.fontSize,
    required this.radius,
  });

  final double height;
  final EdgeInsets padding;
  final double fontSize;
  final double radius;

  factory _ButtonMetrics.resolve(ACUIButtonSize size) {
    switch (size) {
      case ACUIButtonSize.small:
        return const _ButtonMetrics(
          height: 32,
          padding: EdgeInsets.symmetric(horizontal: 16),
          fontSize: 12,
          radius: ACUIBorderRadius.buttonSmall,
        );
      case ACUIButtonSize.medium:
        return const _ButtonMetrics(
          height: 45,
          padding: EdgeInsets.symmetric(horizontal: 20),
          fontSize: 14,
          radius: 50,
        );
      case ACUIButtonSize.large:
        return const _ButtonMetrics(
          height: 48,
          padding: EdgeInsets.symmetric(horizontal: 32),
          fontSize: 16,
          radius: ACUIBorderRadius.buttonLarge,
        );
    }
  }
}

/// Fully resolved visual state of a button.
class _ButtonVisual {
  const _ButtonVisual({
    required this.background,
    required this.foreground,
    required this.border,
    required this.shadows,
    required this.translateY,
    required this.opacity,
  });

  final Color background;
  final Color foreground;
  final Color border;
  final List<BoxShadow> shadows;
  final double translateY;
  final double opacity;
}

/// Pure style resolver: translates variant/size/flags/interaction state into
/// concrete colors, shadows and offsets.
class _ButtonStyleResolver {
  const _ButtonStyleResolver({
    required this.theme,
    required this.variant,
    required this.size,
    required this.color,
    required this.textColor,
    required this.borderColor,
    required this.danger,
    required this.ghost,
    required this.disabled,
    required this.loading,
    required this.hovered,
    required this.pressed,
  });

  final ACUIThemeData theme;
  final ACUIButtonVariant variant;
  final ACUIButtonSize size;
  final Color? color;
  final Color? textColor;
  final Color? borderColor;
  final bool danger;
  final bool ghost;
  final bool disabled;
  final bool loading;
  final bool hovered;
  final bool pressed;

  _ButtonMetrics get metrics => _ButtonMetrics.resolve(size);

  _ButtonVisual resolve() {
    switch (variant) {
      case ACUIButtonVariant.primary:
        return _primary();
      case ACUIButtonVariant.secondary:
        return _secondary();
      case ACUIButtonVariant.dashed:
        return _dashed();
      case ACUIButtonVariant.text:
        return _text();
      case ACUIButtonVariant.link:
        return _link();
    }
  }

  bool get _active => !disabled;

  _ButtonVisual _disabledAware({
    required Color background,
    required Color foreground,
    required Color border,
    required List<BoxShadow> shadows,
    required double translateY,
  }) {
    if (!disabled) {
      return _ButtonVisual(
        background: background,
        foreground: foreground,
        border: border,
        shadows: shadows,
        translateY: translateY,
        opacity: 1,
      );
    }
    return _ButtonVisual(
      background: background,
      foreground: foreground,
      border: border,
      shadows: const [],
      translateY: 0,
      opacity: 0.5,
    );
  }
}
